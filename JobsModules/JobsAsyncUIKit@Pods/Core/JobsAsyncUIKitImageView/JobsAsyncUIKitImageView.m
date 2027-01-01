//
//  JobsAsyncUIKitImageView.m
//  JobsAsyncUIKit
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import "JobsAsyncUIKitImageView.h"

static const NSUInteger JobsAsyncUIKitMaximumEncodedImageBytes = 32 * 1024 * 1024;
static const CGFloat JobsAsyncUIKitMaximumThumbnailPixels = 8 * 1024 * 1024;

@implementation JobsAsyncUIKitImageView {
    NSURLSessionDownloadTask *_remoteDownload;
    NSUUID *_remoteRequest;
    NSData *_remoteImageData;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self configureImageView];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self configureImageView];
    }
    return self;
}

- (void)configureImageView {
    _allowsUpscaling = YES;
    self.contentMode = UIViewContentModeScaleAspectFit;
}

- (void)dealloc {
    [_remoteDownload cancel];
}

- (void)setImageData:(NSData *)imageData {
    [self cancelRemoteDownload];
    _remoteImageData = nil;
    _imageURL = nil;
    _imageData = [imageData copy];
    [self setNeedsAsyncRender];
}

- (void)setImageURL:(NSURL *)imageURL {
    [self cancelRemoteDownload];
    _remoteImageData = nil;
    _imageData = nil;
    _imageURL = [imageURL copy];
    [self setNeedsAsyncRender];
}

- (void)setPlaceholderImage:(UIImage *)placeholderImage {
    _placeholderImage = placeholderImage;
    [self setNeedsAsyncRender];
}

- (void)setAllowsUpscaling:(BOOL)allowsUpscaling {
    _allowsUpscaling = allowsUpscaling;
    [self setNeedsAsyncRender];
}

- (void)setContentMode:(UIViewContentMode)contentMode {
    [super setContentMode:contentMode];
    [self setNeedsAsyncRender];
}

- (void)cancelRendering {
    [self cancelRemoteDownload];
    [super cancelRendering];
}

- (void)cancelRemoteDownload {
    _remoteRequest = nil;
    [_remoteDownload cancel];
    _remoteDownload = nil;
}

- (CGImageRef)placeholderContents {
    return self.placeholderImage.CGImage;
}

- (CALayerContentsGravity)renderContentsGravity {
    CGImageRef image = self.renderedImage;
    if (image && !self.allowsUpscaling) {
        CGFloat scale = self.traitCollection.displayScale;
        if (scale <= 0) {
            scale = self.window.screen.scale;
        }
        scale = MAX(scale, 1);
        CGFloat imageWidth = CGImageGetWidth(image) / scale;
        CGFloat imageHeight = CGImageGetHeight(image) / scale;
        BOOL widthSmaller = imageWidth < self.bounds.size.width;
        BOOL heightSmaller = imageHeight < self.bounds.size.height;
        BOOL mustUpscale = self.contentMode == UIViewContentModeScaleAspectFit
            ? (widthSmaller && heightSmaller) : (widthSmaller || heightSmaller);
        if (mustUpscale) {
            return kCAGravityCenter;
        }
    }

    if (self.contentMode == UIViewContentModeScaleAspectFill) {
        return kCAGravityResizeAspectFill;
    }
    if (self.contentMode == UIViewContentModeScaleAspectFit) {
        return kCAGravityResizeAspect;
    }
    if (self.contentMode == UIViewContentModeCenter) {
        return kCAGravityCenter;
    }
    return kCAGravityResize;
}

- (JobsAsyncUIKitRenderWork)newRenderWorkForSize:(CGSize)size scale:(CGFloat)scale {
    NSData *data = self.imageData ?: _remoteImageData;
    NSURL *fileURL = self.imageURL.isFileURL ? self.imageURL : nil;
    if (!data && !fileURL) {
        NSURL *url = self.imageURL;
        NSString *scheme = url.scheme.lowercaseString;
        if ([scheme isEqualToString:@"https"] || [scheme isEqualToString:@"http"]) {
            [self fetchRemoteImageIfNeeded:url];
            return nil;
        }
        if (!url) {
            return nil;
        }
    }

    UIViewContentMode contentMode = self.contentMode;
    return ^JobsAsyncUIKitRenderOutput *(JobsAsyncUIKitCancellationCheck isCancelled) {
        if (isCancelled()) {
            return nil;
        }
        NSData *encoded = data ?: [JobsAsyncUIKitImageView boundedImageDataAtURL:fileURL];
        if (encoded.length == 0 || encoded.length > JobsAsyncUIKitMaximumEncodedImageBytes) {
            return nil;
        }

        CGImageRef image = [JobsAsyncUIKitImageView newThumbnailWithData:encoded
                                                                   size:size
                                                                  scale:scale
                                                            contentMode:contentMode
                                                            isCancelled:isCancelled];
        JobsAsyncUIKitRenderOutput *output = image ? [[JobsAsyncUIKitRenderOutput alloc] initWithImage:image metadata:nil] : nil;
        if (image) {
            CGImageRelease(image);
        }
        return output;
    };
}

- (NSString *)renderCacheKeyForSize:(CGSize)size scale:(CGFloat)scale {
    NSData *source = self.imageData ?: _remoteImageData;
    if (!source) {
        return nil;
    }

    static NSMapTable<NSData *, NSUUID *> *identities;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        identities = [[NSMapTable alloc] initWithKeyOptions:NSPointerFunctionsWeakMemory | NSPointerFunctionsObjectPointerPersonality
                                              valueOptions:NSPointerFunctionsStrongMemory
                                                  capacity:0];
    });

    NSUUID *identifier = [identities objectForKey:source];
    if (!identifier) {
        identifier = [NSUUID UUID];
        [identities setObject:identifier forKey:source];
    }
    return [NSString stringWithFormat:@"image/%@/%a/%a/%a/%ld", identifier.UUIDString,
            (double)size.width, (double)size.height, (double)scale, (long)self.contentMode];
}

- (void)fetchRemoteImageIfNeeded:(NSURL *)url {
    if (_remoteDownload) {
        return;
    }

    NSUUID *request = [NSUUID UUID];
    _remoteRequest = request;
    __weak typeof(self) weakSelf = self;
    _remoteDownload = [NSURLSession.sharedSession downloadTaskWithURL:url
                                                  completionHandler:^(NSURL *location, NSURLResponse *response, NSError *error) {
        NSHTTPURLResponse *http = [response isKindOfClass:NSHTTPURLResponse.class] ? (NSHTTPURLResponse *)response : nil;
        BOOL validResponse = http && http.statusCode >= 200 && http.statusCode < 300;
        NSData *data = !error && validResponse ? [JobsAsyncUIKitImageView boundedImageDataAtURL:location] : nil;

        dispatch_async(dispatch_get_main_queue(), ^{
            JobsAsyncUIKitImageView *view = weakSelf;
            if (!view || view->_remoteRequest != request) {
                return;
            }
            view->_remoteRequest = nil;
            view->_remoteDownload = nil;
            view->_remoteImageData = data;
            if (data) {
                [view setNeedsAsyncRender];
            } else if (view.renderCompletion) {
                view.renderCompletion(NO);
            }
        });
    }];
    [_remoteDownload resume];
}

+ (NSData *)boundedImageDataAtURL:(NSURL *)url {
    if (!url.isFileURL) {
        return nil;
    }
    NSNumber *size = nil;
    if (![url getResourceValue:&size forKey:NSURLFileSizeKey error:nil]
        || size.unsignedLongLongValue == 0 || size.unsignedLongLongValue > JobsAsyncUIKitMaximumEncodedImageBytes) {
        return nil;
    }
    return [NSData dataWithContentsOfURL:url options:NSDataReadingMappedIfSafe error:nil];
}

+ (CGImageRef)newThumbnailWithData:(NSData *)data
                              size:(CGSize)size
                             scale:(CGFloat)scale
                       contentMode:(UIViewContentMode)contentMode
                       isCancelled:(JobsAsyncUIKitCancellationCheck)isCancelled CF_RETURNS_RETAINED {
    NSDictionary *sourceOptions = @{(__bridge NSString *)kCGImageSourceShouldCache: @NO};
    CGImageSourceRef source = CGImageSourceCreateWithData((__bridge CFDataRef)data, (__bridge CFDictionaryRef)sourceOptions);
    if (!source) {
        return NULL;
    }

    CFDictionaryRef dictionary = CGImageSourceCopyPropertiesAtIndex(source, 0, NULL);
    NSDictionary *properties = CFBridgingRelease(dictionary);
    CGFloat width = [properties[(__bridge NSString *)kCGImagePropertyPixelWidth] doubleValue];
    CGFloat height = [properties[(__bridge NSString *)kCGImagePropertyPixelHeight] doubleValue];
    NSUInteger orientation = [properties[(__bridge NSString *)kCGImagePropertyOrientation] unsignedIntegerValue];
    if (orientation >= 5 && orientation <= 8) {
        CGFloat oldWidth = width;
        width = height;
        height = oldWidth;
    }
    if (width <= 0 || height <= 0 || !isfinite(width * height) || isCancelled()) {
        CFRelease(source);
        return NULL;
    }

    CGFloat widthRatio = size.width * scale / width;
    CGFloat heightRatio = size.height * scale / height;
    CGFloat requestedRatio = contentMode == UIViewContentModeScaleAspectFit
        ? MIN(widthRatio, heightRatio) : MAX(widthRatio, heightRatio);
    if (contentMode == UIViewContentModeCenter) {
        requestedRatio = 1;
    }
    CGFloat budgetRatio = sqrt(JobsAsyncUIKitMaximumThumbnailPixels / (width * height));
    CGFloat ratio = MIN(1, MIN(requestedRatio, budgetRatio));
    CGFloat maximumDimension = MIN(8192, MAX(1, floor(MAX(width, height) * ratio)));

    NSDictionary *thumbnailOptions = @{
        (__bridge NSString *)kCGImageSourceCreateThumbnailFromImageAlways: @YES,
        (__bridge NSString *)kCGImageSourceCreateThumbnailWithTransform: @YES,
        (__bridge NSString *)kCGImageSourceShouldCacheImmediately: @YES,
        (__bridge NSString *)kCGImageSourceThumbnailMaxPixelSize: @((NSUInteger)maximumDimension)
    };
    CGImageRef image = CGImageSourceCreateThumbnailAtIndex(source, 0, (__bridge CFDictionaryRef)thumbnailOptions);
    CFRelease(source);
    if (image && isCancelled()) {
        CGImageRelease(image);
        return NULL;
    }
    return image;
}

@end
