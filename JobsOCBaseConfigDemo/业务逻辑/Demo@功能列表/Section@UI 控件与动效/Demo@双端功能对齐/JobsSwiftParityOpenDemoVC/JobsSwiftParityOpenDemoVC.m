//
//  JobsSwiftParityOpenDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年7月23日，星期四.
//

#import "JobsSwiftParityOpenDemoVC.h"

@interface JobsSwiftParityOpenDemoVC ()

Prop_strong()UITextField *URLField;

@end

@implementation JobsSwiftParityOpenDemoVC

-(JobsRetStrByVoidBlock _Nonnull)demoNavigationTitle{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"JobsOpen";
    };
}

-(JobsRetStrByVoidBlock _Nonnull)demoDescription{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"通过 JobsOCOpen 统一入口打开外部 URL。";
    };
}

-(JobsRetStrByVoidBlock _Nonnull)demoIconName{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"arrow.up.right.square.fill";
    };
}

-(JobsRetStrByVoidBlock _Nonnull)primaryActionTitle{
    @jobs_weakify(self)
    return ^NSString *_Nullable{
        @jobs_strongify(self)
        if (!self) return nil;
        return @"打开 Apple 官网";
    };
}

-(BOOL)showsInlineStatus {
    return NO;
}

-(jobsByVoidBlock _Nonnull)configureDemo {
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;

        [self.primaryActionBtn mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.introLab.mas_bottom).offset(JobsWidth(14));
            make.left.right.equalTo(self.contentView).inset(JobsWidth(18));
            make.height.mas_greaterThanOrEqualTo(48);
        }];
        [self.previewView removeFromSuperview];
        UIButton *openButton = jobsMakeButton(^(UIButton *button) {
            button
                .jobsResetBtnTitle(@"打开".jobsTr())
                .jobsResetBtnTitleCor(UIColor.systemBlueColor);
            button.onClickBy(^(UIButton *sender) {
                    @jobs_strongify(self)
                    if (!self) return;
                    [self openExternalURL:self.URLField.text ?: @""];
                });
            button.byAccessibilityIdentifier(@"jobs.open.submit");
        });
        [openButton setContentCompressionResistancePriority:UILayoutPriorityRequired
                                                     forAxis:UILayoutConstraintAxisHorizontal];
        UIStackView *row = [[UIStackView alloc] initWithArrangedSubviews:@[self.URLField, openButton]];
        row.spacing = 8;
        row.addOn(self.contentView).byAdd(^(MASConstraintMaker *make) {
            make.top.equalTo(self.primaryActionBtn.mas_bottom).offset(JobsWidth(14));
            make.left.right.equalTo(self.primaryActionBtn);
            make.height.mas_greaterThanOrEqualTo(44);
            make.bottom.equalTo(self.contentView).inset(JobsWidth(30));
        });
        [openButton mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.mas_greaterThanOrEqualTo(56);
        }];
    };
}

-(jobsByVoidBlock _Nonnull)performPrimaryAction{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [self openExternalURL:@"https://www.apple.com"];
    };
}

-(void)openExternalURL:(NSString *)address {
    [self.view endEditing:YES];
    if (address.jobs_open() != JobsOCOpenResultOpened) {
        @"无法打开这个 URL".jobsTr().toast();
    }
}

-(UITextField *)URLField {
    if (!_URLField) {
        _URLField = jobsMakeTextField(^(UITextField *field) {
            field.placeholder = @"输入或粘贴 URL".jobsTr();
            field.borderStyle = UITextBorderStyleRoundedRect;
            field.keyboardType = UIKeyboardTypeURL;
            field.autocorrectionType = UITextAutocorrectionTypeNo;
            field.autocapitalizationType = UITextAutocapitalizationTypeNone;
            field.accessibilityIdentifier = @"jobs.open.address";
        });
        [_URLField setContentCompressionResistancePriority:UILayoutPriorityDefaultLow
                                                   forAxis:UILayoutConstraintAxisHorizontal];
    }
    return _URLField;
}

@end
