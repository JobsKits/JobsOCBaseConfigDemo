//
//  NSObject+SYSAlertController.m
//  SYSAlertControllerExtra
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "NSObject+SYSAlertController.h"
#import <SYSAlertControllerExtra/NSString+Extra.h>

// JOBS_LOCAL_PROPERTY_DSL_DECLARATION_AUTOGEN_BEGIN UIPopoverPresentationController
@interface UIPopoverPresentationController (JobsLocalPropertyDSLAutogen_0598540b1b)
-(JobsRetUIPopoverPresentationControllerByCGRectBlock _Nonnull)bySourceRect;
-(JobsRetUIPopoverPresentationControllerByUIPopoverArrowDirectionBlock _Nonnull)byPermittedArrowDirections;
-(JobsRetUIPopoverPresentationControllerByUIViewBlock _Nonnull)bySourceView;
-(void)setPermittedArrowDirections:(UIPopoverArrowDirection)data;
-(void)setSourceRect:(CGRect)data;
-(void)setSourceView:(UIView * _Nullable)data;
@end
// JOBS_LOCAL_PROPERTY_DSL_DECLARATION_AUTOGEN_END UIPopoverPresentationController

@implementation NSObject (SYSAlertController)

/// 屏幕正中央的Alert
/// @param config 配置文件
/// @param alertVCBlock 返回这个UIAlertController *
/// @param completionBlock 结束完成以后的block
+(void)showSYSAlertViewConfig:(nonnull SYSAlertControllerConfig *)config
                 alertVCBlock:(nullable jobsByIDBlock)alertVCBlock
              completionBlock:(nullable jobsByVoidBlock)completionBlock{
//    @jobs_weakify(config)
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:config.title
                                                                             message:config.message
                                                                      preferredStyle:UIAlertControllerStyleAlert];
    if(config.alertBtnActionArr.count == config.btnTitleArr.count){
        for (int i = 0; i < config.alertBtnActionArr.count; i++) {
            UIAlertAction *okAction = [UIAlertAction actionWithTitle:config.btnTitleArr[i]
                                                               style:config.isSeparateStyle ? (i == config.alertBtnActionArr.count - 1 ? UIAlertActionStyleCancel : UIAlertActionStyleDefault) : UIAlertActionStyleDefault
                                                             handler:^(UIAlertAction * _Nonnull action) {
//                @strongify(config)
                if (!config.funcInWhere) {
                    config.byFuncInWhere(config.targetVC);
                }
                // 核心方法:截取最后2个字符，如果是“：”则进行参数拼接
                NSString *methodName = config.alertBtnActionArr[i];
                if (isNull(methodName)) {
                    if (alertVCBlock) alertVCBlock(alertController);
                    return;
                }
                NSMutableArray *parameters = nil;
                if (config.parametersArr.count) {
                    parameters = config.parametersArr[i];
                    if ([methodName substringFromIndex:methodName.length - 1].isEqualToString(@":")) {
                        parameters.add(action);
                    }
                }
                [NSObject methodName:config.alertBtnActionArr[i]
                           targetObj:config.funcInWhere
                         paramarrays:parameters];
            }];
            [alertController addAction:okAction];
        }
    }else @"参数配置错误，请检查".jobsTr().toast();
    if (alertVCBlock) alertVCBlock(alertController);
    [config.targetVC presentViewController:alertController
                                  animated:config.animated
                                completion:completionBlock];
}
/// 屏幕下部出现的Alert
/// @param config 配置文件
/// @param alertVCBlock 返回这个UIAlertController *
/// @param completionBlock 结束完成以后的block
+(void)showSYSActionSheetConfig:(nonnull SYSAlertControllerConfig *)config
                   alertVCBlock:(nullable jobsByIDBlock)alertVCBlock
                completionBlock:(nullable jobsByVoidBlock)completionBlock{
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:config.title
                                                                             message:config.message
                                                                      preferredStyle:UIAlertControllerStyleActionSheet];
    if (config.alertBtnActionArr.count == config.btnTitleArr.count) {
//        @jobs_weakify(config)
        for (int i = 0; i < config.alertBtnActionArr.count; i++) {
            UIAlertAction *okAction = [UIAlertAction actionWithTitle:config.btnTitleArr[i]
                                                               style:config.isSeparateStyle ? (i == config.alertBtnActionArr.count - 1 ? UIAlertActionStyleCancel : UIAlertActionStyleDefault) : UIAlertActionStyleDefault
                                                             handler:^(UIAlertAction * _Nonnull action) {
//                @strongify(config)
                if (!config.funcInWhere) config.funcInWhere = config.targetVC;
                // 核心方法:截取最后2个字符，如果是“：”则进行参数拼接
                NSString *methodName = config.alertBtnActionArr[i];
                if (isNull(methodName)) {
                    if (alertVCBlock) alertVCBlock(alertController);
                    return;
                }
                NSMutableArray <UIAlertAction *>*parameters = nil;
                if (config.parametersArr.count) {
                    parameters = config.parametersArr[i];
                    if ([methodName substringFromIndex:methodName.length - 1].isEqualToString(@":")) {
                        parameters.add(action);
                    }
                }
                [NSObject methodName:config.alertBtnActionArr[i]
                           targetObj:config.funcInWhere
                         paramarrays:parameters];
            }];
            [alertController addAction:okAction];
        }
    }else @"参数配置错误，请检查".jobsTr().toast();
    if (alertVCBlock) alertVCBlock(alertController);
    UIPopoverPresentationController *popover = alertController.popoverPresentationController;
    if (popover) {
        UIView *host = config.targetVC.view;
        UIView *sender = config.sender;
        // 触发控件可能已随列表刷新离开当前窗口。
        if (sender.window && sender.window == host.window && !CGRectIsEmpty(sender.bounds)) {
            popover.bySourceView(sender);
            popover.bySourceRect(sender.bounds);
            popover.byPermittedArrowDirections(UIPopoverArrowDirectionAny);
        } else {
            popover.bySourceView(host);
            popover.bySourceRect(CGRectMake(CGRectGetMidX(host.bounds), CGRectGetMidY(host.bounds), 1, 1));
            popover.byPermittedArrowDirections(0);
        }
    }
    [config.targetVC presentViewController:alertController
                                  animated:config.animated
                                completion:completionBlock];
}

+(jobsByVCBlock _Nonnull)showLoginAlertViewWithTargetVC{
    return ^(UIViewController * targetVC){
        UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"Login".jobsTr()
                                                                                 message:@"Enter Your Account Info Below".jobsTr()
                                                                          preferredStyle:UIAlertControllerStyleAlert];
        __weak UIViewController *weakTargetVC = targetVC;
        @jobs_weakify(self)
        [alertController addTextFieldWithConfigurationHandler:^(UITextField * _Nonnull textField) {
            @jobs_strongify(self)
            textField.byPlaceholder(@"username".jobsTr());
            textField.onJobsEvent(UIControlEventEditingChanged, ^(__kindof UIControl * _Nullable control) {
                UIViewController *strongTargetVC = weakTargetVC;
                if (!strongTargetVC) return;
                [self alertUserAccountInfoDidChange:(UITextField *)control
                                           targetVC:strongTargetVC];
            });
        }];
        [alertController addTextFieldWithConfigurationHandler:^(UITextField * _Nonnull textField) {
            @jobs_strongify(self)
            textField
                .byPlaceholder(@"password".jobsTr())
                .bySecureTextEntry(YES);
            textField.onJobsEvent(UIControlEventEditingChanged, ^(__kindof UIControl * _Nullable control) {
                UIViewController *strongTargetVC = weakTargetVC;
                if (!strongTargetVC) return;
                [self alertUserAccountInfoDidChange:(UITextField *)control
                                           targetVC:strongTargetVC];
            });
        }];
        UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"Cancel".jobsTr()
                                                               style:UIAlertActionStyleCancel
                                                             handler:^(UIAlertAction * _Nonnull action) {
                                                                 JobsLog(@"Cancel Action");
                                                             }];
        UIAlertAction *loginAction = [UIAlertAction actionWithTitle:@"Login".jobsTr()
                                                              style:UIAlertActionStyleDefault
                                                            handler:^(UIAlertAction * _Nonnull action) {
                                                                UITextField *userName = alertController.textFields.firstObject;
                                                                UITextField *password = alertController.textFields.lastObject;
                                                                // 输出用户名 密码到控制台
                                                                JobsLog(@"username is %@, password is %@",userName.text,password.text);
        }];
        loginAction.byEnabled(NO);
        [alertController addAction:cancelAction];
        [alertController addAction:loginAction];
        [targetVC presentViewController:alertController
                               animated:YES
                             completion:nil];
    };
}
//???
+(void)alertUserAccountInfoDidChange:(UITextField *)sender
                            targetVC:(UIViewController *)targetVC{
    UIAlertController *alertController = (UIAlertController *)targetVC.presentedViewController;
    if (alertController){
        NSString *userName = alertController.textFields.firstObject.text;
        NSString *password = alertController.textFields.lastObject.text;
        UIAlertAction *loginAction = alertController.actions.lastObject;
        if (userName.length > 3 &&
            password.length > 6)
            // 用户名大于3位，密码大于6位时，启用Login按钮。
            loginAction.byEnabled(YES);
        else
            // 用户名小于等于3位，密码小于等于6位，禁用Login按钮。
            loginAction.byEnabled(NO);
    }
}

@end

// JOBS_LOCAL_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_BEGIN UIPopoverPresentationController
@implementation UIPopoverPresentationController (JobsLocalPropertyDSLAutogen_0598540b1b)
-(JobsRetUIPopoverPresentationControllerByCGRectBlock _Nonnull)bySourceRect{
    @jobs_weakify(self)
    return ^__kindof UIPopoverPresentationController * _Nullable(CGRect data){
        @jobs_strongify(self)
        [self setSourceRect:data];
        return self;
    };
}

-(JobsRetUIPopoverPresentationControllerByUIPopoverArrowDirectionBlock _Nonnull)byPermittedArrowDirections{
    @jobs_weakify(self)
    return ^__kindof UIPopoverPresentationController * _Nullable(UIPopoverArrowDirection data){
        @jobs_strongify(self)
        [self setPermittedArrowDirections:data];
        return self;
    };
}

-(JobsRetUIPopoverPresentationControllerByUIViewBlock _Nonnull)bySourceView{
    @jobs_weakify(self)
    return ^__kindof UIPopoverPresentationController * _Nullable(UIView * _Nullable data){
        @jobs_strongify(self)
        [self setSourceView:data];
        return self;
    };
}
@end
// JOBS_LOCAL_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_END UIPopoverPresentationController
