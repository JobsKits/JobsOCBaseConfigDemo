//
//  Lab.m
//  TelegramOCKitDemo
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "Lab.h"

static id Resource(NSString *name) {
    NSURL *url = [NSBundle.mainBundle URLForResource:name withExtension:@"json"];
    NSData *data = [NSData dataWithContentsOfURL:url];
    return [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
}

NSArray *Catalog(void) {
    static NSArray *items;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        items = Resource(@"Catalog");
    });return items;
}

NSDictionary *Components(void) {
    static NSDictionary *map;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSMutableDictionary *all = [NSMutableDictionary dictionary];
        for (NSDictionary *entry in Catalog()) {
            all[entry[@"name"]] = entry;
        }
        map = all.copy;
    });return map;
}

NSString *DemoSource(NSString *name) {
    static NSDictionary *sources;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        sources = Resource(@"Examples");
    });return sources[name];
}

NSString *L(LabText key) {
    static NSDictionary *words;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        words = Resource(@"Words");
    });
    NSString *locale = [NSUserDefaults.standardUserDefaults stringForKey:@"lang"] ?: @"zh-Hans";
    if ([locale isEqualToString:@"system"]) {
        locale = [NSBundle preferredLocalizationsFromArray:words.allKeys forPreferences:NSLocale.preferredLanguages].firstObject;
    }
    NSArray *strings = words[locale] ?: words[@"en"];
    return strings[key];
}

void InstallMenu(UIViewController *controller) {
    NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
    __weak UIViewController *owner = controller;
    NSMutableArray *themes = [NSMutableArray array];
    for (NSUInteger index = 0; index < 3; index++) {
        UIAction *action = [UIAction actionWithTitle:L(Auto + index) image:nil identifier:nil handler:^(UIAction *sender) {
            [defaults setInteger:index forKey:@"theme"];
            owner.view.window.overrideUserInterfaceStyle = index;
            InstallMenu(owner);
        }];
        action.state = [defaults integerForKey:@"theme"] == index ? UIMenuElementStateOn : UIMenuElementStateOff;
        [themes addObject:action];
    }
    NSArray *keys = @[@"system", @"zh-Hans", @"zh-Hant", @"bo", @"en", @"ja", @"fr", @"es", @"de", @"ru", @"ko"];
    NSArray *names = @[L(Auto), @"🇨🇳 简体中文", @"🇨🇳 繁體中文", @"🇨🇳 བོད་ཡིག", @"🇬🇧 English",
                       @"🇯🇵 日本語", @"🇫🇷 Français", @"🇪🇸 Español", @"🇩🇪 Deutsch", @"🇷🇺 Русский", @"🇰🇷 한국어"];
    NSMutableArray *languages = [NSMutableArray array];
    for (NSUInteger index = 0; index < keys.count; index++) {
        UIAction *action = [UIAction actionWithTitle:names[index] image:nil identifier:nil handler:^(UIAction *sender) {
            [defaults setObject:keys[index] forKey:@"lang"];
            [NSNotificationCenter.defaultCenter postNotificationName:@"LabLocale" object:nil];
        }];
        action.state = [([defaults stringForKey:@"lang"] ?: @"zh-Hans") isEqual:keys[index]] ? UIMenuElementStateOn : UIMenuElementStateOff;
        [languages addObject:action];
    }
    UIBarButtonItem *theme = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"circle.lefthalf.filled"]
                                                              menu:[UIMenu menuWithTitle:L(Theme) children:themes]];
    theme.accessibilityLabel = L(Theme);
    UIBarButtonItem *language = [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"globe"]
                                                                 menu:[UIMenu menuWithTitle:L(Language) children:languages]];
    language.accessibilityLabel = L(Language);
    controller.navigationItem.rightBarButtonItems = @[language, theme];
}

void ShowEntry(UIViewController *from, NSDictionary *entry) {
    UIViewController *detail = Detail(entry);
    if (from.splitViewController && !from.splitViewController.isCollapsed &&
        from.navigationController == [from.splitViewController viewControllerForColumn:UISplitViewControllerColumnPrimary]) {
        UINavigationController *secondary = [[UINavigationController alloc] initWithRootViewController:detail];
        [from.splitViewController setViewController:secondary forColumn:UISplitViewControllerColumnSecondary];
        [from.splitViewController showColumn:UISplitViewControllerColumnSecondary];
    } else {
        [from.navigationController pushViewController:detail animated:YES];
    }
}
