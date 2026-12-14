//
//  JobsAvatarInitialsTests.m
//  JobsAvatarInitials
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#if __has_include(<JobsAvatarInitials/JobsAvatarInitials.h>)
#import <JobsAvatarInitials/JobsAvatarInitials.h>
#else
#import "JobsAvatarInitials.h"
#endif

@interface JobsAvatarInitialsTests : XCTestCase
@end

@implementation JobsAvatarInitialsTests

- (void)testInitialPreservesOneVisibleCharacter {
    XCTAssertEqualObjects([JobsAvatarInitials textForName:@"\n alice"], @"A");
    XCTAssertEqualObjects([JobsAvatarInitials textForName:@" 张三"], @"张");
    XCTAssertEqualObjects([JobsAvatarInitials textForName:@"👩🏽‍💻开发者"], @"👩🏽‍💻");
    XCTAssertEqualObjects([JobsAvatarInitials textForName:@"🇨🇳 设计师"], @"🇨🇳");
    NSString *accentedInitial = [JobsAvatarInitials textForName:@"e\u0301lodie"];
    XCTAssertEqualObjects(accentedInitial.precomposedStringWithCanonicalMapping, @"É");
    XCTAssertEqualObjects([JobsAvatarInitials textForName:@"ßeta"], @"ß");
    XCTAssertEqualObjects([JobsAvatarInitials textForName:@"\n "], @"#");
}

- (void)testPaletteUsesTheNormalizedFullName {
    XCTAssertEqual([JobsAvatarInitials paletteIndexForName:@" Alice "], 9u);
    XCTAssertEqual([JobsAvatarInitials paletteIndexForName:@"ＡＬＩＣＥ"], 9u);
    XCTAssertEqual([JobsAvatarInitials paletteIndexForName:@"ALICIA"], 2u);
    XCTAssertEqual([JobsAvatarInitials paletteIndexForName:@"  "], 9u);
    XCTAssertEqual([JobsAvatarInitials paletteIndexForName:@"Élodie"],
                   [JobsAvatarInitials paletteIndexForName:@"e\u0301lodie"]);
}

@end
