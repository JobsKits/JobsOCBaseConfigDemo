//
//  JobsOCListAction.m
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCListAction.h"

@implementation JobsOCListAction

- (instancetype)initWithTitle:(NSString *)title
                        image:(UIImage *)image
                        color:(UIColor *)color
                      perform:(void (^)(JobsOCListItem *item))perform {
    self = [super init];
    if (self) {
        _title = [title copy];
        _image = image;
        _color = color;
        _showsTitle = YES;
        _perform = [perform copy];
    }
    return self;
}

- (JobsOCListAction *(^)(BOOL visible))byShowsTitle {
    return ^JobsOCListAction *(BOOL visible) {
        self->_showsTitle = visible;
        return self;
    };
}

@end
