//
//  JobsOCListDeleteConfirmation.m
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCListDeleteConfirmation.h"
#import <Masonry/Masonry.h>

@interface JobsOCListDeleteConfirmation ()

@property (nonatomic, copy) NSString *prompt;
@property (nonatomic, copy) NSString *deleteTitle;
@property (nonatomic, copy) NSString *cancelTitle;
@property (nonatomic, copy) dispatch_block_t confirm;

@end

@implementation JobsOCListDeleteConfirmation

- (instancetype)initWithTitle:(NSString *)title
                  deleteTitle:(NSString *)deleteTitle
                  cancelTitle:(NSString *)cancelTitle
                      confirm:(dispatch_block_t)confirm {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _prompt = [title copy];
        _deleteTitle = [deleteTitle copy];
        _cancelTitle = [cancelTitle copy];
        _confirm = [confirm copy];
        self.modalPresentationStyle = UIModalPresentationOverFullScreen;
        self.modalTransitionStyle = UIModalTransitionStyleCrossDissolve;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor.blackColor colorWithAlphaComponent:0.42];
    self.view.accessibilityViewIsModal = YES;

    UILabel *label = [[UILabel alloc] init];
    label.text = self.prompt;
    label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleHeadline];
    label.adjustsFontForContentSizeCategory = YES;
    label.numberOfLines = 0;
    label.textAlignment = NSTextAlignmentCenter;
    label.accessibilityTraits = UIAccessibilityTraitHeader;

    UIButton *remove = [self buttonWithTitle:self.deleteTitle destructive:YES];
    UIButton *cancel = [self buttonWithTitle:self.cancelTitle destructive:NO];
    remove.accessibilityIdentifier = @"jobs.editableList.confirmDelete";
    cancel.accessibilityIdentifier = @"jobs.editableList.cancelDelete";
    UIStackView *actions = [[UIStackView alloc] initWithArrangedSubviews:@[remove, cancel]];
    actions.spacing = 12;
    actions.distribution = UIStackViewDistributionFillEqually;
    actions.semanticContentAttribute = UISemanticContentAttributeForceLeftToRight;

    UIStackView *card = [[UIStackView alloc] initWithArrangedSubviews:@[label, actions]];
    card.axis = UILayoutConstraintAxisVertical;
    card.spacing = 20;
    card.layoutMarginsRelativeArrangement = YES;
    card.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(20, 18, 18, 18);
    card.backgroundColor = UIColor.secondarySystemBackgroundColor;
    card.layer.cornerRadius = 20;
    [self.view addSubview:card];
    [card mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.view);
        make.left.greaterThanOrEqualTo(self.view.mas_safeAreaLayoutGuideLeft).offset(20);
        make.right.lessThanOrEqualTo(self.view.mas_safeAreaLayoutGuideRight).offset(-20);
        make.width.equalTo(@340).priorityHigh();
    }];
}

- (UIButton *)buttonWithTitle:(NSString *)title destructive:(BOOL)destructive {
    UIButtonConfiguration *configuration = UIButtonConfiguration.filledButtonConfiguration;
    configuration.title = title;
    configuration.baseBackgroundColor = destructive ? [UIColor colorWithRed:0.74 green:0.10 blue:0.17 alpha:1] : UIColor.tertiarySystemFillColor;
    configuration.baseForegroundColor = destructive ? UIColor.whiteColor : UIColor.labelColor;
    configuration.titleLineBreakMode = NSLineBreakByWordWrapping;
    UIButton *button = [UIButton buttonWithConfiguration:configuration primaryAction:nil];
    [button addTarget:self action:destructive ? @selector(remove) : @selector(cancel) forControlEvents:UIControlEventTouchUpInside];
    [button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.greaterThanOrEqualTo(@44);
    }];
    return button;
}

- (void)remove {
    dispatch_block_t confirm = self.confirm;
    self.confirm = nil;
    [self dismissViewControllerAnimated:YES completion:confirm];
}

- (void)cancel {
    self.confirm = nil;
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (BOOL)accessibilityPerformEscape {
    [self cancel];
    return YES;
}

@end
