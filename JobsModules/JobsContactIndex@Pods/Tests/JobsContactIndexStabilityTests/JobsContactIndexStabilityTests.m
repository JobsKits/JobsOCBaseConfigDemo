//
//  JobsContactIndexStabilityTests.m
//  JobsContactIndex
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsContactIndex/JobsContactIndex.h>

@interface JobsContactIndexStabilityTests : XCTestCase
@end

@implementation JobsContactIndexStabilityTests

- (void)testGroupsNamesAndPreservesComposedAvatarInitials{
    NSArray<NSString *> *keys = [JobsContactIndexView standardKeys];
    XCTAssertEqual(keys.count, 27u);
    XCTAssertEqualObjects(keys.firstObject, @"A");
    XCTAssertEqualObjects(keys.lastObject, @"#");
    XCTAssertEqualObjects([JobsContactIndexView sectionKeyForName:@"Élodie"], @"E");
    XCTAssertEqualObjects([JobsContactIndexView sectionKeyForName:@"张三"], @"Z");
    XCTAssertEqualObjects([JobsContactIndexView sectionKeyForName:@"123"], @"#");
    XCTAssertEqualObjects([JobsContactIndexView avatarTextForName:@"  👩‍💻 Ada"], @"👩‍💻");
}

@end
