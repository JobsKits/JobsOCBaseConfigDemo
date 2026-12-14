//
//  JobsVideoTBVCell.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "JobsVideoTBVCell.h"
#import "../../../../../Commons/App工具类/测试支持/JobsOCCoverageGestureProbe/JobsOCCoverageGestureProbe.h"

@interface JobsVideoTBVCell ()

/// UI
Prop_strong()UIImageView *coverImageView;
Prop_strong()JobsRightBtnsView *rbView;
Prop_strong()UIButton *rotation;
/// Data
Prop_strong()VideoModel_Core *core_data;
-(JobsRetJobsVideoTBVCellByVideoModelCoreBlock _Nonnull)byData;

@end

@implementation JobsVideoTBVCell

-(JobsRetJobsVideoTBVCellByVideoModelCoreBlock _Nonnull)byData{
    @jobs_weakify(self)
    return ^__kindof JobsVideoTBVCell *_Nullable(VideoModel_Core *_Nullable model){
        @jobs_strongify(self)
        if (!self) return nil;
        [self setCore_data:model];
        return self;
    };
}

@synthesize index = _index;
@synthesize label = _label;
#pragma mark —— UITableViewCellProtocol
+(JobsRetTableViewCellByTableViewBlock _Nonnull)cellStyleValue1ByTableView{
    return ^__kindof UITableViewCell *_Nullable(UITableView * _Nonnull tableView) {
        JobsVideoTBVCell *cell = (JobsVideoTBVCell *)tableView.tableViewCellClass(JobsVideoTBVCell.class,@"");
        if (!cell) {
            cell = JobsVideoTBVCell.initTableViewCellWithStyle(UITableViewCellStyleSubtitle);
            cell
                .bySelectionStyle(UITableViewCellSelectionStyleNone)
                .byAccessoryType(UITableViewCellAccessoryNone)
                .byContentView(^(__kindof UIView * _Nullable view) {
                    view.byBgColor(JobsBlackColor);
                })
                .byBgColor(JobsBlackColor);
        };return cell;
    };
}

-(JobsRetVideoTBVCellByDelegateBlock _Nonnull)byDelegate{
    @jobs_weakify(self)
    return ^JobsVideoTBVCell *_Nonnull(id<UIViewModelOthersProtocol> delegate){
        @jobs_strongify(self)
        [self setDelegate:delegate];
        return self;
    };
}
#pragma mark —— BaseCellProtocol
+(JobsRetCGFloatByIDBlock _Nonnull)cellHeightByModel{
    return ^CGFloat(id _Nullable data){
        if ([data isKindOfClass:UITableView.class]) {
            UITableView *tbv = (UITableView *)data;
            return tbv.mj_h;
        };return JobsMainScreen_HEIGHT();
    };
}
/// 具体由子类进行复写【数据定UI】【如果所传参数为基本数据类型，那么包装成对象NSNumber进行转化承接】
-(JobsRetTableViewCellByIDBlock _Nonnull)jobsRichElementsTableViewCellBy{
    @jobs_weakify(self)
    return ^__kindof UITableViewCell *_Nullable(VideoModel_Core *_Nullable model) {
        @jobs_strongify(self)
        if ([model isKindOfClass:VideoModel_Core.class]) {
            self.byData((VideoModel_Core *)model);
            self.label.byText([NSString stringWithFormat:@"%ld",(long)self.index]);
            self.rotation.byAlpha(1);
            NSString *coverURL = self.core_data.videoImg;
            self.coverImageView
                    .imageURL(coverURL.length ? coverURL.jobsURL() : nil)
                    .placeholderImage(@"视频封面".img)
                    .options(self.jobsMakeSDWebImageOptions())
                    .completed(^(UIImage * _Nullable image,
                                 NSError * _Nullable error,
                                 SDImageCacheType cacheType,
                                 NSURL * _Nullable imageURL) {
                        if (error) {
                            JobsLog(@"aa图片加载失败: %@-%@", error,imageURL);
                        } else {
                            JobsLog(@"图片加载成功");
                        }
                    }).load();
            self.rbView.byAlpha(1);
            if (JobsOCCoverageGestureProbeEnabled()) {
                NSArray<UIButton *> *buttons = self.rbView.getButtonArr();
                NSArray<NSString *> *names = @[@"loveBtn", @"commentBtn", @"shareBtn"];
                if (buttons.count == names.count) {
                    for (NSUInteger index = 0; index < buttons.count; index++) {
                        NSString *prefix = index == 1 ? @"jobs.coverage.open.JobsCommentCoreVC"
                            : [@"jobs.coverage.longPress.JobsRightBtnsView." stringByAppendingString:names[index]];
                        JobsOCCoveragePrepareLongPressButton(buttons[index],
                            [NSString stringWithFormat:@"%@.%ld", prefix, (long)self.index]);
                    }
                }
                JobsOCCoveragePrepareLongPressButton(self.rotation,
                    [NSString stringWithFormat:@"jobs.coverage.longPress.JobsVideoTBVCell.rotation.%ld", (long)self.index]);
            }
            self.textLabel.byText(self.core_data.videoTitle);
            self.textLabel.byTextCor(JobsRedColor);
//            self.rotation.hidden;// 宽大于高 = 横屏视频，才支持旋转
        };return self;
    };
}
#pragma mark —— lazyLoad
-(__kindof UILabel *)label{
    if(!_label){
        _label = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
            label
                .addOn(self.contentView)
                .byAdd(^(MASConstraintMaker *make) {
                make.left.top.equalTo(self.contentView);
            });
        });
    };return _label;
}

-(UIImageView *)coverImageView{
    if (!_coverImageView) {
        @jobs_weakify(self)
        _coverImageView = jobsMakeImageView(^(__kindof UIImageView * _Nullable imageView) {
            @jobs_strongify(self)
            imageView
                .byUserInteractionEnabled(YES)
                .byTag(kPlayerViewTag)/// 不写这个光有声音没有图像
                .byContentMode(UIViewContentModeScaleAspectFit)
                .byBgColor(JobsBlackColor)
                .addOn(self.contentView)
                .byAdd(^(MASConstraintMaker *make) {
                    make.edges.equalTo(self.contentView);
                });
        });
    };return _coverImageView;
}

-(JobsRightBtnsView *)rbView{
    if (!_rbView) {
        @jobs_weakify(self)
        _rbView = jobsMakeRightBtnsView(^(__kindof JobsRightBtnsView * _Nullable view) {
            @jobs_strongify(self)
            view.jobsRichViewByModel(nil);
            view.actionObjBlock(^(id data) {
            });
            view.addOn(self.contentView).byAdd(^(MASConstraintMaker *make) {
                make.right.equalTo(self.contentView);
                make.bottom.equalTo(self.contentView).offset(JobsWidth(-150));
                make.size.mas_equalTo(JobsRightBtnsView.viewSizeByModel(nil));
            });
        });
    };return _rbView;
}

-(UIButton *)rotation{
    if (!_rotation){
        @jobs_weakify(self)
        _rotation = UIButton.initByNormalImage(@"zfplayer_rotaiton".img)
            .onClickBy(^(UIButton *x){
                @jobs_strongify(self)
                JobsLog(@"");
                if ([self.delegate respondsToSelector:@selector(jobsZf_douyinRotation)]) self.delegate.jobsZf_douyinRotation();
            }).onLongPressGestureBy(^(id data){
                JobsOCCoverageLongPressDelivered(data);
                JobsLog(@"");
            })
            .addOn(self.contentView)
            .byAdd(^(MASConstraintMaker *make) {
                make.size.mas_equalTo(CGSizeMake(JobsWidth(50), JobsWidth(50)));
                make.centerY.equalTo(self.contentView);
                make.left.equalTo(self.contentView);
            });
    }
    JobsOCCoveragePrepareLongPressButton(_rotation, @"jobs.coverage.longPress.JobsVideoTBVCell.rotation");
    return _rotation;
}

@end
