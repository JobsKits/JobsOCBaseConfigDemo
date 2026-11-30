//
//  JobsOCListCellContextMenuBuilder.m
//  JobsOCListCellContextMenu
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCListCellContextMenuBuilder.h"

@implementation JobsOCListCellContextMenuBuilder

+ (UIContextMenuConfiguration *)configurationWithIdentifier:(id<NSCopying>)identifier
                                                       title:(NSString *)pinTitle
                                                      pinned:(BOOL)pinned
                                                 deleteTitle:(NSString *)deleteTitle
                                                       onPin:(dispatch_block_t)onPin
                                                    onDelete:(dispatch_block_t)onDelete {
    return [UIContextMenuConfiguration configurationWithIdentifier:identifier
                                                   previewProvider:nil
                                                    actionProvider:^UIMenu *(NSArray<UIMenuElement *> *suggestedActions) {
        UIAction *pin = [UIAction actionWithTitle:pinTitle
                                           image:[UIImage systemImageNamed:pinned ? @"pin.slash" : @"pin"]
                                      identifier:nil
                                         handler:^(__unused UIAction *action) {
            onPin();
        }];
        UIAction *remove = [UIAction actionWithTitle:deleteTitle
                                              image:[UIImage systemImageNamed:@"trash"]
                                         identifier:nil
                                            handler:^(__unused UIAction *action) {
            onDelete();
        }];
        remove.attributes = UIMenuElementAttributesDestructive;
        return [UIMenu menuWithTitle:@"" children:@[pin, remove]];
    }];
}

@end
