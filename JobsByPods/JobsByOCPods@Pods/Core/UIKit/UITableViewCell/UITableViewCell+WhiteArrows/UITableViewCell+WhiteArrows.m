//
//  UITableViewCell+WhiteArrows.m
//  JobsByOCPods
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import "UITableViewCell+WhiteArrows.h"
#import <JobsOCDSL/UIButton+DSL.h>

@implementation UITableViewCell (WhiteArrows)

/// 必须 self.accessoryType = UITableViewCellAccessoryDisclosureIndicator; 打开后才可以启用
-(jobsByjobsByIDBlockBlock _Nonnull)customAccessoryView{
    @jobs_weakify(self)
    return ^(jobsByIDBlock _Nullable customAccessoryViewBlock){
        @jobs_strongify(self)
        if (!self) return;
        /// 不用系统自带的箭头
        if (self.accessoryType == UITableViewCellAccessoryDisclosureIndicator) {
            @jobs_weakify(self)
            BaseButton *btn = BaseButton.initByBackgroundImage(self.img)
                .onClickBy(^(__kindof UIButton *x){
                    @jobs_strongify(self)
                    if (self.objBlock) self.objBlock(x);
                    if (customAccessoryViewBlock) customAccessoryViewBlock(self);
            });
            /// 特比注意:如果这个地方是纯view（UIView、UIIMageView...）就可以不用加size，UIButton是因为受到了UIControl，需要接收一个size，否则显示不出来
            btn.bySizer(self.arrows_size);
            btn.resetWidthByOffset(JobsWidth(5));
            self.byAccessoryView(btn);
        }
    };
}
#pragma mark —— Prop_strong()UIImage *img;
JobsKey(_img)
@dynamic img;
-(UIImage *)img{
    UIImage *image = Jobs_getAssociatedObject(_img);
    if (!image) {
#if defined(SWIFTPM_MODULE_BUNDLE)
        image = [UIImage imageNamed:@"WhiteRightArrow"
                            inBundle:SWIFTPM_MODULE_BUNDLE
       compatibleWithTraitCollection:nil];
#endif
        image = image ?: @"WhiteRightArrow".img;
        Jobs_setAssociatedRETAIN_NONATOMIC(_img, image)
    };return image;
}

-(void)setImg:(UIImage *)img{
    Jobs_setAssociatedRETAIN_NONATOMIC(_img, img)
}
#pragma mark —— Prop_assign()CGSize arrows_size;
JobsKey(_arrows_size)
@dynamic arrows_size;
-(CGSize)arrows_size{
    CGSize Size = [Jobs_getAssociatedObject(_arrows_size) CGSizeValue];
    if (jobsZeroSizeValue(Size)) {
        Size = CGSizeMake(JobsWidth(10), JobsWidth(18.3));//缺省值
        Jobs_setAssociatedRETAIN_NONATOMIC(_arrows_size, [NSValue valueWithCGSize:Size])
    };return Size;
}

-(void)setArrows_size:(CGSize)arrows_size{
    Jobs_setAssociatedRETAIN_NONATOMIC(_arrows_size, [NSValue valueWithCGSize:arrows_size])
}

@end
