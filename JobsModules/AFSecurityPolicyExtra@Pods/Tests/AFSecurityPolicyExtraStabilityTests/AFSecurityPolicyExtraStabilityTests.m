//
//  AFSecurityPolicyExtraStabilityTests.m
//  AFSecurityPolicyExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "AFSecurityPolicyExtraStabilityTests.h"

@implementation AFSecurityPolicyExtraStabilityTests

- (void)testFactoryRetainsRequestedPinningAndTrustDefaults {
    AFSecurityPolicy *policy = AFSecurityPolicy.initByModeNone;
    XCTAssertEqual(policy.SSLPinningMode, AFSSLPinningModeNone);
    XCTAssertFalse(policy.allowInvalidCertificates);
    XCTAssertTrue(policy.validatesDomainName);
    XCTAssertEqual(AFSecurityPolicy.initByModePublicKey.SSLPinningMode, AFSSLPinningModePublicKey);
}

@end
