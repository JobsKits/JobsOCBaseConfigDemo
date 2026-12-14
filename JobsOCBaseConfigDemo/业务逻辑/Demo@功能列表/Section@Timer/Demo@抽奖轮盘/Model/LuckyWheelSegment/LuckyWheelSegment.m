//
//  LuckyWheelSegment.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "LuckyWheelSegment.h"

@implementation LuckyWheelSegment

- (instancetype)init {
    return [self initWithText:nil
                     textFont:UIFontSystemFontOfSize(14)
                    textColor:[UIColor blackColor]
               attributedText:nil
              backgroundColor:[UIColor clearColor]
             placeholderImage:nil
               imageURLString:nil];
}

- (instancetype)initWithText:(NSString *)text
                    textFont:(UIFont *)textFont
                   textColor:(UIColor *)textColor
              attributedText:(NSAttributedString *)attributedText
             backgroundColor:(UIColor *)backgroundColor
            placeholderImage:(UIImage *)placeholderImage
              imageURLString:(NSString *)imageURLString {
    if (self = [super init]) {
        _text = [text copy];
        _textFont        = textFont ?: UIFontSystemFontOfSize(14);
        _textColor       = textColor ?: JobsBlackColor;
        _attributedText  = attributedText;
        _backgroundColor = backgroundColor ?: JobsClearColor;
        _placeholderImage = placeholderImage;
        _imageURLString   = imageURLString;
    };return self;
}
@end
