//
//  SRWebSocketExtraStabilityTests.m
//  SRWebSocketExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "SRWebSocketExtraStabilityTests.h"

@implementation SRWebSocketExtraStabilityTests

- (void)testFactoryCanSetCallbackQueueWithoutOpeningNetwork {
    NSURLRequest *request = [NSURLRequest requestWithURL:[NSURL URLWithString:@"wss://example.invalid/socket"]];
    SRWebSocket *socket = SRWebSocket.initByURLRequest(request);
    dispatch_queue_t callbacks = dispatch_queue_create("Jobs.SRWebSocketExtra.tests", DISPATCH_QUEUE_SERIAL);
    XCTAssertEqual(socket.byDelegateDispatchQueue(callbacks), socket);
    XCTAssertEqualObjects(socket.url, request.URL);
    XCTAssertEqual(socket.readyState, SR_CONNECTING);
}

@end
