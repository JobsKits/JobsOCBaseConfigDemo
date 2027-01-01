//
//  JobsAsyncUIKitTextLayout.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import <CoreText/CoreText.h>
#import <Foundation/Foundation.h>

#import "JobsAsyncUIKitRenderer.h"

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSAttributedStringKey const JobsAsyncUIKitTextLinkAttributeName;

@interface JobsAsyncUIKitTextLayout : NSObject

@property (nonatomic, readonly) CGSize size;
@property (nonatomic, readonly) NSUInteger lineCount;
@property (nonatomic, copy, readonly) NSArray<id> *linkValues;

/// Position expressed in logical points from the top-left of the layout.
- (nullable id)linkAtPoint:(CGPoint)point;

/// Core Text attributes and immutable values only. Use the label to normalize UIKit attributes.
/// A maximum line count of zero means unlimited.
+ (nullable JobsAsyncUIKitRenderOutput *)renderText:(NSAttributedString *)text
                                              size:(CGSize)size
                                             scale:(CGFloat)scale
                                         lineLimit:(NSUInteger)lineLimit
                                      truncatesTail:(BOOL)truncatesTail
                                           alignment:(CTTextAlignment)alignment
                                              insets:(CGRect)insets
                                         isCancelled:(JobsAsyncUIKitCancellationCheck)isCancelled;
+ (nullable JobsAsyncUIKitTextLayout *)measureText:(NSAttributedString *)text
                                            width:(CGFloat)width
                                        lineLimit:(NSUInteger)lineLimit
                                     truncatesTail:(BOOL)truncatesTail
                                          alignment:(CTTextAlignment)alignment
                                             insets:(CGRect)insets
                                        isCancelled:(JobsAsyncUIKitCancellationCheck)isCancelled;

@end

NS_ASSUME_NONNULL_END
