//
//  JobsPostVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "JobsPostVC.h"
#if __has_include(<JobsOCMediaSourceSheet/JobsOCMediaSourceSheet.h>)
#import <JobsOCMediaSourceSheet/JobsOCMediaSourceSheet.h>
#else
#import "JobsOCMediaSourceSheetViewController.h"
#endif
#import "../../../../../Commons/App工具类/测试支持/JobsOCCoverageGestureProbe/JobsOCCoverageGestureProbe.h"

@interface JobsPostVC (){

    CGFloat JobsPostDelViewHeight;
}
/// UI
Prop_strong()HXPhotoView *postPhotoView; // 展示选择的图片
Prop_strong()HXPhotoManager *photoManager; // 选取图片的数据管理类
Prop_strong()JobsPostDelView *postDelView; // 长按拖动的删除区域
Prop_strong()UILabel *tipsLab;
/// Data
Prop_copy()NSArray <HXPhotoModel *>*historyPhotoDataArr; // 与之相对应的是self.photoManager.afterSelectedArray
Prop_copy()NSArray <HXPhotoModel *>*photosDataArr;
Prop_copy()NSArray <HXPhotoModel *>*videosDataArr;
Prop_copy()NSString *inputDataString;
Prop_copy()NSString *inputDataHistoryString;
Prop_copy()NSString *pictures;
Prop_copy()NSString *videos;
Prop_copy()NSString *coverVideo;
Prop_strong()NSMutableArray <UIImage *>*photosImageMutArr;
Prop_strong()NSData *videosData;
Prop_strong()NSURL *videosUrl;
Prop_assign()BOOL isUpload;
Prop_assign()BOOL needDeleteItem;
Prop_strong()UITextModel *postTextModel;

@end

// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_BEGIN JobsPostVC
@interface JobsPostVC (JobsPropertyDSLSetterAutogen_20e58142c1)
-(void)setFd_interactivePopDisabled:(BOOL)data;
-(void)setHistoryPhotoDataArr:(NSArray <HXPhotoModel *>* _Nullable)data;
-(void)setInputDataString:(NSString * _Nullable)data;
-(void)setNeedDeleteItem:(BOOL)data;
-(void)setPhotosDataArr:(NSArray <HXPhotoModel *>* _Nullable)data;
-(void)setPhotosImageMutArr:(NSMutableArray <UIImage *>* _Nullable)data;
-(void)setVideosData:(NSData * _Nullable)data;
-(void)setVideosDataArr:(NSArray <HXPhotoModel *>* _Nullable)data;
@end
// JOBS_PROPERTY_DSL_SETTER_DECLARATION_AUTOGEN_END JobsPostVC

@implementation JobsPostVC

- (void)dealloc{
    JobsRemoveNotification(self);
    JobsLog(@"%@",JobsLocalFunc);
}

-(void)loadView{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsPostVC.class, @selector(jobsLoadView)))(self, @selector(jobsLoadView));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsLoadView{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super loadView];
        if ([self.requestParams isKindOfClass:UIViewModel.class]) {
            self.byViewModel((UIViewModel *)self.requestParams);
            if(self.viewModel.pushOrPresent != ComingStyle_Unknown){
                self.byPushOrPresent(self.viewModel.pushOrPresent);
            }
        }
        self.viewModel
            .byBackBtnTitleModelBlock(^(__kindof UITextModel * _Nullable data) {
                data.byText(@"返回".jobsTr());
            })
            .byTextModelBlock(^(__kindof UITextModel * _Nullable data) {
                data
                    .byTextCor(JobsLabelColor)
                    .byText(data.attributedTitle.string)
                    .byFont(UIFontWeightRegularSize(16));
            })
            // 使用原则：底图有 + 底色有 = 优先使用底图数据
            // 以下2个属性的设置，涉及到的UI结论 请参阅父类（BaseViewController）的私有方法：-(void)setBackGround
            // self.viewModel.bgImage = @"内部招聘导航栏背景图".img;
            .byBgCor(RGBA_COLOR(255, 238, 221, 1))
            //        self.viewModel.bgImage = @"启动页SLOGAN".img;
            .byNavBgCor(RGBA_COLOR(255, 238, 221, 1))
            .byNavBgImage(@"导航栏左侧底图".img);
        {
            self->JobsPostDelViewHeight = JobsPostDelView.viewSizeByModel(nil).height;
            if (!JobsOCCoverageGestureProbeEnabled()) {
                self.byHistoryPhotoDataArr([self.photoManager getLocalModelsInFileWithAddData:YES]);
                if (isValue(((JobsUserModel *)JobsUserModel.jobsSharedManager()).postDraftURLStr)) {
                    self.inputDataHistoryString = [FileFolderHandleTool filePath:((JobsUserModel *)JobsUserModel.jobsSharedManager()).postDraftURLStr
                                                                        fileType:FileType_TXT];
                }JobsLog(@"%@",self.inputDataHistoryString);
            }

        }
    };
}

- (void)viewDidLoad {
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsPostVC.class, @selector(jobsViewDidLoad)))(self, @selector(jobsViewDidLoad));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLoad{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
            [super viewDidLoad];
            self.view.byBgColor(JobsSystemBackgroundColor);
            self.makeNavByAlpha(1);
            self.jobsTextView.byAlpha(1);
            self.tipsLab.byAlpha(1);
            self.postPhotoView.byAlpha(1);
            self.postDelView.byAlpha(1);
            self.byFd_interactivePopDisabled(YES);
    };
}

-(void)viewWillAppear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsPostVC.class, @selector(jobsViewWillAppear)))(self, @selector(jobsViewWillAppear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewWillAppear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewWillAppear:animated];
        self.jobsTextView.updateWordCount(self.inputDataHistoryString.length);
    };
}

-(void)viewWillLayoutSubviews{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsPostVC.class, @selector(jobsViewWillLayoutSubviews)))(self, @selector(jobsViewWillLayoutSubviews));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewWillLayoutSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
            [super viewWillLayoutSubviews];
        //    if (!self.historyPhotoDataArr.count) {
        //        HXPhotoSubViewCell *cell = (HXPhotoSubViewCell *)[self.postPhotoView.collectionView cellForItemAtIndexPath:[NSIndexPath indexPathForItem:0 inSection:0]];
        //        if (cell) {
        //            cell.imageView.image = KIMG(@"选择资源➕");
        //            [UIView cornerCutToCircleWithView:cell
        //                              andCornerRadius:6];
        //        }
        //    }
    };
}

-(void)viewDidLayoutSubviews{
    jobsByVoidBlock action = ((jobsByVoidBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsPostVC.class, @selector(jobsViewDidLayoutSubviews)))(self, @selector(jobsViewDidLayoutSubviews));
    if (action) action();
}

-(jobsByVoidBlock _Nonnull)jobsViewDidLayoutSubviews{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidLayoutSubviews];
    };
}

-(void)viewDidAppear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsPostVC.class, @selector(jobsViewDidAppear)))(self, @selector(jobsViewDidAppear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewDidAppear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidAppear:animated];
        if (JobsOCCoverageGestureProbeEnabled()) {
            self.jobsTextView.getTextView().accessibilityIdentifier = @"jobs.coverage.post.input";
            JobsOCCoverageInstallTouchSurface(self.view, @"jobs.coverage.touch.JobsPostVC");
        }
    };
}

-(void)viewWillDisappear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsPostVC.class, @selector(jobsViewWillDisappear)))(self, @selector(jobsViewWillDisappear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewWillDisappear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewWillDisappear:animated];
    };
}

-(void)viewDidDisappear:(BOOL)animated{
    jobsByBOOLBlock action = ((jobsByBOOLBlock (*)(__typeof__(self), SEL))JobsBlockInstanceMethodIMP(JobsPostVC.class, @selector(jobsViewDidDisappear)))(self, @selector(jobsViewDidDisappear));
    if (action) action(animated);
}

-(jobsByBOOLBlock _Nonnull)jobsViewDidDisappear{
    @jobs_weakify(self)
    return ^(BOOL animated){
        @jobs_strongify(self)
        if (!self) return;
        [super viewDidDisappear:animated];
    };
}

-(void)touchesBegan:(NSSet<UITouch *> *)touches
          withEvent:(UIEvent *)event{
    BOOL wasEditing = JobsOCCoverageGestureProbeEnabled() && self.jobsTextView.getTextView().isFirstResponder;
    [self.view endEditing:YES];
    if (JobsOCCoverageGestureProbeEnabled()) {
        self.view.accessibilityValue = wasEditing && !self.jobsTextView.getTextView().isFirstResponder
            ? @"touchesBegan:editingEnded" : @"touchesBegan:noEditingTransition";
    }
}
#pragma mark —— 一些私有方法
-(void)保留文字{
    if (JobsOCCoverageGestureProbeEnabled()) {
        self.back(nil);
        return;
    }
    @jobs_weakify(self)
    if (isValue(self.inputDataString)) {
        NSError *err;
        ((JobsUserModel *)JobsUserModel.jobsSharedManager()).postDraftURLStr = [NSObject saveData:self.inputDataString
                                                    withDocumentsChildDir:@"发帖草稿数据临时文件夹".jobsTr()
                                                             fileFullname:@"发帖草稿数据.txt"
                                                                    error:&err];
        if(err) JobsLog(@"%@",err.description);
    }else FileFolderHandleTool.cleanFilesWithPath(((JobsUserModel *)JobsUserModel.jobsSharedManager()).postDraftURLStr);
    JobsLog(@"%@",((JobsUserModel *)JobsUserModel.jobsSharedManager()).postDraftURLStr);
    [self.view hx_showLoadingHUDText:nil];
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        BOOL success = [self.photoManager saveLocalModelsToFile];/// 保存图片
        dispatch_async(dispatch_get_main_queue(), ^{
            @jobs_strongify(self)
            [self.view hx_handleLoading];
            if (success) {
                self.back(nil);
            }else [self.view hx_showImageHUDText:@"保存失败".jobsTr()];
        });
    });
}

-(void)不保留文字{
    if (JobsOCCoverageGestureProbeEnabled()) {
        self.back(nil);
        return;
    }
    FileFolderHandleTool.cleanFilesWithPath(((JobsUserModel *)JobsUserModel.jobsSharedManager()).postDraftURLStr);
    [self.photoManager deleteLocalModelsInFile];
    self.back(nil);
}

-(jobsByVoidBlock _Nonnull)saveDoc{
    @jobs_weakify(self)
    return ^{
        @jobs_strongify(self)
        if (!self) return;
        @jobs_weakify(self)
        [NSObject showSPAlertControllerConfig:jobsMakeSPAlertControllerConfig(^(__kindof SPAlertControllerConfig * _Nullable config) {
            @jobs_strongify(self)
            config.bySPAlertControllerInitType(NSObject_SPAlertControllerInitType_2)
            .byTitle(@"提示".jobsTr())
                  .byMessage(@"是否将当前内容保存为草稿？".jobsTr())
                  .byPreferredStyle(SPAlertControllerStyleAlert)
            .byAnimationType(SPAlertAnimationTypeDefault);
            config.alertActionTitleArr = jobsMakeMutArr(^(__kindof NSMutableArray <NSString *>* _Nullable data) {
                data
                    .add(@"不保存".jobsTr())
                    .add(@"保存".jobsTr());
            });
            config.alertActionStyleArr = jobsMakeMutArr(^(__kindof NSMutableArray <NSString *>* _Nullable data) {
                data
                    .add(@(SPAlertActionStyleDestructive))
                    .add(@(SPAlertActionStyleDefault));
            });
            config.alertBtnActionArr = jobsMakeMutArr(^(__kindof NSMutableArray <NSString *>* _Nullable data) {
                data
                    .add(@"不保留文字".jobsTr())
                    .add(@"保留文字".jobsTr());
            });
            config.byTargetVC(self)
                  .byFuncInWhere(self)
                  .byAnimated(YES);
        })
                               alertVCBlock:^(SPAlertController *data,
                                              NSMutableArray <SPAlertAction *>*data2) {
            data
                .byTitleColor(JobsLabelColor)
                .byMessageColor(JobsLabelColor)
                .byTitleFont(UIFontWeightSemiboldSize(16))
                .byMessageFont(UIFontWeightMediumSize(14));
            SPAlertAction *action1 = (SPAlertAction *)data2[0];
            SPAlertAction *action2 = (SPAlertAction *)data2[1];
            action1
                .byTitleColor(JobsSecondaryLabelColor)
                .byTitleFont(UIFontWeightSemiboldSize(16));
            action2
                .byTitleColor(JobsLabelColor)
                .byTitleFont(UIFontWeightSemiboldSize(16));
        } completionBlock:nil];
    };
}
/// 返回按钮点击方法 【覆写父类方法】 // 清空草稿   [self.photoManager deleteLocalModelsInFile];
-(jobsByBtnBlock _Nonnull)backBtnClickEvent{
    @jobs_weakify(self)
    return ^(UIButton *_Nullable sender) {
        @jobs_strongify(self)
        if (self.isUpload) return;
        if (!self.photoManager.afterSelectedArray.compareEqualArrElement(self.historyPhotoDataArr) ||//!d
            ![NSString isEqualStrA:self.inputDataHistoryString strB:self.inputDataString]) {
            self.saveDoc();
        }else self.back(sender);
    };
}
/// 因为manager上个界面也持有了，并不会释放。所以手动清空一下已选的数据
-(jobsByIDBlock _Nonnull)back{
    @jobs_weakify(self)
    return ^(id _Nullable sender){
        @jobs_strongify(self)
        [self.photoManager clearSelectedList];
        self.backViewControllerCore(self);
    };
}

#pragma mark —— HXPhotoViewDelegate
- (void)photoViewDidAddCellClick:(HXPhotoView *)photoView {
    [self.view endEditing:YES];
    HXPhotoManager *manager = photoView.manager;
    BOOL canCaptureEither = manager.configuration.selectTogether ||
        (manager.afterSelectedPhotoArray.count == 0 && manager.afterSelectedVideoArray.count == 0);
    __weak HXPhotoView *weakPhotoView = photoView;
    [JobsOCMediaSourceSheetViewController presentFrom:self
                                       libraryTitle:@"从手机相册选择".jobsTr()
                                        cameraTitle:@"拍摄".jobsTr()
                                     cameraSubtitle:canCaptureEither ? @"照片或视频".jobsTr() : nil
                                        cancelTitle:@"取消".jobsTr()
                                          selection:^(JobsOCMediaSource source) {
        if (source == JobsOCMediaSourceCamera) {
            [weakPhotoView goCameraViewController];
        } else if (source == JobsOCMediaSourceLibrary) {
            [weakPhotoView directGoPhotoViewController];
        }
    }];
}
/// 在这里获取到点选的资料
- (void)photoView:(HXPhotoView *)photoView
   changeComplete:(NSArray<HXPhotoModel *> *)allList//self.photoManager.afterSelectedArray
           photos:(NSArray<HXPhotoModel *> *)photos
           videos:(NSArray<HXPhotoModel *> *)videos
         original:(BOOL)isOriginal{
    self.byPhotosDataArr(photos);
    self.byVideosDataArr(videos);
    @jobs_weakify(self)
    if (self.videosDataArr.count) {
        [FileFolderHandleTool getVideoFromPHAsset:self.videosDataArr.lastObject.asset
                                         complete:^(FileFolderHandleModel *data) {
            @jobs_strongify(self)
            self.byVideosData(data.data);
        }];
    }else if(self.photosDataArr.count){
        if (self.photosImageMutArr.count) [self.photosImageMutArr removeAllObjects];
        [self.photosDataArr hx_requestImageWithOriginal:NO
                                             completion:^(NSArray<UIImage *> * _Nullable imageArray,
                                                          NSArray<HXPhotoModel *> * _Nullable errorArray) {
            @jobs_strongify(self)
            self.byPhotosImageMutArr(NSMutableArray.initBy(imageArray));
        }];
    }else{}
}

- (void)photoView:(HXPhotoView *)photoView
      updateFrame:(CGRect)frame {
}

- (void)photoView:(HXPhotoView *)photoView
currentDeleteModel:(HXPhotoModel *)model
     currentIndex:(NSInteger)index {
    /// 删除的时候需要将草稿删除
    if (self.photoManager.localModels) {
        NSMutableArray *localModels = self.photoManager.localModels.mutableCopy;
        if ([self.photoManager.localModels containsObject:model]) {
            [localModels removeObject:model];
        }self.photoManager.localModels = localModels.copy;
    }
}

- (BOOL)photoViewShouldDeleteCurrentMoveItem:(HXPhotoView *)photoView
                           gestureRecognizer:(UILongPressGestureRecognizer *)longPgr
                                   indexPath:(NSIndexPath *)indexPath {
    return self.needDeleteItem;
}

- (void)photoView:(HXPhotoView *)photoView
gestureRecognizerBegan:(UILongPressGestureRecognizer *)longPgr
        indexPath:(NSIndexPath *)indexPath{
    @jobs_weakify(self)
    UIView.jobsAnimate(0.25f,
        ^{
        @jobs_strongify(self)
        self.postDelView.byY(JobsMainScreen_HEIGHT() - self->JobsPostDelViewHeight);
    });
}

- (void)photoView:(HXPhotoView *)photoView
gestureRecognizerChange:(UILongPressGestureRecognizer *)longPgr
        indexPath:(NSIndexPath *)indexPath {
    CGPoint point = [longPgr locationInView:self.view];
    self.postDelView.jobsRichViewByModel(@(point.y >= self.postDelView.hx_y));
}

- (void)photoView:(HXPhotoView *)photoView
gestureRecognizerEnded:(UILongPressGestureRecognizer *)longPgr
        indexPath:(NSIndexPath *)indexPath {
    CGPoint point = [longPgr locationInView:self.view];
    self.byNeedDeleteItem(point.y >= self.postDelView.y);
    if (point.y >= self.postDelView.y) {
        [self.postPhotoView deleteModelWithIndex:indexPath.item];
    }
    @jobs_weakify(self)
    UIView.jobsAnimateWithCompletion(0.25f,
        ^{
        @jobs_strongify(self)
        self.postDelView.byY(JobsMainScreen_HEIGHT());
    },
        ^(BOOL finished) {
        @jobs_strongify(self)
        self.postDelView.jobsRichViewByModel(@(NO));
    });
}
#pragma mark —— lazyLoad
@synthesize jobsTextView = _jobsTextView;
-(__kindof JobsTextView *)jobsTextView{
    if (!_jobsTextView) {
        @jobs_weakify(self)
        _jobsTextView = makeJobsTextView(^(__kindof JobsTextView * _Nullable textView) {
            @jobs_strongify(self)
            textView
                .byBgColor(JobsSecondarySystemBackgroundColor)
                .JobsRichViewByModel2(self.postTextModel)
                .JobsBlock1(^(id  _Nullable data) {
                    @jobs_strongify(self)
                    NSString *x = (NSString *)data;
                    self.byInputDataString(x);
                })
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(JobsWidth(10));
                    make.left.equalTo(self.view).offset(JobsWidth(0));
                    make.right.equalTo(self.view).offset(JobsWidth(-0));
                    make.height.mas_equalTo(JobsWidth(101));
                });
        });
    };return _jobsTextView;
}

-(HXPhotoView *)postPhotoView{
    if (!_postPhotoView) {
        _postPhotoView = HXPhotoView.initBy(self.photoManager)
            .bySpacing(20.f)
            .byDelegate(self)
            .byDeleteCellShowAlert(NO)
            .byPreviewShowDeleteButton(YES);
        _postPhotoView.interceptAddCellClick = YES;
        _postPhotoView.collectionView.accessibilityIdentifier = @"jobs.post.media";
        _postPhotoView.addOn(self.view).byAdd(^(MASConstraintMaker *make) {
            make.left.equalTo(self.view).offset(JobsWidth(10));
            make.top.equalTo(self.tipsLab.mas_bottom).offset(JobsWidth(20));
            make.size.mas_equalTo(CGSizeMake(JobsMainScreen_WIDTH() - JobsWidth(10) * 2, JobsWidth(600)));
        });
    };return _postPhotoView;
}

-(HXPhotoManager *)photoManager {
    if (!_photoManager) {
        _photoManager = jobsMakeHXPhotoManagerBySelectedTypePhotoAndVideo(^(__kindof HXPhotoManager * _Nullable manager) {
            manager.byConfiguration(^(__kindof HXPhotoConfiguration * _Nullable config) {
                config
                    .byLocalFileName(JobsOCCoverageGestureProbeEnabled() ? @"JobsCoveragePostFixture" : jobsCurrentAppName())// 设置保存的文件名称
                    .byType(HXConfigurationTypeWXChat)
                    .byShowOriginalBytes(YES)
                    .byShowOriginalBytesLoading(YES)
                    .byVideoMaximumSelectDuration(-1)
                    .byLimitVideoSize(100 * 1024 * 1024)
                    .bySelectVideoLimitSize(YES)
                    .bySelectVideoBeyondTheLimitTimeAutoEdit(NO)
                    .bySpecialModeNeedHideVideoSelectBtn(NO)
                    .byVideoMaxNum(1)
                    .byMaxNum(9)
                    .byPhotoMaxNum(9)
                    .bySelectTogether(NO);
            });
            manager.viewWillAppear = ^(UIViewController *viewController) {
                [viewController.navigationController setNavigationBarHidden:NO animated:NO];
            };
        });
    };return _photoManager;
}

-(JobsPostDelView *)postDelView{
    if (!_postDelView) {
        _postDelView = JobsPostDelView.new;
        self.view.addSubview(_postDelView);
        _postDelView
            .byFrame(JobsPostDelView.viewFrameByModel(nil))
            .jobsRichViewByModel(nil);
    };return _postDelView;
}

-(UILabel *)tipsLab{
    if (!_tipsLab) {
        @jobs_weakify(self)
        _tipsLab = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            @jobs_strongify(self)
            label
                .byTextCor(JobsSecondaryLabelColor)
                .byFont([UIFontMetrics.defaultMetrics scaledFontForFont:UIFontWeightRegularSize(13)])
                .byAdjustsFontForContentSizeCategory(YES)
                .byNumberOfLines(0)
                .byText(@"1、内容不允许出现纯数字，英文字母；".jobsTr()
                        .add(JobsNewline)
                        .add(@"2、图片/视频(图片最多9张/仅上传一段视频，大小不超100M)。".jobsTr()))
                .addOn(self.view)
                .byAdd(^(MASConstraintMaker *make) {
                    make.left.equalTo(self.view).offset(JobsWidth(14));
                    make.right.equalTo(self.view).offset(-JobsWidth(14));
                    make.top.equalTo(self.jobsTextView.mas_bottom).offset(JobsWidth(11));
                })
            .makeLabelByShowingType(UILabelShowingType_03);
        });
    };return _tipsLab;
}

-(UITextModel *)postTextModel{
    if(!_postTextModel){
        @jobs_weakify(self)
        _postTextModel = jobsMakeTextModel(^(__kindof UITextModel * _Nullable data) {
            @jobs_strongify(self)
            data.byText(self.inputDataHistoryString)
                .byTextCor(JobsLabelColor)
                .byPlaceholder(@"撩骚内容，写在这里哦~".jobsTr())
                .byPlaceholderColor(RGB_SAMECOLOR(173))
                .byFont(UIFontWeightRegularSize(14))
                .byMaxWordCount(10);
        });
    };return _postTextModel;
}

-(NSString *)inputDataHistoryString{
    if(!_inputDataHistoryString){
        _inputDataHistoryString = @"";
    };return _inputDataHistoryString;
}

-(NSMutableArray<UIImage *> *)photosImageMutArr{
    if (!_photosImageMutArr) {
        _photosImageMutArr = jobsMakeMutArr(^(NSMutableArray <UIImage *>* _Nullable data) {
        });
    };return _photosImageMutArr;
}

// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_BEGIN JobsPostVC
-(JobsRetJobsPostVCByBOOLBlock _Nonnull)byFd_interactivePopDisabled{
    @jobs_weakify(self)
    return ^__kindof JobsPostVC * _Nullable(BOOL data){
        @jobs_strongify(self)
        [self setFd_interactivePopDisabled:data];
        return self;
    };
}

-(JobsRetJobsPostVCByBOOLBlock _Nonnull)byNeedDeleteItem{
    @jobs_weakify(self)
    return ^__kindof JobsPostVC * _Nullable(BOOL data){
        @jobs_strongify(self)
        [self setNeedDeleteItem:data];
        return self;
    };
}

-(JobsRetJobsPostVCByNSArrayHXPhotoModelBlock _Nonnull)byHistoryPhotoDataArr{
    @jobs_weakify(self)
    return ^__kindof JobsPostVC * _Nullable(NSArray <HXPhotoModel *>* _Nullable data){
        @jobs_strongify(self)
        [self setHistoryPhotoDataArr:data];
        return self;
    };
}

-(JobsRetJobsPostVCByNSArrayHXPhotoModelBlock _Nonnull)byPhotosDataArr{
    @jobs_weakify(self)
    return ^__kindof JobsPostVC * _Nullable(NSArray <HXPhotoModel *>* _Nullable data){
        @jobs_strongify(self)
        [self setPhotosDataArr:data];
        return self;
    };
}

-(JobsRetJobsPostVCByNSArrayHXPhotoModelBlock _Nonnull)byVideosDataArr{
    @jobs_weakify(self)
    return ^__kindof JobsPostVC * _Nullable(NSArray <HXPhotoModel *>* _Nullable data){
        @jobs_strongify(self)
        [self setVideosDataArr:data];
        return self;
    };
}

-(JobsRetJobsPostVCByNSDataBlock _Nonnull)byVideosData{
    @jobs_weakify(self)
    return ^__kindof JobsPostVC * _Nullable(NSData * _Nullable data){
        @jobs_strongify(self)
        [self setVideosData:data];
        return self;
    };
}

-(JobsRetJobsPostVCByNSMutableArrayUIImageBlock _Nonnull)byPhotosImageMutArr{
    @jobs_weakify(self)
    return ^__kindof JobsPostVC * _Nullable(NSMutableArray <UIImage *>* _Nullable data){
        @jobs_strongify(self)
        [self setPhotosImageMutArr:data];
        return self;
    };
}

-(JobsRetJobsPostVCByNSStringBlock _Nonnull)byInputDataString{
    @jobs_weakify(self)
    return ^__kindof JobsPostVC * _Nullable(NSString * _Nullable data){
        @jobs_strongify(self)
        [self setInputDataString:data];
        return self;
    };
}
// JOBS_PROPERTY_DSL_IMPLEMENTATION_AUTOGEN_END JobsPostVC
@end
