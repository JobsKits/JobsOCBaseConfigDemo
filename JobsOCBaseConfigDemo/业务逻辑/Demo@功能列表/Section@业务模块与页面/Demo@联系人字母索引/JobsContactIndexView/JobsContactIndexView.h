//
//  JobsContactIndexView.h
//  JobsContactIndex
//
//  Created by Jobs on 2026年11月28日，星期六.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsContactIndexView : UIControl

@property (nonatomic, readonly) CGFloat preferredHeight;

+ (NSArray<NSString *> *)standardKeys;
+ (NSString *)sectionKeyForName:(NSString *)name NS_SWIFT_NAME(sectionKey(for:));
+ (NSString *)avatarTextForName:(NSString *)name NS_SWIFT_NAME(avatarText(for:));

+ (NSUInteger)avatarPaletteIndexForName:(NSString *)name NS_SWIFT_NAME(avatarPaletteIndex(for:));
+ (UIColor *)avatarBackgroundColorForName:(NSString *)name NS_SWIFT_NAME(avatarBackgroundColor(for:));

- (instancetype)initWithKeys:(NSArray<NSString *> *)keys
            selectionHandler:(void (^)(NSInteger index))selectionHandler NS_DESIGNATED_INITIALIZER;
- (instancetype)initWithFrame:(CGRect)frame NS_UNAVAILABLE;
- (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE;

- (void)applyAvailableColor:(UIColor *)availableColor
              inactiveColor:(UIColor *)inactiveColor
                  fillColor:(UIColor *)fillColor
                 labelColor:(UIColor *)labelColor;
- (void)setTickHandler:(void (^ _Nullable)(void))tickHandler;
- (void)setIndicatorAccessibilityIdentifier:(NSString *)identifier;
- (void)updateAvailable:(NSIndexSet *)available;
- (void)showSelection:(NSInteger)index;

@end

NS_ASSUME_NONNULL_END
