//
//  MarkdownObjC.h
//  MarkdownObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//  Based on Telegram-iOS 13.5 (4334a025cfdf), GPL v2. See COPYING.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 回调返回的键值会覆盖链接样式中的同名属性。返回 nil 则只应用链接样式。
typedef NSDictionary<NSAttributedStringKey, id> * _Nullable (^TGMarkdownLinkAttribute)(NSString *target);

@interface TGMarkdownAttributeSet : NSObject

@property (nonatomic, strong, readonly) UIFont *font;
@property (nonatomic, strong, readonly) UIColor *textColor;
@property (nonatomic, copy, readonly) NSDictionary<NSAttributedStringKey, id> *additionalAttributes;

- (instancetype)initWithFont:(UIFont *)font
                   textColor:(UIColor *)color;

- (instancetype)initWithFont:(UIFont *)font
                   textColor:(UIColor *)color
        additionalAttributes:(NSDictionary<NSAttributedStringKey, id> *)attributes NS_DESIGNATED_INITIALIZER;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end

@interface TGMarkdownAttributes : NSObject

@property (nonatomic, strong, readonly) TGMarkdownAttributeSet *body;
@property (nonatomic, strong, readonly) TGMarkdownAttributeSet *bold;
@property (nonatomic, strong, readonly) TGMarkdownAttributeSet *link;
@property (nonatomic, copy, readonly, nullable) TGMarkdownLinkAttribute linkAttribute;

- (instancetype)initWithBody:(TGMarkdownAttributeSet *)body
                        bold:(TGMarkdownAttributeSet *)bold
                        link:(TGMarkdownAttributeSet *)link
               linkAttribute:(nullable TGMarkdownLinkAttribute)linkAttribute NS_DESIGNATED_INITIALIZER;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end

FOUNDATION_EXPORT NSString *TGEscapedPlaintextForMarkdown(NSString *text);
FOUNDATION_EXPORT NSParagraphStyle *TGParagraphStyleWithAlignment(NSTextAlignment alignment);

/// 只解析 Telegram 本模块支持的粗体和链接，不访问链接或加载资源。
FOUNDATION_EXPORT NSAttributedString *TGParseMarkdownIntoAttributedString(NSString *text,
                                                                          TGMarkdownAttributes *attributes,
                                                                          NSTextAlignment alignment);
FOUNDATION_EXPORT NSString *TGFoldMultipleLineBreaks(NSString *text);

NS_ASSUME_NONNULL_END
