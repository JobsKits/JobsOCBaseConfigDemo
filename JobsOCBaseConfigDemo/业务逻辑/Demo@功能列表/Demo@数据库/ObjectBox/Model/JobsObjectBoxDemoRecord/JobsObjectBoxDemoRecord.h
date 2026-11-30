//
//  JobsObjectBoxDemoRecord.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsObjectBoxDemoRecord : NSObject

@property(nonatomic, readonly) uint64_t recordID;
@property(nonatomic, readonly, copy) NSString *name;
@property(nonatomic, readonly) int32_t age;

-(instancetype)init NS_UNAVAILABLE;
+(instancetype)new NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
