//
//  JobsAvatarInitials.h
//  JobsAvatarInitials
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsAvatarInitials : NSObject

+ (NSString *)textForName:(NSString *)name NS_SWIFT_NAME(text(for:));
+ (NSUInteger)paletteIndexForName:(NSString *)name NS_SWIFT_NAME(paletteIndex(for:));
+ (UIColor *)backgroundColorForName:(NSString *)name NS_SWIFT_NAME(backgroundColor(for:));

@end

NS_ASSUME_NONNULL_END
