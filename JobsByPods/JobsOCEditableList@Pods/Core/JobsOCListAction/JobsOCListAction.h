//
//  JobsOCListAction.h
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import <UIKit/UIKit.h>
#import "JobsOCListItem.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCListAction : NSObject

@property (nonatomic, copy, readonly) NSString *title;
@property (nonatomic, strong, readonly, nullable) UIImage *image;
@property (nonatomic, strong, readonly) UIColor *color;
@property (nonatomic, readonly) BOOL showsTitle;
@property (nonatomic, copy, readonly) void (^perform)(JobsOCListItem *item);

- (instancetype)initWithTitle:(NSString *)title
                        image:(nullable UIImage *)image
                        color:(UIColor *)color
                      perform:(void (^)(JobsOCListItem *item))perform;

- (JobsOCListAction *(^)(BOOL visible))byShowsTitle;

@end

NS_ASSUME_NONNULL_END
