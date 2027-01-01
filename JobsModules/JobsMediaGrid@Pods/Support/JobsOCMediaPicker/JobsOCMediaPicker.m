//
//  JobsOCMediaPicker.m
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsOCMediaPicker.h"
#import <AVFoundation/AVFoundation.h>
#import <PhotosUI/PhotosUI.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

#if __has_include(<JobsOCMediaSourceSheet/JobsOCMediaSourceSheet.h>)
#import <JobsOCMediaSourceSheet/JobsOCMediaSourceSheet.h>
#else
#import "JobsOCMediaSourceSheetViewController.h"
#endif

@interface JobsOCMediaPicker () <PHPickerViewControllerDelegate, UIImagePickerControllerDelegate,
    UINavigationControllerDelegate, UIAdaptivePresentationControllerDelegate>

@property (nonatomic, copy, nullable) void (^completion)(NSArray<JobsOCMediaItem *> *, NSError *);
@property (nonatomic, weak) UIViewController *presenter;
@property (nonatomic) NSUInteger capacity;

@end

@implementation JobsOCMediaPicker

- (void)presentFrom:(UIViewController *)presenter
           capacity:(NSUInteger)capacity
         completion:(void (^)(NSArray<JobsOCMediaItem *> *, NSError *))completion {
    if (self.completion || capacity == 0) {
        return;
    }
    self.presenter = presenter;
    self.capacity = capacity;
    self.completion = completion;
    __weak typeof(self) weakSelf = self;
    BOOL shown = [JobsOCMediaSourceSheetViewController presentFrom:presenter
                                                      libraryTitle:NSLocalizedString(@"从手机相册选择", nil)
                                                       cameraTitle:NSLocalizedString(@"拍摄", nil)
                                                    cameraSubtitle:NSLocalizedString(@"照片或视频", nil)
                                                       cancelTitle:NSLocalizedString(@"取消", nil)
                                                         selection:^(JobsOCMediaSource source) {
        if (source == JobsOCMediaSourceLibrary) {
            [weakSelf openLibrary];
        } else if (source == JobsOCMediaSourceCamera) {
            [weakSelf openCamera];
        } else {
            [weakSelf finish:@[] error:nil];
        }
    }];
    if (!shown) {
        [self finish:@[] error:nil];
    }
}

- (void)openLibrary {
    UIViewController *presenter = self.presenter;
    if (!presenter.viewIfLoaded.window || presenter.presentedViewController) {
        [self finish:@[] error:nil];
        return;
    }
    PHPickerConfiguration *configuration = [[PHPickerConfiguration alloc] init];
    configuration.selectionLimit = self.capacity;
    configuration.selection = PHPickerConfigurationSelectionOrdered;
    configuration.preferredAssetRepresentationMode = PHPickerConfigurationAssetRepresentationModeCurrent;
    configuration.filter = [PHPickerFilter anyFilterMatchingSubfilters:@[PHPickerFilter.imagesFilter, PHPickerFilter.videosFilter]];
    PHPickerViewController *picker = [[PHPickerViewController alloc] initWithConfiguration:configuration];
    picker.delegate = self;
    picker.presentationController.delegate = self;
    [presenter presentViewController:picker animated:YES completion:nil];
}

- (void)openCamera {
    if (![UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
        [self finish:@[] error:[self selectionError:NSLocalizedString(@"此设备没有可用的相机。", nil)]];
        return;
    }
    __weak typeof(self) weakSelf = self;
    [AVCaptureDevice requestAccessForMediaType:AVMediaTypeVideo completionHandler:^(BOOL granted) {
        dispatch_async(dispatch_get_main_queue(), ^{
            JobsOCMediaPicker *owner = weakSelf;
            UIViewController *presenter = owner.presenter;
            if (!granted) {
                [owner finish:@[] error:[owner selectionError:NSLocalizedString(@"请在系统设置中允许使用相机。", nil)]];
                return;
            }
            if (!presenter.viewIfLoaded.window || presenter.presentedViewController) {
                [owner finish:@[] error:nil];
                return;
            }
            UIImagePickerController *camera = [[UIImagePickerController alloc] init];
            camera.sourceType = UIImagePickerControllerSourceTypeCamera;
            camera.mediaTypes = [UIImagePickerController availableMediaTypesForSourceType:UIImagePickerControllerSourceTypeCamera];
            camera.delegate = owner;
            camera.presentationController.delegate = owner;
            camera.modalPresentationStyle = UIModalPresentationFullScreen;
            [presenter presentViewController:camera animated:YES completion:nil];
        });
    }];
}

- (void)presentationControllerDidDismiss:(UIPresentationController *)presentationController {
    [self finish:@[] error:nil];
}

- (void)picker:(PHPickerViewController *)picker didFinishPicking:(NSArray<PHPickerResult *> *)results {
    [picker dismissViewControllerAnimated:YES completion:^{
        [self importResults:results];
    }];
}

- (void)importResults:(NSArray<PHPickerResult *> *)results {
    if (results.count == 0) {
        [self finish:@[] error:nil];
        return;
    }

    dispatch_group_t pending = dispatch_group_create();
    NSMutableDictionary<NSNumber *, JobsOCMediaItem *> *ordered = [NSMutableDictionary dictionary];
    for (NSUInteger index = 0; index < MIN(results.count, self.capacity); index++) {
        NSItemProvider *provider = results[index].itemProvider;
        NSString *movie = [self identifierForType:UTTypeMovie inProvider:provider];
        NSString *image = [self identifierForType:UTTypeImage inProvider:provider];
        if (!movie && !image) {
            continue;
        }
        dispatch_group_enter(pending);
        if (movie) {
            [provider loadFileRepresentationForTypeIdentifier:movie completionHandler:^(NSURL *file, NSError *error) {
                JobsOCMediaItem *item = [self copyVideoFromURL:file];
                dispatch_async(dispatch_get_main_queue(), ^{
                    if (item) {
                        ordered[@(index)] = item;
                    }
                    dispatch_group_leave(pending);
                });
            }];
        } else {
            [provider loadDataRepresentationForTypeIdentifier:image completionHandler:^(NSData *data, NSError *error) {
                JobsOCMediaItem *item = data.length ? [JobsOCMediaItem imageWithData:data] : nil;
                dispatch_async(dispatch_get_main_queue(), ^{
                    if (item) {
                        ordered[@(index)] = item;
                    }
                    dispatch_group_leave(pending);
                });
            }];
        }
    }
    dispatch_group_notify(pending, dispatch_get_main_queue(), ^{
        NSArray<NSNumber *> *indices = [ordered.allKeys sortedArrayUsingSelector:@selector(compare:)];
        NSMutableArray<JobsOCMediaItem *> *items = [NSMutableArray arrayWithCapacity:indices.count];
        for (NSNumber *index in indices) {
            [items addObject:ordered[index]];
        }
        NSError *error = items.count < MIN(results.count, self.capacity)
            ? [self selectionError:NSLocalizedString(@"有部分资源无法读取。", nil)] : nil;
        [self finish:items error:error];
    });
}

- (NSString *)identifierForType:(UTType *)type inProvider:(NSItemProvider *)provider {
    for (NSString *identifier in provider.registeredTypeIdentifiers) {
        if ([[UTType typeWithIdentifier:identifier] conformsToType:type]) {
            return identifier;
        }
    }
    return nil;
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:^{
        [self finish:@[] error:nil];
    }];
}

- (void)imagePickerController:(UIImagePickerController *)picker
didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    NSURL *file = info[UIImagePickerControllerMediaURL];
    UIImage *image = info[UIImagePickerControllerOriginalImage];
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        NSData *data = image ? UIImageJPEGRepresentation(image, 0.9) : nil;
        JobsOCMediaItem *item = data.length ? [JobsOCMediaItem imageWithData:data] : [self copyVideoFromURL:file];
        dispatch_async(dispatch_get_main_queue(), ^{
            NSError *error = item ? nil : [self selectionError:NSLocalizedString(@"拍摄的资源无法读取。", nil)];
            [picker dismissViewControllerAnimated:YES completion:^{
                [self finish:item ? @[item] : @[] error:error];
            }];
        });
    });
}

- (JobsOCMediaItem *)copyVideoFromURL:(NSURL *)source {
    if (!source.isFileURL) {
        return nil;
    }
    NSString *name = [NSUUID.UUID.UUIDString stringByAppendingPathExtension:source.pathExtension.length ? source.pathExtension : @"mov"];
    NSURL *destination = [[NSURL fileURLWithPath:NSTemporaryDirectory() isDirectory:YES] URLByAppendingPathComponent:name];
    if (![NSFileManager.defaultManager copyItemAtURL:source toURL:destination error:NULL]) {
        return nil;
    }
    return [JobsOCMediaItem videoWithOwnedFileURL:destination];
}

- (NSError *)selectionError:(NSString *)message {
    return [NSError errorWithDomain:@"JobsMediaGrid" code:1 userInfo:@{NSLocalizedDescriptionKey: message}];
}

- (void)finish:(NSArray<JobsOCMediaItem *> *)items error:(NSError *)error {
    void (^completion)(NSArray<JobsOCMediaItem *> *, NSError *) = self.completion;
    self.completion = nil;
    self.presenter = nil;
    if (completion) {
        completion(items, error);
    }
}

@end
