//
//  JobsWCDBDemoStore.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月26日，星期四.
//

#import <Foundation/Foundation.h>

#if defined(__cplusplus) && __has_include(<WCDBObjc/WCDBObjc.h>)
#import <WCDBObjc/WCDBObjc.h>
#define JOBS_WCDB_DEMO_AVAILABLE 1
#elif defined(__cplusplus) && __has_include("WCDBObjc.h")
#import "WCDBObjc.h"
#define JOBS_WCDB_DEMO_AVAILABLE 1
#else
#define JOBS_WCDB_DEMO_AVAILABLE 0
#endif

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT BOOL JobsWCDBDemoIsAvailable(void);
FOUNDATION_EXPORT NSString *JobsWCDBDemoPath(void);
FOUNDATION_EXPORT NSArray<NSObject *> * _Nullable JobsWCDBDemoInsert(NSString * _Nullable * _Nonnull error);
FOUNDATION_EXPORT NSArray<NSArray<NSObject *> *> * _Nullable JobsWCDBDemoQuery(NSString * _Nullable * _Nonnull error);
FOUNDATION_EXPORT BOOL JobsWCDBDemoClear(NSString * _Nullable * _Nonnull error);

NS_ASSUME_NONNULL_END
