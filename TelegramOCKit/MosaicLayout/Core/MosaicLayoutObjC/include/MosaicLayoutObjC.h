//
//  MosaicLayoutObjC.h
//  MosaicLayoutObjC
//
//  Created by Jobs on 2027年1月1日，星期五.
//
//  Objective-C port of Telegram-iOS MosaicLayout, 4334a025cfdf.
//  Original algorithm by Telegram-iOS contributors. GPL v2, see COPYING.
//

#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_OPTIONS(int32_t, TGMosaicItemPosition) {
    TGMosaicItemPositionTop = 1,
    TGMosaicItemPositionBottom = 2,
    TGMosaicItemPositionLeft = 4,
    TGMosaicItemPositionRight = 8,
    TGMosaicItemPositionInside = 16,
    TGMosaicItemPositionUnknown = 65536
};

@interface TGMosaicLayoutItem : NSObject

@property (nonatomic, readonly) CGRect frame;
@property (nonatomic, readonly) TGMosaicItemPosition position;
@property (nonatomic, readonly) BOOL isWide;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end

@interface TGMosaicLayout : NSObject

@property (nonatomic, copy, readonly) NSArray<TGMosaicLayoutItem *> *items;
@property (nonatomic, readonly) CGSize dimensions;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end

/// 避免 UIKit 与 AppKit 对 CGSize 的装箱接口差异。
FOUNDATION_EXPORT NSValue *TGBoxMosaicSize(CGSize size);

/// 对应 chatMessageBubbleMosaicLayout。默认间距为 1，fillWidth 为 NO。
/// 输入为 TGBoxMosaicSize 生成的值。iOS 首次计算三图竖排且填满宽度时在主线程调用。
FOUNDATION_EXPORT TGMosaicLayout *TGChatMessageBubbleMosaicLayout(
    CGSize maxSize,
    NSArray<NSValue *> *itemSizes,
    CGFloat spacing,
    BOOL fillWidth
);

/// 显式传入大于零的屏幕倍率供后台线程使用，不查询 UIKit。
FOUNDATION_EXPORT TGMosaicLayout *TGChatMessageBubbleMosaicLayoutAtScale(
    CGSize maxSize,
    NSArray<NSValue *> *itemSizes,
    CGFloat spacing,
    BOOL fillWidth,
    CGFloat screenScale
);

NS_ASSUME_NONNULL_END
