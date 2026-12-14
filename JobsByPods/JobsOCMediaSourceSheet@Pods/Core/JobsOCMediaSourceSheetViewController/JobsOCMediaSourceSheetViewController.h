//
//  JobsOCMediaSourceSheetViewController.h
//  JobsOCMediaSourceSheet
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, JobsOCMediaSource) {
    JobsOCMediaSourceCancel,
    JobsOCMediaSourceLibrary,
    JobsOCMediaSourceCamera,
};

@interface JobsOCMediaSourceSheetViewController : UIViewController

+ (BOOL)presentFrom:(UIViewController *)presenter
       libraryTitle:(NSString *)libraryTitle
        cameraTitle:(NSString *)cameraTitle
        cancelTitle:(NSString *)cancelTitle
          selection:(void (^)(JobsOCMediaSource source))selection;

+ (BOOL)presentFrom:(UIViewController *)presenter
       libraryTitle:(NSString *)libraryTitle
        cameraTitle:(NSString *)cameraTitle
     cameraSubtitle:(nullable NSString *)cameraSubtitle
        cancelTitle:(NSString *)cancelTitle
          selection:(void (^)(JobsOCMediaSource source))selection;

@end

NS_ASSUME_NONNULL_END
