//
//  JobsOCMediaItem.m
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaItem.h"
#import <AVFoundation/AVFoundation.h>
#import <ImageIO/ImageIO.h>

@interface JobsOCMediaItem ()

@property (nonatomic) BOOL deletesFile;
@property (nonatomic, copy, nullable) NSURL *URL;
@property (nonatomic, copy, nullable) NSData *data;
@property (nonatomic, copy) NSString *identifier;
@property (nonatomic) JobsOCMediaKind kind;

@end

@implementation JobsOCMediaItem

- (instancetype)initWithKind:(JobsOCMediaKind)kind data:(NSData *)data URL:(NSURL *)URL {
    self = [super init];
    if (self) {
        _kind = kind;
        _data = [data copy];
        _URL = [URL copy];
        _identifier = NSUUID.UUID.UUIDString;
    }
    return self;
}

+ (instancetype)imageAtURL:(NSURL *)URL kind:(JobsOCMediaKind)kind {
    return [[self alloc] initWithKind:kind data:nil URL:URL];
}

+ (instancetype)imageWithData:(NSData *)data {
    CGImageSourceRef source = CGImageSourceCreateWithData((__bridge CFDataRef)data, NULL);
    BOOL animated = source && CGImageSourceGetCount(source) > 1;
    if (source) {
        CFRelease(source);
    }
    return [[self alloc] initWithKind:animated ? JobsOCMediaKindAnimatedImage : JobsOCMediaKindImage data:data URL:nil];
}

+ (instancetype)videoAtURL:(NSURL *)URL {
    return [[self alloc] initWithKind:JobsOCMediaKindVideo data:nil URL:URL];
}

+ (instancetype)videoWithOwnedFileURL:(NSURL *)URL {
    JobsOCMediaItem *item = [self videoAtURL:URL];
    item.deletesFile = YES;
    return item;
}

- (void)dealloc {
    if (_deletesFile && _URL.isFileURL) {
        [NSFileManager.defaultManager removeItemAtURL:_URL error:NULL];
    }
}

- (void)loadImageWithMaximumDimension:(NSUInteger)maximumDimension
                             animated:(BOOL)animated
                           completion:(void (^)(UIImage *, CGSize))completion {
    NSUInteger limit = MAX(maximumDimension, 1);
    if (self.kind == JobsOCMediaKindVideo) {
        [self loadVideoPosterWithMaximumDimension:limit completion:completion];
        return;
    }
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        CGSize sourceSize = CGSizeZero;
        UIImage *result = [self imageWithMaximumDimension:limit animated:animated sourceSize:&sourceSize];
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(result, sourceSize);
        });
    });
}

- (void)loadVideoPosterWithMaximumDimension:(NSUInteger)limit completion:(void (^)(UIImage *, CGSize))completion {
    NSURL *URL = self.URL;
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_DEFAULT, 0), ^{
        if (!URL) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(nil, CGSizeZero);
            });
            return;
        }
        AVURLAsset *asset = [AVURLAsset URLAssetWithURL:URL options:nil];
        __block AVAssetImageGenerator *generator = [AVAssetImageGenerator assetImageGeneratorWithAsset:asset];
        generator.appliesPreferredTrackTransform = YES;
        generator.maximumSize = CGSizeMake(limit, limit);
        [generator generateCGImageAsynchronouslyForTime:kCMTimeZero completionHandler:^(CGImageRef image, CMTime actualTime, NSError *error) {
            UIImage *poster = image ? [UIImage imageWithCGImage:image] : nil;
            generator = nil;
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(poster, CGSizeZero);
            });
        }];
    });
}

- (UIImage *)imageWithMaximumDimension:(NSUInteger)limit animated:(BOOL)animated sourceSize:(CGSize *)sourceSize {
    CGImageSourceRef source = self.data
        ? CGImageSourceCreateWithData((__bridge CFDataRef)self.data, NULL)
        : (self.URL.isFileURL ? CGImageSourceCreateWithURL((__bridge CFURLRef)self.URL, NULL) : NULL);
    if (!source) {
        return nil;
    }
    NSDictionary *properties = CFBridgingRelease(CGImageSourceCopyPropertiesAtIndex(source, 0, NULL));
    CGFloat width = [properties[(__bridge NSString *)kCGImagePropertyPixelWidth] doubleValue];
    CGFloat height = [properties[(__bridge NSString *)kCGImagePropertyPixelHeight] doubleValue];
    NSInteger orientation = [properties[(__bridge NSString *)kCGImagePropertyOrientation] integerValue];
    *sourceSize = orientation >= 5 && orientation <= 8 ? CGSizeMake(height, width) : CGSizeMake(width, height);

    size_t count = CGImageSourceGetCount(source);
    BOOL decodeAnimation = animated && self.kind == JobsOCMediaKindAnimatedImage && count > 1;
    NSUInteger pixelLimit = decodeAnimation ? MIN(limit, 512) : limit;
    NSDictionary *options = @{
        (__bridge NSString *)kCGImageSourceCreateThumbnailFromImageAlways: @YES,
        (__bridge NSString *)kCGImageSourceCreateThumbnailWithTransform: @YES,
        (__bridge NSString *)kCGImageSourceThumbnailMaxPixelSize: @(pixelLimit),
        (__bridge NSString *)kCGImageSourceShouldCacheImmediately: @YES,
    };
    size_t step = decodeAnimation ? MAX((count + 59) / 60, 1) : MAX(count, 1);
    NSMutableArray<UIImage *> *frames = [NSMutableArray array];
    NSMutableArray<NSNumber *> *durations = [NSMutableArray array];
    NSTimeInterval duration = 0;
    for (size_t index = 0; index < count; index += step) {
        CGImageRef thumbnail = CGImageSourceCreateThumbnailAtIndex(source, index, (__bridge CFDictionaryRef)options);
        if (!thumbnail) {
            continue;
        }
        [frames addObject:[UIImage imageWithCGImage:thumbnail]];
        CFRelease(thumbnail);
        NSTimeInterval frameDuration = 0;
        if (decodeAnimation) {
            for (size_t frameIndex = index; frameIndex < MIN(index + step, count); frameIndex++) {
                NSDictionary *frameProperties = CFBridgingRelease(CGImageSourceCopyPropertiesAtIndex(source, frameIndex, NULL));
                NSDictionary *timing = frameProperties[(__bridge NSString *)kCGImagePropertyGIFDictionary]
                    ?: frameProperties[(__bridge NSString *)kCGImagePropertyPNGDictionary]
                    ?: frameProperties[(__bridge NSString *)kCGImagePropertyWebPDictionary];
                NSNumber *seconds = timing[@"UnclampedDelayTime"] ?: timing[@"DelayTime"];
                frameDuration += seconds.doubleValue >= 0.02 ? seconds.doubleValue : 0.1;
            }
        }
        [durations addObject:@(frameDuration)];
        duration += frameDuration;
    }
    CFRelease(source);
    if (frames.count < 2) {
        return frames.firstObject;
    }
    NSMutableArray<UIImage *> *timeline = [NSMutableArray array];
    NSTimeInterval interval = MAX(duration / 240, 0.02);
    [frames enumerateObjectsUsingBlock:^(UIImage *frame, NSUInteger index, BOOL *stop) {
        NSUInteger repeats = MAX((NSUInteger)round(durations[index].doubleValue / interval), 1);
        for (NSUInteger i = 0; i < repeats; i++) {
            [timeline addObject:frame];
        }
    }];
    return [UIImage animatedImageWithImages:timeline duration:duration];
}

@end
