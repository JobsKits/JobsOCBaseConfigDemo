//
//  JobsOCWidgetSharedStore.m
//  JobsOCWidgetShared
//
//  Created by Jobs on 2026年11月20日，星期五.
//

#import "JobsOCWidgetSharedStore.h"

static NSString *const JobsWidgetCounterKey = @"jobs.widget.counter";
static NSString *const JobsWidgetUpdatedAtKey = @"jobs.widget.updatedAt";
static NSString *const JobsWidgetLanguageCodeKey = @"jobs.widget.languageCode";
static NSString *const JobsWidgetLocalizedStringsKey = @"jobs.widget.localizedStrings";

@implementation JobsOCWidgetSharedStore

+ (NSString *)appGroupIdentifier {
    return @"group.com.JobsOCBaseConfigDemo";
}

+ (NSString *)widgetKind {
    return @"JobsOCHomeScreenWidget";
}

+ (NSInteger)defaultCounter {
    return 8;
}

+ (NSArray<NSString *> *)localizationKeys {
    return @[
        @"演武堂 · 小组件",
        @"今日进度 %d / 12",
        @"宿主 Demo 更新后，桌面时间线会同步刷新。",
        @"长按桌面可编辑或移除小组件",
        @"最近同步 %@",
        @"在手机桌面查看当前时间和 Demo 进度。"
    ];
}

+ (NSUserDefaults *)defaults {
    NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:self.appGroupIdentifier];
    return defaults ?: NSUserDefaults.standardUserDefaults;
}

+ (NSInteger)counter {
    NSInteger value = [self.defaults integerForKey:JobsWidgetCounterKey];
    return value > 0 ? value : self.defaultCounter;
}

+ (NSDate *)updatedAt {
    id value = [self.defaults objectForKey:JobsWidgetUpdatedAtKey];
    return [value isKindOfClass:NSDate.class] ? value : NSDate.date;
}

+ (void)saveCounter:(NSInteger)counter updatedAt:(NSDate *)updatedAt {
    NSUserDefaults *defaults = self.defaults;
    [defaults setInteger:counter forKey:JobsWidgetCounterKey];
    [defaults setObject:updatedAt ?: NSDate.date forKey:JobsWidgetUpdatedAtKey];
}

+ (void (^ _Nonnull)(NSDate * _Nullable))saveUpdatedAt {
    return ^(NSDate *updatedAt) {
        [self.defaults setObject:updatedAt ?: NSDate.date forKey:JobsWidgetUpdatedAtKey];
    };
}

+ (NSString *)languageCode {
    return [self.defaults stringForKey:JobsWidgetLanguageCodeKey]
        ?: NSLocale.preferredLanguages.firstObject
        ?: @"en";
}

+ (NSDictionary<NSString *, NSString *> *)localizedStrings {
    NSDictionary<NSString *, id> *strings = [self.defaults dictionaryForKey:JobsWidgetLocalizedStringsKey];
    for (id value in strings.objectEnumerator) {
        if (![value isKindOfClass:NSString.class]) {
            return @{};
        }
    }
    return strings ?: @{};
}

+ (void)saveLocalizationWithLanguageCode:(NSString *)languageCode
                                strings:(NSDictionary<NSString *, NSString *> *)strings {
    // 保留现有 OC App Group 的键，已发布的宿主和扩展仍可互读。
    NSUserDefaults *defaults = self.defaults;
    [defaults setObject:languageCode forKey:JobsWidgetLanguageCodeKey];
    [defaults setObject:strings forKey:JobsWidgetLocalizedStringsKey];
}

+ (NSString *)localizedTextForKey:(NSString *)key fallback:(NSString *)fallback {
    return self.localizedStrings[key] ?: fallback ?: key;
}

@end
