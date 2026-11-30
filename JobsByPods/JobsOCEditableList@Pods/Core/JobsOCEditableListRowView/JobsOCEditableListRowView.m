//
//  JobsOCEditableListRowView.m
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCEditableListRowView.h"
#import <Masonry/Masonry.h>

@interface JobsOCEditableListRowView ()

@property (nonatomic, strong) UIStackView *body;
@property (nonatomic, strong) UILongPressGestureRecognizer *ignoredLongPress;

@end

@implementation JobsOCEditableListRowView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.actionListIdentifier = @"jobs.editableList.actions";
        __weak typeof(self) weakSelf = self;
        self.didBeginReveal = ^{
            JobsOCEditableListRowView *row = weakSelf;
            if (row.didBeginSwipe) {
                row.didBeginSwipe(row);
            }
        };
        self.actionVisibilityDidChange = ^(BOOL visible) {
            weakSelf.isAccessibilityElement = !visible;
        };
        _body = [[UIStackView alloc] init];
        _body.alignment = UIStackViewAlignmentCenter;
        _body.spacing = 12;
        _body.layoutMarginsRelativeArrangement = YES;
        _body.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(8, 16, 8, 16);
        _body.backgroundColor = UIColor.systemBackgroundColor;
        [self.contentView addSubview:_body];
        [_body mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.contentView);
            make.height.greaterThanOrEqualTo(@62);
        }];

        _ignoredLongPress = [[UILongPressGestureRecognizer alloc] initWithTarget:nil action:NULL];
        _ignoredLongPress.enabled = NO;
        [_body addGestureRecognizer:_ignoredLongPress];
    }
    return self;
}

- (void)setAbsorbsLongPress:(BOOL)absorbsLongPress {
    self.ignoredLongPress.enabled = absorbsLongPress;
}

- (BOOL)absorbsLongPress {
    return self.ignoredLongPress.enabled;
}

- (void)configureWithItem:(JobsOCListItem *)item
                 content:(UIView *)content
                checkbox:(UIView *)checkbox
                 checked:(BOOL)checked
                 actions:(NSArray<JobsOCListAction *> *)actions {
    for (UIView *view in self.body.arrangedSubviews) {
        [view removeFromSuperview];
    }
    if (checkbox) {
        checkbox.userInteractionEnabled = NO;
        [self.body addArrangedSubview:checkbox];
        [checkbox mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.height.mas_equalTo(24);
        }];
    }
    [self.body addArrangedSubview:content];
    self.accessibilityLabel = item.subtitle.length ? [@[item.title, item.subtitle] componentsJoinedByString:@", "] : item.title;
    self.accessibilityTraits = UIAccessibilityTraitButton | (checked ? UIAccessibilityTraitSelected : 0);
    self.isAccessibilityElement = YES;

    NSMutableArray<UIButton *> *buttons = [NSMutableArray arrayWithCapacity:actions.count];
    for (JobsOCListAction *action in actions) {
        __weak typeof(self) weakSelf = self;
        UIButton *button = [JobsOCListCellSwipeActionsView buttonWithTitle:action.title image:action.image
                                                                    color:action.color showsTitle:action.showsTitle
                                                                  handler:^{
            [weakSelf closeActionsAnimated:NO];
            action.perform(item);
        }];
        button.accessibilityIdentifier = [@"jobs.editableList.action." stringByAppendingString:action.title];
        [buttons addObject:button];
    }
    [self configureActionButtons:buttons];
}

- (BOOL)accessibilityActivate {
    if (self.activate) {
        self.activate();
        return YES;
    }
    return [super accessibilityActivate];
}

@end
