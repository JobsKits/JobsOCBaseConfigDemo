//
//  JMDBDemoBridge.h
//  JobsMobileDB
//
//  Created by Jobs on 2026年12月15日，星期二.
//

#import <Foundation/Foundation.h>
#import <string.h>

NS_ASSUME_NONNULL_BEGIN

/// 在工作队列同步执行一次演示操作。目录与账号由宿主选择。
FOUNDATION_EXPORT NSDictionary *JMDBDemoExecute(NSDictionary *request);

NS_ASSUME_NONNULL_END
