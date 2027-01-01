//
//  JobsOCListItem.m
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCListItem.h"

@implementation JobsOCListItem

- (instancetype)initWithIdentifier:(NSString *)identifier
                             title:(NSString *)title
                          subtitle:(NSString *)subtitle
                           payload:(id)payload {
    self = [super init];
    if (self) {
        _identifier = [identifier copy];
        _title = [title copy];
        _subtitle = [subtitle copy];
        _payload = payload;
    }
    return self;
}

@end
