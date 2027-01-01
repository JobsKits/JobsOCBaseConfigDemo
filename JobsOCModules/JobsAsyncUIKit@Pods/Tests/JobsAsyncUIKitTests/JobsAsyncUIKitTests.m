//
//  JobsAsyncUIKitTests.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitTests.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

#import "JobsAsyncUIKitTestsRenderView.h"

@implementation JobsAsyncUIKitTests

- (void)testNewWorkPublishesBeforeSlowIndependentWorkFinishes {
    XCTAssertTrue(NSThread.isMainThread);
    JobsAsyncUIKitRenderer *renderer = [[JobsAsyncUIKitRenderer alloc] initWithMaximumConcurrentRenderCount:2];
    XCTestExpectation *slowStarted = [[XCTestExpectation alloc] initWithDescription:@"Slow work began off main"];
    XCTestExpectation *slowPublished = [[XCTestExpectation alloc] initWithDescription:@"Slow result published after release"];
    XCTestExpectation *fastPublished = [[XCTestExpectation alloc] initWithDescription:@"Fast result published independently"];
    dispatch_semaphore_t releaseSlow = dispatch_semaphore_create(0);

    [renderer renderWithPriority:JobsAsyncUIKitRenderPriorityVisible
                        cacheKey:nil
                            work:^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        XCTAssertFalse(NSThread.isMainThread);
        [slowStarted fulfill];
        dispatch_time_t deadline = dispatch_time(DISPATCH_TIME_NOW, 8 * NSEC_PER_SEC);
        XCTAssertEqual(dispatch_semaphore_wait(releaseSlow, deadline), 0L);
        return [[JobsAsyncUIKitRenderOutput alloc] initWithImage:NULL metadata:@"slow"];
    } completion:^(JobsAsyncUIKitRenderOutput *output) {
        XCTAssertTrue(NSThread.isMainThread);
        XCTAssertEqualObjects(output.metadata, @"slow");
        [slowPublished fulfill];
    }];
    [self waitForExpectations:@[slowStarted] timeout:3];

    [renderer renderWithPriority:JobsAsyncUIKitRenderPriorityVisible
                        cacheKey:nil
                            work:^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        XCTAssertFalse(NSThread.isMainThread);
        return [[JobsAsyncUIKitRenderOutput alloc] initWithImage:NULL metadata:@"fast"];
    } completion:^(JobsAsyncUIKitRenderOutput *output) {
        XCTAssertTrue(NSThread.isMainThread);
        XCTAssertEqualObjects(output.metadata, @"fast");
        [fastPublished fulfill];
    }];
    [self waitForExpectations:@[fastPublished] timeout:3];

    dispatch_semaphore_signal(releaseSlow);
    [self waitForExpectations:@[slowPublished] timeout:3];
}

- (void)testCancellingOneCoalescedSubscriberKeepsOtherSubscriber {
    JobsAsyncUIKitRenderer *renderer = [[JobsAsyncUIKitRenderer alloc] init];
    XCTestExpectation *started = [[XCTestExpectation alloc] initWithDescription:@"Shared job started"];
    XCTestExpectation *survivingDelivery = [[XCTestExpectation alloc] initWithDescription:@"Second subscriber received output"];
    dispatch_semaphore_t releaseWork = dispatch_semaphore_create(0);

    JobsAsyncUIKitTask *cancelled = [renderer renderWithPriority:JobsAsyncUIKitRenderPriorityPrefetch
                                                       cacheKey:@"same"
                                                           work:^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        [started fulfill];
        dispatch_time_t deadline = dispatch_time(DISPATCH_TIME_NOW, 8 * NSEC_PER_SEC);
        XCTAssertEqual(dispatch_semaphore_wait(releaseWork, deadline), 0L);
        XCTAssertFalse(isCancelled());
        return [[JobsAsyncUIKitRenderOutput alloc] initWithImage:NULL metadata:@"shared"];
    } completion:^(JobsAsyncUIKitRenderOutput *output) {
        XCTFail(@"A cancelled subscription must not receive callbacks.");
    }];
    [self waitForExpectations:@[started] timeout:3];
    [renderer renderWithPriority:JobsAsyncUIKitRenderPriorityVisible
                        cacheKey:@"same"
                            work:^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        XCTFail(@"Identical in-flight keys must coalesce.");
        return nil;
    } completion:^(JobsAsyncUIKitRenderOutput *output) {
        XCTAssertEqualObjects(output.metadata, @"shared");
        [survivingDelivery fulfill];
    }];

    [cancelled cancel];
    XCTAssertTrue(cancelled.isCancelled);
    dispatch_semaphore_signal(releaseWork);
    [self waitForExpectations:@[survivingDelivery] timeout:3];
}

- (void)testReusableHostRejectsLateResultsFromSupersededContent {
    JobsAsyncUIKitTestsRenderView *view = [[JobsAsyncUIKitTestsRenderView alloc] initWithFrame:CGRectMake(0, 0, 80, 40)];
    XCTestExpectation *oldStarted = [[XCTestExpectation alloc] initWithDescription:@"Obsolete work began"];
    XCTestExpectation *oldReleased = [[XCTestExpectation alloc] initWithDescription:@"Obsolete work observed cancellation"];
    XCTestExpectation *newPublished = [[XCTestExpectation alloc] initWithDescription:@"New state was published"];
    dispatch_semaphore_t releaseOld = dispatch_semaphore_create(0);

    view.didApply = ^(JobsAsyncUIKitRenderOutput *output) {
        XCTAssertTrue(NSThread.isMainThread);
        XCTAssertEqualObjects(output.metadata, @"new");
        [newPublished fulfill];
    };
    view.work = ^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        [oldStarted fulfill];
        dispatch_time_t deadline = dispatch_time(DISPATCH_TIME_NOW, 8 * NSEC_PER_SEC);
        XCTAssertEqual(dispatch_semaphore_wait(releaseOld, deadline), 0L);
        XCTAssertTrue(isCancelled());
        [oldReleased fulfill];
        return [[JobsAsyncUIKitRenderOutput alloc] initWithImage:NULL metadata:@"old"];
    };
    [view setNeedsAsyncRender];
    [view layoutIfNeeded];
    [self waitForExpectations:@[oldStarted] timeout:3];

    view.work = ^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        return [[JobsAsyncUIKitRenderOutput alloc] initWithImage:NULL metadata:@"new"];
    };
    [view setNeedsAsyncRender];
    [view layoutIfNeeded];
    [self waitForExpectations:@[newPublished] timeout:3];

    dispatch_semaphore_signal(releaseOld);
    [self waitForExpectations:@[oldReleased] timeout:3];
}

- (void)testLabelUsesWidthAndLaysOutComposedCharacters {
    JobsAsyncUIKitLabel *label = [[JobsAsyncUIKitLabel alloc] initWithFrame:CGRectMake(0, 0, 280, 100)];
    label.numberOfLines = 0;
    label.font = [UIFont systemFontOfSize:18];
    label.textInsets = UIEdgeInsetsMake(3, 5, 7, 5);
    NSString *text = @"中文 e\u0301 👨‍👩‍👦 العربية 看看这一行在窄宽度的换行行为";
    NSMutableAttributedString *attributed = [[NSMutableAttributedString alloc] initWithString:text];
    NSRange composed = [text rangeOfString:@"👨‍👩‍👦"];
    [attributed addAttribute:NSLinkAttributeName value:@"family" range:composed];
    label.attributedText = attributed;

    XCTestExpectation *narrowMeasured = [[XCTestExpectation alloc] initWithDescription:@"Narrow label measured"];
    XCTestExpectation *wideMeasured = [[XCTestExpectation alloc] initWithDescription:@"Wide label measured"];
    __block CGSize narrow = CGSizeZero;
    __block CGSize wide = CGSizeZero;
    [label measureForWidth:105 completion:^(CGSize size) {
        narrow = size;
        [narrowMeasured fulfill];
    }];
    [label measureForWidth:240 completion:^(CGSize size) {
        wide = size;
        [wideMeasured fulfill];
    }];
    [self waitForExpectations:@[narrowMeasured, wideMeasured] timeout:3];
    XCTAssertGreaterThan(narrow.height, wide.height);
    XCTAssertLessThanOrEqual(narrow.width, 105);

    XCTestExpectation *rendered = [[XCTestExpectation alloc] initWithDescription:@"Composed link rendered"];
    __weak JobsAsyncUIKitLabel *weakLabel = label;
    label.renderCompletion = ^(BOOL didRender) {
        XCTAssertTrue(didRender);
        XCTAssertTrue(NSThread.isMainThread);
        XCTAssertEqualObjects(weakLabel.renderedTextLayout.linkValues, (@[@"family"]));
        [rendered fulfill];
    };
    [label layoutIfNeeded];
    [self waitForExpectations:@[rendered] timeout:3];
}

- (void)testSystemMonospacedFontRetainsGlyphWidth {
    JobsAsyncUIKitLabel *label = [[JobsAsyncUIKitLabel alloc] initWithFrame:CGRectZero];
    UIFont *font = [UIFont monospacedSystemFontOfSize:28 weight:UIFontWeightSemibold];
    label.adjustsFontForContentSizeCategory = NO;
    label.font = font;
    label.text = @"iiiiiiii";

    CGFloat expectedWidth = [label.text sizeWithAttributes:@{NSFontAttributeName: font}].width;
    XCTestExpectation *measured = [[XCTestExpectation alloc] initWithDescription:@"System monospaced font measured"];
    [label measureForWidth:400 completion:^(CGSize size) {
        XCTAssertEqualWithAccuracy(size.width, expectedWidth, 1);
        [measured fulfill];
    }];
    [self waitForExpectations:@[measured] timeout:3];
}

- (void)testDynamicTypeMeasuresAnAlreadyScaledFont {
    JobsAsyncUIKitLabel *label = [[JobsAsyncUIKitLabel alloc] initWithFrame:CGRectZero];
    UITraitCollection *largeText = [UITraitCollection traitCollectionWithPreferredContentSizeCategory:UIContentSizeCategoryAccessibilityExtraExtraLarge];
    UIFont *baseFont = [UIFont systemFontOfSize:17 weight:UIFontWeightSemibold];
    label.font = [UIFontMetrics.defaultMetrics scaledFontForFont:baseFont compatibleWithTraitCollection:largeText];
    label.adjustsFontForContentSizeCategory = YES;
    label.text = @"字号 · Dynamic Type";

    XCTestExpectation *measured = [[XCTestExpectation alloc] initWithDescription:@"Pre-scaled font measured"];
    [label measureForWidth:500 completion:^(CGSize size) {
        XCTAssertGreaterThan(size.width, 0);
        XCTAssertGreaterThan(size.height, 0);
        [measured fulfill];
    }];
    [self waitForExpectations:@[measured] timeout:3];
}

- (void)testShapeAndRenderedSizeUseCurrentUIKitTraits {
    UIViewController *parent = [[UIViewController alloc] init];
    UIViewController *child = [[UIViewController alloc] init];
    [parent addChildViewController:child];
    [parent.view addSubview:child.view];
    [child didMoveToParentViewController:parent];

    JobsAsyncUIKitShapeView *shape = [[JobsAsyncUIKitShapeView alloc] initWithFrame:CGRectMake(0, 0, 24, 16)];
    shape.fillColor = [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *traits) {
        return traits.userInterfaceStyle == UIUserInterfaceStyleDark ? UIColor.blueColor : UIColor.redColor;
    }];
    [child.view addSubview:shape];

    if (@available(iOS 17.0, *)) {
        shape.traitOverrides.userInterfaceStyle = UIUserInterfaceStyleLight;
        [shape updateTraitsIfNeeded];
    } else {
        UITraitCollection *light = [UITraitCollection traitCollectionWithUserInterfaceStyle:UIUserInterfaceStyleLight];
        [parent setOverrideTraitCollection:light forChildViewController:child];
    }
    XCTAssertEqual(shape.traitCollection.userInterfaceStyle, UIUserInterfaceStyleLight);
    XCTestExpectation *lightRendered = [[XCTestExpectation alloc] initWithDescription:@"Light fill rendered"];
    shape.renderCompletion = ^(BOOL didRender) {
        XCTAssertTrue(didRender);
        [lightRendered fulfill];
    };
    [shape layoutIfNeeded];
    [self waitForExpectations:@[lightRendered] timeout:3];
    XCTAssertEqual([self centerPixelOfImage:shape.renderedImage], 0xFF0000FF);

    if (@available(iOS 17.0, *)) {
        shape.traitOverrides.userInterfaceStyle = UIUserInterfaceStyleDark;
        [shape updateTraitsIfNeeded];
    } else {
        UITraitCollection *dark = [UITraitCollection traitCollectionWithUserInterfaceStyle:UIUserInterfaceStyleDark];
        [parent setOverrideTraitCollection:dark forChildViewController:child];
    }
    XCTAssertEqual(shape.traitCollection.userInterfaceStyle, UIUserInterfaceStyleDark);
    shape.frame = CGRectMake(0, 0, 48, 16);
    XCTestExpectation *darkRendered = [[XCTestExpectation alloc] initWithDescription:@"Dark fill rendered at new width"];
    shape.renderCompletion = ^(BOOL didRender) {
        XCTAssertTrue(didRender);
        [darkRendered fulfill];
    };
    [shape layoutIfNeeded];
    [self waitForExpectations:@[darkRendered] timeout:3];
    XCTAssertEqual([self centerPixelOfImage:shape.renderedImage], 0x0000FFFF);
    XCTAssertEqual(CGImageGetWidth(shape.renderedImage), 3 * CGImageGetHeight(shape.renderedImage));
}

- (uint32_t)centerPixelOfImage:(CGImageRef)image {
    if (!image) {
        return 0;
    }
    uint8_t bytes[4] = {0};
    CGColorSpaceRef space = CGColorSpaceCreateWithName(kCGColorSpaceSRGB);
    CGBitmapInfo bitmapInfo = kCGBitmapByteOrder32Big | (CGBitmapInfo)kCGImageAlphaPremultipliedLast;
    CGContextRef context = CGBitmapContextCreate(bytes, 1, 1, 8, sizeof(bytes), space, bitmapInfo);
    CGColorSpaceRelease(space);
    CGContextDrawImage(context, CGRectMake(0, 0, 1, 1), image);
    CGContextRelease(context);
    return (uint32_t)bytes[0] << 24 | (uint32_t)bytes[1] << 16 | (uint32_t)bytes[2] << 8 | bytes[3];
}

- (void)testUIKitControlsCreateNativeViewsAndKeepCallerConfiguration {
    UIView *view = JobsAsyncUIKitControls.view;
    UILabel *label = JobsAsyncUIKitControls.label;
    UIImageView *image = JobsAsyncUIKitControls.imageView;
    UIButton *button = JobsAsyncUIKitControls.button;
    UIStackView *stack = JobsAsyncUIKitControls.stackView;
    UIScrollView *scroll = JobsAsyncUIKitControls.scrollView;
    UITableView *table = [JobsAsyncUIKitControls tableViewWithStyle:UITableViewStyleInsetGrouped];
    UITableViewCell *cell = [JobsAsyncUIKitControls tableCellWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"sample"];
    UICollectionViewFlowLayout *layout = [UICollectionViewFlowLayout new];
    UICollectionView *collection = [JobsAsyncUIKitControls collectionViewWithLayout:layout];
    UIViewController *root = JobsAsyncUIKitControls.viewController;
    UINavigationController *navigation = [JobsAsyncUIKitControls navigationControllerWithRoot:root];

    [view addSubview:scroll];
    [scroll addSubview:stack];
    [stack addArrangedSubview:label];
    [stack addArrangedSubview:image];
    [stack addArrangedSubview:button];

    XCTAssertEqual(scroll.superview, view);
    XCTAssertEqualObjects(stack.arrangedSubviews, (@[label, image, button]));
    XCTAssertEqual(button.buttonType, UIButtonTypeSystem);
    XCTAssertEqual(table.style, UITableViewStyleInsetGrouped);
    XCTAssertEqualObjects(cell.reuseIdentifier, @"sample");
    XCTAssertNotNil(cell.detailTextLabel);
    XCTAssertEqual(collection.collectionViewLayout, layout);
    XCTAssertEqual(navigation.viewControllers.firstObject, root);
}

@end
