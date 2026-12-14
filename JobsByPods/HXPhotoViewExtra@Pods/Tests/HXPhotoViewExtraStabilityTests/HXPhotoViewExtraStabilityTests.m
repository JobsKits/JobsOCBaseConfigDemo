//
//  HXPhotoViewExtraStabilityTests.m
//  HXPhotoViewExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "HXPhotoViewExtraStabilityTests.h"

@implementation HXPhotoViewExtraStabilityTests

- (void)testFactoryAssignsTheProvidedPhotoManager {
    HXPhotoManager *manager = [[HXPhotoManager alloc] initWithType:HXPhotoManagerSelectedTypePhoto];
    HXPhotoView *view = HXPhotoView.initBy(manager);
    XCTAssertNotNil(view);
    XCTAssertEqual(view.manager, manager);
}

@end
