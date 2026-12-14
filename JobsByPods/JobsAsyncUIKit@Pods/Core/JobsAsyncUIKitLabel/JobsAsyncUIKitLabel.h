//
//  JobsAsyncUIKitLabel.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderView.h"
#import "JobsAsyncUIKitTextLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitLabel : JobsAsyncUIKitRenderView

@property (nonatomic, copy, nullable) NSString *text;
@property (nonatomic, copy, nullable) NSAttributedString *attributedText;
@property (nonatomic, strong) UIFont *font;
@property (nonatomic, strong) UIColor *textColor;
@property (nonatomic) NSInteger numberOfLines;
/// Word wrapping, character wrapping and tail truncation are supported.
@property (nonatomic) NSLineBreakMode lineBreakMode;
@property (nonatomic) NSTextAlignment textAlignment;
@property (nonatomic) BOOL adjustsFontForContentSizeCategory;
@property (nonatomic, copy) UIFontTextStyle textStyle;
@property (nonatomic) CGFloat preferredMaxLayoutWidth;
@property (nonatomic) UIEdgeInsets textInsets;
@property (nonatomic, copy, nullable) void (^linkHandler)(id link);
@property (nonatomic, readonly, nullable) JobsAsyncUIKitTextLayout *renderedTextLayout;

/// Capture UIKit state on main and measure on a worker. Completion arrives on main.
- (JobsAsyncUIKitTask *)measureForWidth:(CGFloat)width
                           completion:(void (^)(CGSize size))completion;

@end

NS_ASSUME_NONNULL_END
