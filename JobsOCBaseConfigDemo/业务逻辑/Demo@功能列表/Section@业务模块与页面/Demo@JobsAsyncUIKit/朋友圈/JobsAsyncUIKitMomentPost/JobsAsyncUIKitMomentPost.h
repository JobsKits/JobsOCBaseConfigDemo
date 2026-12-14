//
//  JobsAsyncUIKitMomentPost.h
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月3日，星期四.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsAsyncUIKitMomentPost : NSObject

@property (nonatomic, copy) NSString *stableID;
@property (nonatomic, copy) NSString *author;
@property (nonatomic, copy) NSString *time;
@property (nonatomic, copy) NSString *body;
@property (nonatomic, copy) NSArray<NSString *> *media;
@property (nonatomic, copy) NSArray<NSString *> *comments;
@property (nonatomic) NSUInteger likeCount;
@property (nonatomic, getter=isLiked) BOOL liked;
@property (nonatomic, getter=isExpanded) BOOL expanded;

+ (instancetype)sampleWithIndex:(NSUInteger)index;

@end

NS_ASSUME_NONNULL_END
