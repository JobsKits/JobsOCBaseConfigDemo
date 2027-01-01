//
//  TGOCLabGesture.h
//  TelegramOCSupport
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TelegramOCSupport.h"

@interface TGOCLabGesture : UIView
@property (nonatomic, copy) NSString *kind;
@property (nonatomic) NSInteger mode;
@property (nonatomic, strong) UILabel *hint;
@property (nonatomic, strong) UILabel *marker;
- (void)configure;
@end
