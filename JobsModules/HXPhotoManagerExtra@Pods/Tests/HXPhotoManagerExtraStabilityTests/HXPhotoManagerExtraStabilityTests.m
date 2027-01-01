//
//  HXPhotoManagerExtraStabilityTests.m
//  HXPhotoManagerExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "HXPhotoManagerExtraStabilityTests.h"

@implementation HXPhotoManagerExtraStabilityTests

- (void)testNamedFactoriesSelectTheirMatchingMediaTypes {
    XCTAssertEqual(HXPhotoManager.initByTypePhoto.type, HXPhotoManagerSelectedTypePhoto);
    XCTAssertEqual(HXPhotoManager.initByTypeVideo.type, HXPhotoManagerSelectedTypeVideo);
    XCTAssertEqual(HXPhotoManager.initByTypePhotoAndVideo.type, HXPhotoManagerSelectedTypePhotoAndVideo);
}

@end
