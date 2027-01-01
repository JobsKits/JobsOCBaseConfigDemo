//
//  JobsLanMgrStabilityTests.m
//  JobsLanMgr
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsLanMgrStabilityTests.h"

@implementation JobsLanMgrStabilityTests

- (void)testLanguageCodesAreStableAcrossCurrentLocale {
    XCTAssertEqualObjects(LanMgr.languageCodeByAppLanguage(AppLanguageJapanese), @"ja");
    XCTAssertEqualObjects(LanMgr.languageCodeByAppLanguage(AppLanguageFrench), @"fr");
    XCTAssertEqualObjects(LanMgr.languageCodeByAppLanguage(AppLanguageTibetan), @"bo");
}

@end
