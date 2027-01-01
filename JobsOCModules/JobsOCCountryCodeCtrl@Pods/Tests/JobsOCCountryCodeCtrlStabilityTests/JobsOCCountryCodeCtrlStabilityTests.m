//
//  JobsOCCountryCodeCtrlStabilityTests.m
//  JobsOCCountryCodeCtrl
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import <XCTest/XCTest.h>
#import <JobsOCCountryCodeCtrl/JobsOCCountryCodeCtrlHeader.h>

@interface JobsOCCountryCodeCtrlStabilityTests : XCTestCase
@end

@implementation JobsOCCountryCodeCtrlStabilityTests

- (void)testNormalizesTheDialingPrefixWithoutDuplicatingIt{
    NSString *localCode = [JobsOCCountryCodeCtrl jobs_countryCodeTextByCountryName:@"Canada" code:@"1"];
    NSString *internationalCode = [JobsOCCountryCodeCtrl jobs_countryCodeTextByCountryName:@"Canada" code:@"+1"];
    XCTAssertEqualObjects(localCode, internationalCode);
    XCTAssertTrue([localCode containsString:@"Canada"]);
    XCTAssertTrue([localCode hasSuffix:@" +1"]);
}

@end
