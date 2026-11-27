//
//  JobsOCWidgetSharedStore.h
//  JobsOCWidgetShared
//
//  Created by Jobs on 2026年11月20日，星期五.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCWidgetSharedStore : NSObject

+ (NSString *)appGroupIdentifier;
+ (NSString *)widgetKind;
+ (NSInteger)defaultCounter;
+ (NSArray<NSString *> *)localizationKeys;

+ (NSInteger)counter;
+ (NSDate *)updatedAt;
/// 传 nil 时记录当前时间。
+ (void)saveCounter:(NSInteger)counter updatedAt:(nullable NSDate *)updatedAt;
/// 只更新时间。传 nil 时记录当前时间。
+ (void (^ _Nonnull)(NSDate * _Nullable updatedAt))saveUpdatedAt;

+ (NSString *)languageCode;
+ (NSDictionary<NSString *, NSString *> *)localizedStrings;
+ (void)saveLocalizationWithLanguageCode:(NSString *)languageCode
                                strings:(NSDictionary<NSString *, NSString *> *)strings
    NS_SWIFT_NAME(saveLocalization(languageCode:strings:));
/// 文案缺失时优先使用 fallback，否则使用 key。
+ (NSString *)localizedTextForKey:(NSString *)key fallback:(nullable NSString *)fallback
    NS_SWIFT_NAME(text(_:fallback:));

@end

NS_ASSUME_NONNULL_END
