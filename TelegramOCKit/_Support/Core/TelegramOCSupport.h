//
//  TelegramOCSupport.h
//  TelegramOCSupport
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import <UIKit/UIKit.h>

UIColor *TGOCInk(void);
UIColor *TGOCTone(NSInteger index);
UILabel *TGOCLabel(NSString *text, CGFloat size, BOOL strong);
UILabel *TGOCPlace(UIView *canvas, NSString *text, CGRect frame, NSInteger color);
void TGOCResult(UIView *canvas, NSString *input, NSString *output);
void TGOCGrid(UIView *canvas, NSInteger count, NSInteger columns, CGFloat gap);
void TGOCGraph(UIView *canvas, NSArray<NSNumber *> *values);
void TGOCGestures(UIView *canvas, NSInteger mode, NSString *kind);
