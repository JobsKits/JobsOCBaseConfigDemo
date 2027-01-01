//
//  LabCatalog.h
//  TelegramOCKitDemo
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "Lab.h"

@interface LabCatalog : UIViewController <UITableViewDelegate, UITableViewDataSource, UISearchBarDelegate>
@property (nonatomic, copy) NSArray<NSDictionary *> *items;
@property (nonatomic, copy) NSString *heading;
@end
