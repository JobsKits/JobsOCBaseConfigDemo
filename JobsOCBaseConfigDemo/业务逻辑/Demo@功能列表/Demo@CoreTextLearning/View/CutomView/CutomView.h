//
//  CutomView.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#import <CoreText/CoreText.h> // 提供底层文本排版与渲染能力，适合富文本、复杂排版和精细文本控制场景。
#import <UIKit/UIKit.h>

#if __has_include(<JobsOCDefs/JobsDefines.h>)
#import <JobsOCDefs/JobsDefines.h>
#else
#import "JobsDefines.h"
#endif

#if __has_include(<JobsLanMgr/JobsLanMgr.h>)
#import <JobsLanMgr/JobsLanMgr.h>
#else
#import "JobsLanMgr.h"
#endif

NS_ASSUME_NONNULL_BEGIN

@interface CutomView : UIView

-(void)showAttachment:(BOOL)includesAttachment
         narrowColumn:(BOOL)narrowColumn
            baselines:(BOOL)drawsBaselines;

@end

NS_ASSUME_NONNULL_END
