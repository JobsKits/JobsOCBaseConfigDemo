//
//  HTMLDocumentExtraStabilityTests.m
//  HTMLDocumentExtra
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "HTMLDocumentExtraStabilityTests.h"

@implementation HTMLDocumentExtraStabilityTests

- (void)testParsedTextDecodesEntitiesAndStripsMarkup {
    NSString *source = @"<b>Jobs &amp; UIKit</b>";
    XCTAssertNotNil(HTMLDocument.initBy(source));
    NSString *text = HTMLDocument.formatHTML(source);
    XCTAssertEqualObjects([text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet], @"Jobs & UIKit");
}

@end
