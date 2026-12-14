//
//  YTKNetworkExtraStabilityTests.m
//  YTKNetworkExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "YTKNetworkExtraStabilityTests.h"

@implementation YTKNetworkExtraStabilityTests

- (void)testRequestFactoryCopiesMutableBodyArguments {
    NSMutableDictionary *arguments = [@{@"page": @3} mutableCopy];
    BaseRequest *request = BaseRequest.initByBodyParameters(arguments);
    XCTAssertNotNil(request);
    arguments[@"page"] = @4;
    XCTAssertEqualObjects(request.requestArgument, (@{@"page": @3}));
}

@end
