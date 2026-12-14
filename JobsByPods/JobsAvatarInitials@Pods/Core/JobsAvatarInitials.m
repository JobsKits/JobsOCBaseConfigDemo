//
//  JobsAvatarInitials.m
//  JobsAvatarInitials
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAvatarInitials.h"

static const uint32_t JobsAvatarPalette[] = {
    0xA33549, 0xA45225, 0x8B6416, 0x397348, 0x216F6D,
    0x236B9B, 0x4859A4, 0x6A4B94, 0x8D4779, 0x546580,
};

@implementation JobsAvatarInitials

+ (NSString *)textForName:(NSString *)name {
    NSString *trimmed = [name stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if (trimmed.length == 0) {
        return @"#";
    }

    NSRange firstCharacter = [trimmed rangeOfComposedCharacterSequenceAtIndex:0];
    NSString *initial = [trimmed substringWithRange:firstCharacter];
    NSString *uppercase = initial.uppercaseString;
    if ([uppercase rangeOfComposedCharacterSequenceAtIndex:0].length == uppercase.length) {
        return uppercase;
    }
    return initial;
}

+ (NSUInteger)paletteIndexForName:(NSString *)name {
    NSString *trimmed = [name stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    NSLocale *locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    NSString *normalized = [trimmed.precomposedStringWithCompatibilityMapping lowercaseStringWithLocale:locale];
    NSUInteger paletteSize = sizeof(JobsAvatarPalette) / sizeof(JobsAvatarPalette[0]);
    if (normalized.length == 0) {
        return paletteSize - 1;
    }

    NSData *data = [normalized dataUsingEncoding:NSUTF8StringEncoding];
    const uint8_t *bytes = data.bytes;
    uint32_t hash = 2166136261u;
    for (NSUInteger index = 0; index < data.length; index++) {
        hash = (hash ^ bytes[index]) * 16777619u;
    }
    return hash % paletteSize;
}

+ (UIColor *)backgroundColorForName:(NSString *)name {
    uint32_t rgb = JobsAvatarPalette[[self paletteIndexForName:name]];
    return [UIColor colorWithRed:((rgb >> 16) & 0xff) / 255.0
                           green:((rgb >> 8) & 0xff) / 255.0
                            blue:(rgb & 0xff) / 255.0
                           alpha:1];
}

@end
