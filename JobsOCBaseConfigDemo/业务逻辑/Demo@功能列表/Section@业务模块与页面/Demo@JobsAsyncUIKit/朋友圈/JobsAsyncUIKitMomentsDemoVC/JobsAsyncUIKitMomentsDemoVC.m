//
//  JobsAsyncUIKitMomentsDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitMomentsDemoVC.h"
#import "AppDelegate+Func.h"
#import "JobsAsyncUIKitMomentCell.h"
#import "JobsAsyncUIKitMomentPost.h"

#if __has_include(<JobsMediaGrid/JobsMediaGrid.h>)
#import <JobsMediaGrid/JobsMediaGrid.h>
#else
#import "JobsMediaGrid.h"
#endif

#if __has_include(<JobsOCRefresher/JobsOCRefresher.h>)
#import <JobsOCRefresher/JobsOCRefresher.h>
#else
#import "UIScrollView+JobsOCRefresher.h"
#endif

static NSString * const JobsAsyncUIKitMomentReuseIdentifier = @"JobsAsyncUIKitMoment";
static NSString * const JobsAsyncUIKitMomentMorePrefix = @"jobs.asyncUIKit.moments.more.";
static NSUInteger const JobsAsyncUIKitMomentsPageSize = 12;
static NSUInteger const JobsAsyncUIKitMomentsLimit = 60;

@interface JobsAsyncUIKitMomentsDemoVC () <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate, UIGestureRecognizerDelegate>

Prop_strong() UITableView *timelineView;
Prop_strong() NSMutableArray<JobsAsyncUIKitMomentPost *> *posts;
Prop_strong() NSMutableDictionary<NSString *, JobsAsyncUIKitMomentPost *> *editedPosts;
Prop_strong() NSDictionary<NSString *, JobsOCMediaItem *> *mediaItems;
Prop_strong() NSMutableDictionary<NSString *, NSString *> *drafts;
Prop_copy() NSString *activeCommentID;
Prop_strong() UIStackView *commentComposer;
Prop_strong() UITextField *commentField;
Prop_strong() UIButton *sendCommentButton;
Prop_strong() NSLayoutConstraint *timelineSafeBottom;
Prop_strong() NSLayoutConstraint *timelineComposerBottom;
@property (nonatomic, weak) JobsAsyncUIKitMomentCell *cellWithActions;
Prop_strong() UITapGestureRecognizer *dismissActionsTap;

@end

@implementation JobsAsyncUIKitMomentsDemoVC

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    NSString *title = self.demoNavigationTitle().jobsTr();
    self.byTitle(title);
    self.gk_navTitle = title;
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self dismissActions];
    if (self.isMovingFromParentViewController || self.isBeingDismissed) {
        [self.commentField resignFirstResponder];
    }
}

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"朋友圈";
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installTimeline];
    };
}

- (void)installTimeline {
    self.parityScrollView.byRemove();
    self.posts = [NSMutableArray arrayWithCapacity:JobsAsyncUIKitMomentsLimit];
    self.editedPosts = NSMutableDictionary.dictionary;
    self.drafts = NSMutableDictionary.dictionary;
    [self appendSamplePosts];
    if (![IQKeyboardManager.sharedManager.disabledDistanceHandlingClasses containsObject:self.class]) {
        [IQKeyboardManager.sharedManager.disabledDistanceHandlingClasses addObject:self.class];
    }
    if (![IQKeyboardManager.sharedManager.disabledTouchResignedClasses containsObject:self.class]) {
        [IQKeyboardManager.sharedManager.disabledTouchResignedClasses addObject:self.class];
    }

    self.timelineView
        .addOn(self.view)
        .byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.gk_navigationBar.mas_bottom);
            make.leading.trailing.equalTo(self.view);
        });
    self.commentComposer
        .addOn(self.view)
        .byAdd(^(MASConstraintMaker *make) {
            make.left.equalTo(self.view.mas_safeAreaLayoutGuideLeft);
            make.right.equalTo(self.view.mas_safeAreaLayoutGuideRight);
        });
    [self.commentComposer.bottomAnchor constraintEqualToAnchor:self.view.keyboardLayoutGuide.topAnchor].active = YES;
    self.timelineSafeBottom = [self.timelineView.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor];
    self.timelineComposerBottom = [self.timelineView.bottomAnchor constraintEqualToAnchor:self.commentComposer.topAnchor];
    self.timelineSafeBottom.active = YES;
    self.view.byAddGestureRecognizer(self.dismissActionsTap);
}

- (UITapGestureRecognizer *)dismissActionsTap {
    if (!_dismissActionsTap) {
        _dismissActionsTap = jobsMakeTapGesture(^(__kindof UITapGestureRecognizer *gesture) {
            gesture
                .byDelegate(self)
                .byCancelsTouchesInView(NO)
                .byDelaysTouchesEnded(NO);
            [gesture addTarget:self action:@selector(dismissActions)];
        });
    }
    return _dismissActionsTap;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    if (gestureRecognizer != self.dismissActionsTap) {
        return YES;
    }
    JobsAsyncUIKitMomentCell *cell = self.cellWithActions;
    if (!cell.areActionsVisible || [cell containsActionsTouch:touch]) {
        return NO;
    }
    for (UIView *view = touch.view; view && view != self.view; view = view.superview) {
        if ([view.accessibilityIdentifier hasPrefix:JobsAsyncUIKitMomentMorePrefix]) {
            return NO;
        }
    }
    return YES;
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer
        shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer {
    return gestureRecognizer == self.dismissActionsTap;
}

- (void)toggleActionsForCell:(JobsAsyncUIKitMomentCell *)cell {
    BOOL show = !cell.areActionsVisible;
    [self dismissActions];
    cell.actionsVisible = show;
    self.cellWithActions = show ? cell : nil;
}

- (void)dismissActions {
    self.cellWithActions.actionsVisible = NO;
    self.cellWithActions = nil;
}

- (UITableView *)timelineView {
    if (!_timelineView) {
        __weak typeof(self) weakSelf = self;
        _timelineView = jobsMakeTableViewByPlain(^(__kindof UITableView *view) {
            view
                .byDataSource(self)
                .byDelegate(self)
                .byRowHeight(UITableViewAutomaticDimension)
                .byEstimatedRowHeight(258)
                .bySelfSizingInvalidation(UITableViewSelfSizingInvalidationEnabledIncludingConstraints)
                .bySeparatorInset(UIEdgeInsetsMake(0, 70, 0, 16))
                .byRegisterCellOnID(JobsAsyncUIKitMomentCell.class, JobsAsyncUIKitMomentReuseIdentifier)
                .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
                .byKeyboardDismissMode(UIScrollViewKeyboardDismissModeInteractive)
                .jobs_enableRefreshHaptics(YES)
                .jobs_byRefreshHeaderWithAction(^{
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [weakSelf reloadTimeline];
                    });
                })
                .jobs_byRefreshFooterWithAction(^{
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [weakSelf loadMorePosts];
                    });
                })
                .byBgColor(JobsSystemBackgroundColor)
                .byAccessibilityIdentifier(@"jobs.asyncUIKit.momentsPage");
        });
    }
    return _timelineView;
}

- (NSDictionary<NSString *, JobsOCMediaItem *> *)mediaItems {
    if (!_mediaItems) {
        NSMutableDictionary<NSString *, JobsOCMediaItem *> *assets = [NSMutableDictionary dictionaryWithCapacity:11];
        for (NSUInteger number = 1; number <= 9; number++) {
            NSString *name = [NSString stringWithFormat:@"真人%02lu", (unsigned long)number];
            NSString *filename = [NSString stringWithFormat:@"JobsAsyncUIKitMoment%02lu", (unsigned long)number];
            NSURL *URL = [NSBundle.mainBundle URLForResource:filename withExtension:@"jpg"];
            if (URL) {
                assets[name] = [JobsOCMediaItem imageAtURL:URL kind:JobsOCMediaKindImage];
            }
        }
        NSURL *video = JobsOCSplashBundledVideoURL();
        if (video) {
            assets[@"开屏视频"] = [JobsOCMediaItem videoAtURL:video];
        }
        NSURL *animated = [NSBundle.mainBundle URLForResource:@"JobsAvatarVideoPreview" withExtension:@"gif"];
        if (animated) {
            assets[@"JobsAvatarVideoPreview"] = [JobsOCMediaItem imageAtURL:animated kind:JobsOCMediaKindAnimatedImage];
        }
        _mediaItems = assets.copy;
    }
    return _mediaItems;
}

- (void)appendSamplePosts {
    NSUInteger limit = MIN(self.posts.count + JobsAsyncUIKitMomentsPageSize, JobsAsyncUIKitMomentsLimit);
    while (self.posts.count < limit) {
        NSUInteger index = self.posts.count;
        NSString *postID = [NSString stringWithFormat:@"%lu", (unsigned long)(index + 1)];
        [self.posts addObject:self.editedPosts[postID] ?: [JobsAsyncUIKitMomentPost sampleWithIndex:index]];
    }
}

- (void)reloadTimeline {
    [self dismissActions];
    [self.posts removeAllObjects];
    [self appendSamplePosts];
    [self.timelineView reloadData];
    [self.timelineView jobs_switchRefreshAt:JobsOCRefreshPositionFooter toState:JobsOCRefreshStateIdle];
    [self.timelineView jobs_switchRefreshAt:JobsOCRefreshPositionHeader toState:JobsOCRefreshStateIdle];
}

- (void)loadMorePosts {
    [self dismissActions];
    NSUInteger previousCount = self.posts.count;
    [self appendSamplePosts];
    NSMutableArray<NSIndexPath *> *rows = [NSMutableArray arrayWithCapacity:self.posts.count - previousCount];
    for (NSUInteger index = previousCount; index < self.posts.count; index++) {
        [rows addObject:[NSIndexPath indexPathForRow:index inSection:0]];
    }
    if (rows.count) {
        [self.timelineView insertRowsAtIndexPaths:rows withRowAnimation:UITableViewRowAnimationNone];
    }
    JobsOCRefreshState state = self.posts.count == JobsAsyncUIKitMomentsLimit
        ? JobsOCRefreshStateDisabled : JobsOCRefreshStateIdle;
    [self.timelineView jobs_switchRefreshAt:JobsOCRefreshPositionFooter toState:state];
}

- (NSUInteger)indexForPostID:(NSString *)postID {
    return [self.posts indexOfObjectPassingTest:^BOOL(JobsAsyncUIKitMomentPost *post, NSUInteger index, BOOL *stop) {
        return [post.stableID isEqualToString:postID];
    }];
}

- (void)reloadPostWithID:(NSString *)postID {
    NSUInteger index = [self indexForPostID:postID];
    if (index == NSNotFound) {
        return;
    }
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:index inSection:0];
    [self.timelineView reloadRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationNone];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.posts.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    JobsAsyncUIKitMomentCell *cell = [tableView dequeueReusableCellWithIdentifier:JobsAsyncUIKitMomentReuseIdentifier
                                                                    forIndexPath:indexPath];
    __weak typeof(self) weakSelf = self;
    cell.onExpand = ^(NSString *postID) {
        [weakSelf toggleExpansionForPostID:postID];
    };
    cell.onLike = ^(NSString *postID) {
        [weakSelf toggleLikeForPostID:postID];
    };
    cell.onComment = ^(NSString *postID) {
        [weakSelf presentCommentsForPostID:postID];
    };
    cell.onMore = ^(JobsAsyncUIKitMomentCell *sender) {
        [weakSelf toggleActionsForCell:sender];
    };
    JobsAsyncUIKitMomentPost *post = self.posts[indexPath.row];
    NSMutableArray<JobsOCMediaItem *> *items = [NSMutableArray arrayWithCapacity:post.media.count];
    for (NSString *name in post.media) {
        JobsOCMediaItem *item = self.mediaItems[name];
        if (item) {
            [items addObject:item];
        }
    }
    [cell configureWithPost:post mediaItems:items];
    return cell;
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    if ([cell isKindOfClass:JobsAsyncUIKitMomentCell.class]) {
        [(JobsAsyncUIKitMomentCell *)cell resumeVisibleTextRendering];
    }
}

- (void)tableView:(UITableView *)tableView didEndDisplayingCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (cell == self.cellWithActions) {
        [self dismissActions];
    }
    if ([cell isKindOfClass:JobsAsyncUIKitMomentCell.class] && (NSUInteger)indexPath.row < self.posts.count) {
        [(JobsAsyncUIKitMomentCell *)cell cancelIfRepresentingPost:self.posts[indexPath.row].stableID];
    }
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    [self dismissActions];
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (scrollView.isDragging || scrollView.isDecelerating) {
        [self dismissActions];
    }
}

- (BOOL)scrollViewShouldScrollToTop:(UIScrollView *)scrollView {
    [self dismissActions];
    return YES;
}

- (void)toggleExpansionForPostID:(NSString *)postID {
    NSUInteger index = [self indexForPostID:postID];
    if (index != NSNotFound) {
        JobsAsyncUIKitMomentPost *post = self.posts[index];
        post.expanded = !post.isExpanded;
        self.editedPosts[postID] = post;
        [self reloadPostWithID:postID];
    }
}

- (void)toggleLikeForPostID:(NSString *)postID {
    NSUInteger index = [self indexForPostID:postID];
    if (index != NSNotFound) {
        JobsAsyncUIKitMomentPost *post = self.posts[index];
        post.liked = !post.isLiked;
        post.likeCount = post.isLiked ? post.likeCount + 1 : MAX(1, post.likeCount) - 1;
        self.editedPosts[postID] = post;
        [self reloadPostWithID:postID];
    }
}

- (UITextField *)commentField {
    if (!_commentField) {
        _commentField = jobsMakeTextField(^(__kindof UITextField *field) {
            field
                .byPlaceholder(@"写一条评论".jobsTr())
                .byBorderStyle(UITextBorderStyleRoundedRect)
                .byFont([UIFont preferredFontForTextStyle:UIFontTextStyleBody])
                .byReturnKeyType(UIReturnKeySend)
                .byDelegate(self)
                .byAccessibilityIdentifier(@"jobs.asyncUIKit.moments.composer.input");
        });
    }
    return _commentField;
}

- (UIButton *)sendCommentButton {
    if (!_sendCommentButton) {
        __weak typeof(self) weakSelf = self;
        _sendCommentButton = jobsMakeButton(^(__kindof UIButton *button) {
            UIButtonConfiguration *configuration = UIButtonConfiguration.tintedButtonConfiguration;
            configuration.title = @"发送".jobsTr();
            button
                .byConfiguration(configuration)
                .byAccessibilityIdentifier(@"jobs.asyncUIKit.moments.composer.send");
            [button addAction:jobsMakeAction(configuration.title, nil, nil, ^(UIAction *unused) {
                [weakSelf sendComment];
            }, nil) forControlEvents:UIControlEventTouchUpInside];
        });
        _sendCommentButton.byAdd(^(MASConstraintMaker *make) {
            make.size.greaterThanOrEqualTo(@44);
        });
    }
    return _sendCommentButton;
}

- (UIStackView *)commentComposer {
    if (!_commentComposer) {
        _commentComposer = jobsMakeStackView(^(__kindof UIStackView *stack) {
            stack
                .byAxis(UILayoutConstraintAxisHorizontal)
                .byAlignment(UIStackViewAlignmentCenter)
                .bySpacing(10)
                .byBgColor(JobsSecondarySystemBackgroundColor)
                .byHidden(YES);
            stack.layoutMargins = UIEdgeInsetsMake(6, 14, 6, 14);
            stack.layoutMarginsRelativeArrangement = YES;
            [stack addArrangedSubview:self.commentField];
            [stack addArrangedSubview:self.sendCommentButton];
        });
    }
    return _commentComposer;
}

- (void)presentCommentsForPostID:(NSString *)postID {
    if ([self indexForPostID:postID] == NSNotFound) {
        return;
    }
    if (![self.activeCommentID isEqualToString:postID]) {
        if (self.activeCommentID) {
            self.drafts[self.activeCommentID] = self.commentField.text;
        }
        self.activeCommentID = postID;
        self.commentField.byText(self.drafts[postID]);
    }
    self.commentComposer.byHidden(NO);
    self.timelineSafeBottom.active = NO;
    self.timelineComposerBottom.active = YES;
    if (![self.commentField becomeFirstResponder]) {
        [self hideCommentComposer];
    }
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [self sendComment];
    return NO;
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (self.activeCommentID) {
        self.drafts[self.activeCommentID] = textField.text;
    }
    [self hideCommentComposer];
}

- (void)hideCommentComposer {
    self.activeCommentID = nil;
    self.timelineComposerBottom.active = NO;
    self.timelineSafeBottom.active = YES;
    self.commentComposer.byHidden(YES);
}

- (void)sendComment {
    NSString *postID = self.activeCommentID;
    if (!postID || self.commentField.markedTextRange) {
        return;
    }
    NSString *text = [self.commentField.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    NSUInteger index = [self indexForPostID:postID];
    if (!text.length || index == NSNotFound) {
        return;
    }
    JobsAsyncUIKitMomentPost *post = self.posts[index];
    post.comments = [post.comments arrayByAddingObject:[NSString stringWithFormat:@"我：%@".jobsTr(), text]];
    self.editedPosts[postID] = post;
    self.drafts[postID] = nil;
    self.activeCommentID = nil;
    self.commentField.byText(nil);
    [self.commentField resignFirstResponder];
    [self reloadPostWithID:postID];
}

@end
