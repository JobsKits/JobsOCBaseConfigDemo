//
//  JobsOCAvatarHistoryDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月26日，星期四.
//

#import "JobsOCAvatarHistoryDemoVC.h"
#import <AVFoundation/AVFoundation.h>
#import <PhotosUI/PhotosUI.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

#if __has_include(<JobsOCAvatarHistory/JobsOCAvatarHistory.h>)
#import <JobsOCAvatarHistory/JobsOCAvatarHistory.h>
#else
#import "JobsOCAvatarHistoryView.h"
#endif

@interface JobsOCAvatarHistoryDemoVC () <UITableViewDataSource, UITableViewDelegate,
    PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate,
    UIAdaptivePresentationControllerDelegate>

@property (nonatomic, strong) UITableView *list;
@property (nonatomic, strong) JobsOCAvatarHistoryView *avatarHeader;
@property (nonatomic, strong) NSMutableArray<JobsOCAvatarHistoryItem *> *avatarItems;
@property (nonatomic, strong) JobsOCAvatarHistoryItem *currentAvatar;
@property (nonatomic, copy) NSArray<NSString *> *rows;
@property (nonatomic, strong) NSMutableSet<NSURL *> *preparedVideos;
@property (nonatomic, strong) NSMutableSet<NSURL *> *importedVideos;
@property (nonatomic, weak) UIGestureRecognizer *contentPopGesture;
@property (nonatomic) BOOL contentPopWasEnabled;

@end

@implementation JobsOCAvatarHistoryDemoVC

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"下拉头像为轮播图".jobsTr();
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installAvatarDemo];
    };
}

- (void)installAvatarDemo {
    // A swipe inside the carousel changes its page. Edge navigation remains available.
    self.gk_fullScreenPopDisabled = YES;
    self.parityScrollView.byRemove();
    self.rows = @[@"个人资料", @"通知", @"隐私", @"消息设置", @"主题", @"语言",
                  @"存储空间", @"登录设备", @"辅助功能", @"关于"];
    self.avatarItems = NSMutableArray.array;
    self.preparedVideos = NSMutableSet.set;
    self.importedVideos = NSMutableSet.set;
    self.currentAvatar = [self makeSampleAtIndex:3];
    for (NSUInteger index = 0; index < 3; index++) {
        [self.avatarItems addObject:[self makeSampleAtIndex:index]];
    }

    self.list = jobsMakeTableViewByPlain(^(__kindof UITableView *table) {
        table.dataSource = self;
        table.delegate = self;
        table.rowHeight = 56;
        table.alwaysBounceVertical = YES;
        table.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        table.backgroundColor = JobsSystemGroupedBackgroundColor;
        table.separatorColor = JobsSeparatorColor;
        table.accessibilityIdentifier = @"jobs.avatarHistory.list";
        [table registerClass:UITableViewCell.class forCellReuseIdentifier:@"AvatarDemoRow"];
    });
    [self.view addSubview:self.list];
    [self.list mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.greaterThanOrEqualTo(self.view.mas_safeAreaLayoutGuideTop);
        make.top.equalTo(self.gk_navigationBar.mas_bottom).priorityHigh();
        make.left.right.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];

    UIImage *placeholder = [UIImage systemImageNamed:@"person.crop.circle"];
    self.avatarHeader = [JobsOCAvatarHistoryView.alloc initWithPlaceholder:placeholder];
    self.avatarHeader.accessibilityLabel = @"更换头像".jobsTr();
    self.avatarHeader.expansionSoundURL = [NSBundle.mainBundle URLForResource:@"JobsAvatarExpand" withExtension:@"wav"];
    [self.avatarHeader attachToTableView:self.list];
    [self updateAvatarCarousel];

    __weak typeof(self) weakSelf = self;
    self.avatarHeader.videoLoadingTitle = @"下载中".jobsTr();
    self.avatarHeader.prepareVideo = ^dispatch_block_t(NSURL *source, void (^progress)(double),
                                                       void (^completion)(NSURL *)) {
        return [weakSelf prepareSampleVideo:source progress:progress completion:completion];
    };
    self.avatarHeader.onAvatarTap = ^{
        [weakSelf showAvatarSelection];
    };
    self.avatarHeader.onLongPressItem = ^(JobsOCAvatarHistoryItem *item) {
        [weakSelf confirmRemoval:item];
    };
    self.avatarHeader.onUserCollapse = ^(JobsOCAvatarHistoryItem *item) {
        [weakSelf makeCurrent:item];
    };
}

- (dispatch_block_t)prepareSampleVideo:(NSURL *)source
                              progress:(void (^)(double))progress
                            completion:(void (^)(NSURL *))completion {
    if ([self.preparedVideos containsObject:source]) {
        completion(source);
        return nil;
    }
    NSNumber *size = nil;
    if (![source getResourceValue:&size forKey:NSURLFileSizeKey error:NULL] || size.unsignedLongLongValue == 0) {
        completion(nil);
        return nil;
    }
    // The bundled clip stands in for a first transfer and a later cache hit.
    unsigned long long length = size.unsignedLongLongValue;
    unsigned long long blockSize = MAX(1, length / 7);
    __block unsigned long long received = 0;
    dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
    dispatch_source_set_timer(timer, dispatch_time(DISPATCH_TIME_NOW, 110 * NSEC_PER_MSEC),
                              110 * NSEC_PER_MSEC, 5 * NSEC_PER_MSEC);
    __weak typeof(self) weakSelf = self;
    dispatch_source_set_event_handler(timer, ^{
        received = MIN(length, received + blockSize);
        progress((double)received / length);
        if (received == length) {
            dispatch_source_cancel(timer);
            [weakSelf.preparedVideos addObject:source];
            completion(source);
        }
    });
    dispatch_resume(timer);
    return ^{
        dispatch_source_cancel(timer);
    };
}

- (void)makeCurrent:(JobsOCAvatarHistoryItem *)item {
    if (self.currentAvatar == item) {
        return;
    }
    [self.avatarItems removeObjectIdenticalTo:item];
    if (self.currentAvatar) {
        [self.avatarItems insertObject:self.currentAvatar atIndex:0];
    }
    self.currentAvatar = item;
    [self updateAvatarCarousel];
}

- (void)updateAvatarCarousel {
    NSArray<JobsOCAvatarHistoryItem *> *carouselItems = self.avatarItems;
    if (self.currentAvatar.videoURL) {
        carouselItems = [@[self.currentAvatar] arrayByAddingObjectsFromArray:self.avatarItems];
    }
    [self.avatarHeader applyCurrentItem:self.currentAvatar historyItems:carouselItems];
}

- (JobsOCAvatarHistoryItem *)makeSampleAtIndex:(NSUInteger)index {
    NSArray<NSString *> *symbols = @[@"mountain.2.fill", @"moon.stars.fill", @"leaf.fill", @"sun.max.fill"];
    NSArray<UIColor *> *colors = @[
        [UIColor colorWithRed:0.12 green:0.37 blue:0.32 alpha:1],
        [UIColor colorWithRed:0.20 green:0.26 blue:0.46 alpha:1],
        [UIColor colorWithRed:0.34 green:0.26 blue:0.46 alpha:1],
        [UIColor colorWithRed:0.51 green:0.27 blue:0.16 alpha:1],
    ];
    NSUInteger variant = index % symbols.count;
    UIGraphicsImageRendererFormat *format = UIGraphicsImageRendererFormat.defaultFormat;
    format.scale = 1;
    format.opaque = YES;
    UIGraphicsImageRenderer *renderer = [UIGraphicsImageRenderer.alloc initWithSize:CGSizeMake(720, 560)
                                                                               format:format];
    UIImage *image = [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
        [colors[variant] setFill];
        UIRectFill(CGRectMake(0, 0, 720, 560));
        UIImage *symbol = [[UIImage systemImageNamed:symbols[variant]]
            imageWithTintColor:UIColor.whiteColor renderingMode:UIImageRenderingModeAlwaysOriginal];
        CGFloat width = 210;
        CGFloat height = width * symbol.size.height / MAX(1, symbol.size.width);
        [symbol drawInRect:CGRectMake((720 - width) / 2, (560 - height) / 2, width, height)];
    }];
    NSURL *video = variant == 1 ? [NSBundle.mainBundle URLForResource:@"JobsAvatarHistorySample" withExtension:@"mp4"] : nil;
    if (video) {
        NSURL *previewURL = [NSBundle.mainBundle URLForResource:@"JobsAvatarVideoPreview" withExtension:@"gif"];
        NSData *previewData = previewURL ? [NSData dataWithContentsOfURL:previewURL] : nil;
        if (previewData) {
            image = UIImage.animatedGIFWithData(previewData) ?: image;
        }
    } else if (variant == 2) {
        UIImage *flipped = [renderer imageWithActions:^(__unused UIGraphicsImageRendererContext *context) {
            [image drawAtPoint:CGPointZero];
            [[UIColor colorWithRed:0.45 green:0.80 blue:0.70 alpha:0.30] setFill];
            UIRectFillUsingBlendMode(CGRectMake(0, 0, 720, 560), kCGBlendModeSourceAtop);
        }];
        image = [UIImage animatedImageWithImages:@[image, flipped] duration:1.2] ?: image;
    }
    return [JobsOCAvatarHistoryItem.alloc initWithIdentifier:NSUUID.UUID.UUIDString image:image videoURL:video];
}

- (void)showAvatarSelection {
    __weak typeof(self) weakSelf = self;
    [self.avatarHeader showMediaSourceSheetFrom:self
                                   libraryTitle:@"从手机相册选择".jobsTr()
                                    cameraTitle:@"拍摄".jobsTr()
                                    cancelTitle:@"取消".jobsTr()
                                      selection:^(JobsOCMediaSource source) {
        if (source == JobsOCMediaSourceLibrary) {
            [weakSelf showPhotoLibrary];
        } else if (source == JobsOCMediaSourceCamera) {
            [weakSelf showCamera];
        }
    }];
}

- (void)showPhotoLibrary {
    PHPickerConfiguration *configuration = [[PHPickerConfiguration alloc] init];
    configuration.selectionLimit = 1;
    configuration.preferredAssetRepresentationMode = PHPickerConfigurationAssetRepresentationModeCurrent;
    configuration.filter = [PHPickerFilter anyFilterMatchingSubfilters:@[PHPickerFilter.imagesFilter, PHPickerFilter.videosFilter]];
    PHPickerViewController *picker = [[PHPickerViewController alloc] initWithConfiguration:configuration];
    picker.delegate = self;
    picker.presentationController.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)presentationControllerDidDismiss:(UIPresentationController *)presentationController {
    self.avatarHeader.interactionSuspended = NO;
}

- (void)showCamera {
    if (![UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
        self.avatarHeader.interactionSuspended = NO;
        @"设备无法使用摄像头".jobsTr().toast();
        return;
    }
    __weak typeof(self) weakSelf = self;
    [AVCaptureDevice requestAccessForMediaType:AVMediaTypeVideo completionHandler:^(BOOL granted) {
        dispatch_async(dispatch_get_main_queue(), ^{
            JobsOCAvatarHistoryDemoVC *owner = weakSelf;
            if (!owner) {
                return;
            }
            if (!granted || !owner.viewIfLoaded.window || owner.presentedViewController) {
                owner.avatarHeader.interactionSuspended = NO;
                if (!granted) {
                    @"请在设置中允许访问相机".jobsTr().toast();
                }
                return;
            }
            UIImagePickerController *picker = [[UIImagePickerController alloc] init];
            picker.sourceType = UIImagePickerControllerSourceTypeCamera;
            picker.delegate = owner;
            [owner presentViewController:picker animated:YES completion:nil];
        });
    }];
}

- (void)picker:(PHPickerViewController *)picker didFinishPicking:(NSArray<PHPickerResult *> *)results {
    NSItemProvider *provider = results.firstObject.itemProvider;
    [picker dismissViewControllerAnimated:YES completion:^{
        if (provider) {
            [self loadAvatarFromProvider:provider];
        } else {
            self.avatarHeader.interactionSuspended = NO;
        }
    }];
}

- (void)loadAvatarFromProvider:(NSItemProvider *)provider {
    __weak typeof(self) weakSelf = self;
    NSString *movieType = nil;
    for (NSString *typeIdentifier in provider.registeredTypeIdentifiers) {
        if ([[UTType typeWithIdentifier:typeIdentifier] conformsToType:UTTypeMovie]) {
            movieType = typeIdentifier;
            break;
        }
    }
    if (movieType) {
        [provider loadFileRepresentationForTypeIdentifier:movieType
                                         completionHandler:^(NSURL *url, NSError *error) {
            NSURL *local = nil;
            UIImage *poster = nil;
            if (url.isFileURL) {
                NSString *suffix = url.pathExtension.length ? url.pathExtension : @"mov";
                NSString *fileName = [NSUUID.UUID.UUIDString stringByAppendingPathExtension:suffix];
                NSURL *destination = [[NSURL fileURLWithPath:NSTemporaryDirectory() isDirectory:YES]
                    URLByAppendingPathComponent:fileName];
                if ([NSFileManager.defaultManager copyItemAtURL:url toURL:destination error:NULL]) {
                    local = destination;
                    AVURLAsset *asset = [AVURLAsset URLAssetWithURL:local options:nil];
                    AVAssetImageGenerator *generator = [AVAssetImageGenerator assetImageGeneratorWithAsset:asset];
                    generator.appliesPreferredTrackTransform = YES;
                    generator.maximumSize = CGSizeMake(720, 720);
                    CGImageRef image = [generator copyCGImageAtTime:kCMTimeZero actualTime:NULL error:NULL];
                    if (image) {
                        poster = [UIImage imageWithCGImage:image];
                        CGImageRelease(image);
                    }
                }
            }
            dispatch_async(dispatch_get_main_queue(), ^{
                JobsOCAvatarHistoryDemoVC *owner = weakSelf;
                if (!owner || !owner.viewIfLoaded.window) {
                    if (local) {
                        [NSFileManager.defaultManager removeItemAtURL:local error:NULL];
                    }
                    return;
                }
                [owner useImportedAvatar:poster videoURL:local];
            });
        }];
    } else if ([provider canLoadObjectOfClass:UIImage.class]) {
        [provider loadObjectOfClass:UIImage.class completionHandler:^(id<NSItemProviderReading> image, NSError *error) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf useImportedAvatar:(UIImage *)image videoURL:nil];
            });
        }];
    } else {
        [self useImportedAvatar:nil videoURL:nil];
    }
}

- (void)imagePickerController:(UIImagePickerController *)picker
didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey, id> *)info {
    UIImage *image = info[UIImagePickerControllerOriginalImage];
    [picker dismissViewControllerAnimated:YES completion:^{
        [self useImportedAvatar:image videoURL:nil];
    }];
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:^{
        self.avatarHeader.interactionSuspended = NO;
    }];
}

- (void)useImportedAvatar:(UIImage *)image videoURL:(NSURL *)videoURL {
    self.avatarHeader.interactionSuspended = NO;
    if (!self.viewIfLoaded.window) {
        return;
    }
    if (!image && !videoURL) {
        @"读取媒体失败".jobsTr().toast();
        return;
    }
    if (videoURL) {
        [self.importedVideos addObject:videoURL];
        [self.preparedVideos addObject:videoURL];
    }
    UIImage *poster = image ?: [UIImage systemImageNamed:@"film"];
    JobsOCAvatarHistoryItem *item = [[JobsOCAvatarHistoryItem alloc] initWithIdentifier:NSUUID.UUID.UUIDString
                                                                               image:poster videoURL:videoURL];
    [self.avatarHeader collapse];
    [self makeCurrent:item];
}

- (void)dealloc {
    for (NSURL *url in _importedVideos) {
        [NSFileManager.defaultManager removeItemAtURL:url error:NULL];
    }
}

- (void)confirmRemoval:(JobsOCAvatarHistoryItem *)item {
    if (self.presentedViewController) {
        return;
    }
    self.avatarHeader.interactionSuspended = YES;
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"删除头像".jobsTr()
                                                                   message:nil preferredStyle:UIAlertControllerStyleAlert];
    __weak typeof(self) weakSelf = self;
    [alert addAction:[UIAlertAction actionWithTitle:@"取消".jobsTr() style:UIAlertActionStyleCancel
                                           handler:^(__unused UIAlertAction *action) {
        weakSelf.avatarHeader.interactionSuspended = NO;
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:@"删除".jobsTr() style:UIAlertActionStyleDestructive
                                           handler:^(__unused UIAlertAction *action) {
        typeof(self) strongSelf = weakSelf;
        if (!strongSelf) {
            return;
        }
        if (strongSelf.currentAvatar == item) {
            strongSelf.currentAvatar = strongSelf.avatarItems.firstObject;
            if (strongSelf.currentAvatar) {
                [strongSelf.avatarItems removeObjectAtIndex:0];
            }
        } else {
            [strongSelf.avatarItems removeObjectIdenticalTo:item];
        }
        [strongSelf updateAvatarCarousel];
        strongSelf.avatarHeader.interactionSuspended = NO;
    }]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if (@available(iOS 26.0, *)) {
        self.contentPopGesture = self.navigationController.interactiveContentPopGestureRecognizer;
        self.contentPopWasEnabled = self.contentPopGesture.enabled;
        self.contentPopGesture.enabled = NO;
    }
    self.avatarHeader.playbackActive = YES;
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    self.contentPopGesture.enabled = self.contentPopWasEnabled;
    self.contentPopGesture = nil;
    self.avatarHeader.playbackActive = NO;
    if (self.isMovingFromParentViewController || self.navigationController.isBeingDismissed) {
        [self.avatarHeader collapse];
    }
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.rows.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"AvatarDemoRow"
                                                            forIndexPath:indexPath];
    cell.textLabel.text = self.rows[indexPath.row].jobsTr();
    cell.textLabel.textColor = JobsLabelColor;
    cell.backgroundColor = JobsSystemGroupedBackgroundColor;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    return cell;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    [self.avatarHeader tableViewDidScroll];
}

- (void)scrollViewWillEndDragging:(UIScrollView *)scrollView
                    withVelocity:(CGPoint)velocity
             targetContentOffset:(inout CGPoint *)targetContentOffset {
    [self.avatarHeader tableViewWillEndDraggingWithTargetOffset:targetContentOffset];
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    [self.avatarHeader tableViewDidScroll];
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    [self.avatarHeader tableViewDidScroll];
}

@end
