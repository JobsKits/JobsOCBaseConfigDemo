//
//  JobsOCMediaGridTests.m
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#if __has_include(<JobsMediaGrid/JobsMediaGrid.h>)
#import <JobsMediaGrid/JobsMediaGrid.h>
#else
#import "JobsMediaGrid.h"
#endif
#import <XCTest/XCTest.h>

@interface JobsOCMediaGridTests : XCTestCase
@end

@implementation JobsOCMediaGridTests

- (void)testAnEditorAddsOneSlotUntilFullAndClampsTheInput {
    JobsOCMediaGridView *grid = [[JobsOCMediaGridView alloc] initWithFrame:CGRectZero];
    XCTAssertEqual(grid.visibleSlotCount, 0);
    grid.editing = YES;
    XCTAssertEqual(grid.visibleSlotCount, 1);

    NSMutableArray<JobsOCMediaItem *> *items = [NSMutableArray array];
    for (NSUInteger index = 0; index < 11; index++) {
        NSURL *URL = [NSURL fileURLWithPath:[NSString stringWithFormat:@"/test-photo-%lu.jpg", (unsigned long)index]];
        [items addObject:[JobsOCMediaItem imageAtURL:URL kind:JobsOCMediaKindImage]];
    }
    grid.items = [items subarrayWithRange:NSMakeRange(0, 8)];
    XCTAssertEqual(grid.visibleSlotCount, 9);
    grid.items = items;
    XCTAssertEqual(grid.items.count, 9);
    XCTAssertEqual(grid.visibleSlotCount, 9);
    grid.editing = NO;
    XCTAssertEqual(grid.visibleSlotCount, 9);
}

- (void)testOnlyEditingCanSwapAndRemoveMixedMedia {
    JobsOCMediaItem *image = [JobsOCMediaItem imageAtURL:[NSURL fileURLWithPath:@"/test.jpg"] kind:JobsOCMediaKindImage];
    JobsOCMediaItem *video = [JobsOCMediaItem videoAtURL:[NSURL fileURLWithPath:@"/test.mov"]];
    JobsOCMediaGridView *grid = [[JobsOCMediaGridView alloc] initWithFrame:CGRectZero];
    grid.items = @[image, video];
    XCTAssertFalse([grid moveItemAtIndex:0 toIndex:1]);
    XCTAssertFalse([grid removeItemAtIndex:0]);
    __block NSUInteger updates = 0;
    grid.onItemsChanged = ^(NSArray<JobsOCMediaItem *> *items) {
        updates++;
    };
    grid.editing = YES;
    XCTAssertTrue([grid moveItemAtIndex:0 toIndex:1]);
    XCTAssertEqualObjects(grid.items.firstObject, video);
    XCTAssertTrue([grid removeItemAtIndex:1]);
    XCTAssertEqualObjects(grid.items, (@[video]));
    XCTAssertEqual(grid.visibleSlotCount, 2);
    XCTAssertEqual(updates, 2);
    XCTAssertFalse([grid removeItemAtIndex:4]);
}

- (void)testDeletingAMiddleTileMovesAssetsForwardAndKeepsAddAtTheEnd {
    JobsOCMediaItem *a = [JobsOCMediaItem videoAtURL:[NSURL fileURLWithPath:@"/a.mov"]];
    JobsOCMediaItem *b = [JobsOCMediaItem videoAtURL:[NSURL fileURLWithPath:@"/b.mov"]];
    JobsOCMediaItem *c = [JobsOCMediaItem videoAtURL:[NSURL fileURLWithPath:@"/c.mov"]];
    JobsOCMediaItem *d = [JobsOCMediaItem videoAtURL:[NSURL fileURLWithPath:@"/d.mov"]];
    JobsOCMediaGridView *grid = [[JobsOCMediaGridView alloc] initWithFrame:CGRectZero];
    grid.items = @[a, b, c];
    XCTAssertEqual([grid insertItems:@[d]], 0);
    grid.editing = YES;
    UIButton *third = nil;
    for (UIView *view in grid.subviews) {
        if ([view.accessibilityIdentifier isEqualToString:@"jobs.mediaGrid.tile.2"]) {
            third = (UIButton *)view;
            break;
        }
    }
    XCTAssertNotNil(third);
    XCTAssertTrue([grid removeItemAtIndex:1]);
    XCTAssertEqualObjects(grid.items, (@[a, c]));
    XCTAssertEqual(third.tag, 1);
    XCTAssertEqualObjects(third.accessibilityIdentifier, @"jobs.mediaGrid.tile.1");
    UIButton *add = [self addButtonInGrid:grid];
    XCTAssertNotNil(add);
    XCTAssertEqual(add.tag, 2);

    NSArray<JobsOCMediaItem *> *batch = @[d, b];
    XCTAssertEqual([grid insertItems:batch], 2);
    XCTAssertEqualObjects(grid.items, (@[a, c, d, b]));
    XCTAssertEqual([self addButtonInGrid:grid].tag, 4);

    XCTAssertTrue([grid removeItemAtIndex:3]);
    XCTAssertEqual([self addButtonInGrid:grid].tag, 3);
    grid.editing = NO;
    XCTAssertNil([self addButtonInGrid:grid]);
    XCTAssertEqualObjects(grid.items, (@[a, c, d]));
}

- (void)testDeletingOnlyAssetReturnsTheAddTileToTheFirstSlot {
    JobsOCMediaItem *image = [JobsOCMediaItem imageAtURL:[NSURL fileURLWithPath:@"/test.jpg"] kind:JobsOCMediaKindImage];
    JobsOCMediaGridView *grid = [[JobsOCMediaGridView alloc] initWithFrame:CGRectZero];
    grid.items = @[image];
    grid.editing = YES;
    XCTAssertTrue([grid removeItemAtIndex:0]);
    XCTAssertEqual(grid.items.count, 0);
    XCTAssertEqual(grid.visibleSlotCount, 1);
    UIButton *add = [self addButtonInGrid:grid];
    XCTAssertNotNil(add);
    XCTAssertEqual(add.tag, 0);
    grid.editing = NO;
    XCTAssertEqual(grid.visibleSlotCount, 0);
}

- (UIButton *)addButtonInGrid:(JobsOCMediaGridView *)grid {
    for (UIView *view in grid.subviews) {
        if ([view.accessibilityIdentifier hasSuffix:@".add"]) {
            return (UIButton *)view;
        }
    }
    return nil;
}

- (void)testResourceLongPressStaysEnabledInReadOnlyAndEditingModes {
    JobsOCMediaGridView *grid = [[JobsOCMediaGridView alloc] initWithFrame:CGRectZero];
    NSArray<UIGestureRecognizer *> *gestures = grid.gestureRecognizers;
    XCTAssertEqual(gestures.count, 1);
    XCTAssertTrue([gestures.firstObject isKindOfClass:UILongPressGestureRecognizer.class]);
    UILongPressGestureRecognizer *longPress = (UILongPressGestureRecognizer *)gestures.firstObject;
    XCTAssertTrue(longPress.enabled);
    XCTAssertTrue(longPress.cancelsTouchesInView);
    XCTAssertEqual(longPress.numberOfTouchesRequired, 1);
    XCTAssertEqualWithAccuracy(longPress.minimumPressDuration, 0.45, 0.001);
    grid.editing = YES;
    XCTAssertTrue(longPress.enabled);
    grid.editing = NO;
    XCTAssertEqualObjects(grid.gestureRecognizers, gestures);
    XCTAssertTrue(longPress.enabled);
}

- (void)testBrowserBoundsInitialIndexAndUsesFullScreen {
    JobsOCMediaItem *image = [JobsOCMediaItem imageAtURL:[NSURL fileURLWithPath:@"/test.jpg"] kind:JobsOCMediaKindImage];
    JobsOCMediaBrowserViewController *browser = [[JobsOCMediaBrowserViewController alloc] initWithItems:@[image] initialIndex:100];
    XCTAssertEqual(browser.currentIndex, 0);
    XCTAssertEqual(browser.modalPresentationStyle, UIModalPresentationFullScreen);
}

@end
