//
//  Lab.h
//  TelegramOCKitDemo
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import <TelegramOCSupport/TelegramOCSupport.h>

typedef NS_ENUM(NSInteger, LabText) {
    Title, Theme, Language, Auto, Light, Dark, Search, All, Play, NoHits,
    Example, Structure, Mechanism, Review, Depends, UsedBy, Source, External, Code, File
};

NSString *L(LabText key);
NSArray *Catalog(void);
NSDictionary *Components(void);
UIViewController *Home(NSArray *list, NSString *heading);
UIViewController *Detail(NSDictionary *entry);
void ShowEntry(UIViewController *from, NSDictionary *entry);
void InstallMenu(UIViewController *controller);
void RunChecks(void);
void Render(UIView *canvas, NSString *name, NSInteger mode);
NSString *DemoKind(NSString *name);
NSString *DemoSource(NSString *name);
