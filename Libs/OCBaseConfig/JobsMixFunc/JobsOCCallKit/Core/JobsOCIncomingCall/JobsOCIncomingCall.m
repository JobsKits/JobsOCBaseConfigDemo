//
//  JobsOCIncomingCall.m
//  JobsOCCallKit
//
//  Created by Jobs on 2026年12月25日，星期五.
//

#import "JobsOCIncomingCall.h"

@implementation JobsOCIncomingCall

- (instancetype)initWithID:(NSUUID *)callID
                      name:(NSString *)name
                     video:(BOOL)video {
    self = [super init];
    if (self) {
        _callID = [callID copy];
        _name = [name copy];
        _video = video;
    }
    return self;
}

@end
