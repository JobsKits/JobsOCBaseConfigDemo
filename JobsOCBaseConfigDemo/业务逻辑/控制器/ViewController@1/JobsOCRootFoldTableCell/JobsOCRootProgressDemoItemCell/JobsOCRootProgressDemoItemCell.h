//
//  JobsOCRootProgressDemoItemCell.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 进度 Demo 入口保留系统标题样式，并为充电动效预留位置。
@interface JobsOCRootProgressDemoItemCell : UITableViewCell

-(void)updateChargingPhase:(NSInteger)phase;

@end

NS_ASSUME_NONNULL_END
