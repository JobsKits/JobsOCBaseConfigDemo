//
//  JobsObjectBoxDemoStore.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

#import <Foundation/Foundation.h>
#import "JobsObjectBoxDemoRecord.h"

NS_ASSUME_NONNULL_BEGIN

// The host's generated Swift header also declares the legacy Widget bridge.
@interface JobsObjectBoxDemoStore : NSObject

+(nullable instancetype)sharedStoreWithError:(NSError * _Nullable * _Nullable)error;
-(nullable NSArray<JobsObjectBoxDemoRecord *> *)allRecordsWithError:(NSError * _Nullable * _Nullable)error;
-(BOOL)insertName:(NSString *)name age:(int32_t)age error:(NSError * _Nullable * _Nullable)error;
-(BOOL)updateRecordID:(uint64_t)recordID
                 name:(NSString *)name
                  age:(int32_t)age
                error:(NSError * _Nullable * _Nullable)error;
-(BOOL)deleteRecordID:(uint64_t)recordID error:(NSError * _Nullable * _Nullable)error;
-(instancetype)init NS_UNAVAILABLE;
+(instancetype)new NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
