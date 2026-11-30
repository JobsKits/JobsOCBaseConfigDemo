//
//  JobsOCListCellContextMenuBuilder.h
//  JobsOCListCellContextMenu
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCListCellContextMenuBuilder : NSObject

+ (UIContextMenuConfiguration *)configurationWithIdentifier:(id<NSCopying>)identifier
                                                       title:(NSString *)pinTitle
                                                      pinned:(BOOL)pinned
                                                 deleteTitle:(NSString *)deleteTitle
                                                       onPin:(dispatch_block_t)onPin
                                                    onDelete:(dispatch_block_t)onDelete;

@end

NS_ASSUME_NONNULL_END
