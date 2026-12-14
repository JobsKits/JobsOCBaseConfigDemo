//
//  JobsOCMediaItem.h
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, JobsOCMediaKind) {
    JobsOCMediaKindImage,
    JobsOCMediaKindAnimatedImage,
    JobsOCMediaKindVideo,
};

@interface JobsOCMediaItem : NSObject

@property (nonatomic, readonly) JobsOCMediaKind kind;
@property (nonatomic, copy, readonly, nullable) NSData *data;
@property (nonatomic, copy, readonly, nullable) NSURL *URL;
@property (nonatomic, copy, readonly) NSString *identifier;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;
+ (instancetype)imageAtURL:(NSURL *)URL kind:(JobsOCMediaKind)kind;
+ (instancetype)imageWithData:(NSData *)data;
+ (instancetype)videoAtURL:(NSURL *)URL;
/// The item's last release removes a file imported specifically for this item.
+ (instancetype)videoWithOwnedFileURL:(NSURL *)URL;
/// Completion runs on the main queue. Callback dimensions describe the original image.
- (void)loadImageWithMaximumDimension:(NSUInteger)maximumDimension
                             animated:(BOOL)animated
                           completion:(void (^)(UIImage * _Nullable image, CGSize sourceSize))completion;

@end

NS_ASSUME_NONNULL_END
