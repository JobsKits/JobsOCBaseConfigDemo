//
//  Styles.m
//  MarkdownObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//  Based on Telegram-iOS 13.5 (4334a025cfdf), GPL v2. See COPYING.
//

#import "MarkdownObjC.h"

@implementation TGMarkdownAttributeSet

- (instancetype)initWithFont:(UIFont *)font textColor:(UIColor *)color {
    return [self initWithFont:font textColor:color additionalAttributes:@{}];
}

- (instancetype)initWithFont:(UIFont *)font
                   textColor:(UIColor *)color
        additionalAttributes:(NSDictionary<NSAttributedStringKey, id> *)attributes {
    self = [super init];
    if (self) {
        _font = font;
        _textColor = color;
        _additionalAttributes = attributes.copy;
    }
    return self;
}

// 与上游相同，额外属性不参与相等判断。
- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:TGMarkdownAttributeSet.class]) {
        return NO;
    }
    TGMarkdownAttributeSet *other = object;
    return [self.font isEqual:other.font] && [self.textColor isEqual:other.textColor];
}

- (NSUInteger)hash {
    return self.font.hash ^ self.textColor.hash;
}

@end

@implementation TGMarkdownAttributes

- (instancetype)initWithBody:(TGMarkdownAttributeSet *)body
                        bold:(TGMarkdownAttributeSet *)bold
                        link:(TGMarkdownAttributeSet *)link
               linkAttribute:(TGMarkdownLinkAttribute)linkAttribute {
    self = [super init];
    if (self) {
        _body = body;
        _bold = bold;
        _link = link;
        _linkAttribute = [linkAttribute copy];
    }
    return self;
}

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:TGMarkdownAttributes.class]) {
        return NO;
    }
    TGMarkdownAttributes *other = object;
    return [self.body isEqual:other.body] && [self.bold isEqual:other.bold] && [self.link isEqual:other.link];
}

- (NSUInteger)hash {
    return self.body.hash ^ (self.bold.hash << 1) ^ (self.link.hash << 2);
}

@end
