//
//  JobsOCVoicePlaybackStabilityTests.m
//  JobsOCVoicePlayback
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsOCVoicePlayback/JobsOCVoicePlayback.h>

@interface JobsOCVoicePlaybackStabilityTests : XCTestCase
@end

@implementation JobsOCVoicePlaybackStabilityTests

- (void)testMissingAudioDoesNotStartPlayback{
    NSURL *fileURL = [NSURL fileURLWithPath:[NSTemporaryDirectory() stringByAppendingPathComponent:NSUUID.UUID.UUIDString]];
    XCTAssertEqual([JobsOCVoicePlaybackBar samplesForLocalAudio:fileURL].count, 0u);
    JobsOCVoicePlaybackBar *bar = [JobsOCVoicePlaybackBar new];
    NSError *error = nil;
    XCTAssertFalse([bar playLocalAudio:fileURL title:@"Missing" error:&error]);
    XCTAssertNotNil(error);
    XCTAssertFalse(bar.isPlaying);
}

@end
