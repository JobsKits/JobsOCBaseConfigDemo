//
//  JobsAsyncUIKitImageView.h
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitRenderView.h"
#import <ImageIO/ImageIO.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitImageView : JobsAsyncUIKitRenderView

/// Set data or a URL. The most recently assigned source takes precedence.
@property (nonatomic, copy, nullable) NSData *imageData;
@property (nonatomic, copy, nullable) NSURL *imageURL;
@property (nonatomic, strong, nullable) UIImage *placeholderImage;
@property (nonatomic) BOOL allowsUpscaling;

@end

NS_ASSUME_NONNULL_END
