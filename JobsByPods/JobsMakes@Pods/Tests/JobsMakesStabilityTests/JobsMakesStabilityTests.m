//
//  JobsMakesStabilityTests.m
//  JobsMakes
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsMakesStabilityTests.h"

@implementation JobsMakesStabilityTests

- (void)testLabelFactoryReturnsTheConfiguredInstance {
    __block UILabel *configuredLabel;
    UILabel *label = jobsMakeLabel(^(UILabel *view) {
        configuredLabel = view;
        view.text = @"rendered";
        view.numberOfLines = 2;
    });
    XCTAssertEqual(configuredLabel, label);
    XCTAssertEqualObjects(label.text, @"rendered");
    XCTAssertEqual(label.numberOfLines, 2);
}

@end
