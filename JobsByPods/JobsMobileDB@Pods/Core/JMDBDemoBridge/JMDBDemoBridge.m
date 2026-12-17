//
//  JMDBDemoBridge.m
//  JobsMobileDB
//
//  Created by Jobs on 2026年12月15日，星期二.
//

#import "JMDBDemoBridge.h"

@import JobsMobileDBCore;

NSDictionary *JMDBDemoExecute(NSDictionary *request) {
    if (![NSJSONSerialization isValidJSONObject:request]) {
        return @{@"error": @"input"};
    }
    NSMutableData *input = [NSJSONSerialization dataWithJSONObject:request options:0 error:NULL].mutableCopy;
    if (!input) {
        return @{@"error": @"input"};
    }
    // 核心接收以零结尾的 UTF-8，返回的缓冲区由同一个库释放。
    [input appendBytes:"" length:1];
    char *buffer = jmdb_demo_run(input.bytes);
    if (!buffer) {
        return @{@"error": @"allocation"};
    }
    NSData *response = [NSData dataWithBytes:buffer length:strlen(buffer)];
    jmdb_demo_release(buffer);
    id result = [NSJSONSerialization JSONObjectWithData:response options:0 error:NULL];
    return [result isKindOfClass:NSDictionary.class] ? result : @{@"error": @"response"};
}
