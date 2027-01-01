//
//  LabScene.m
//  TelegramOCKitDemo
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "LabScene.h"
#import <TelegramOCAsyncDisplayKit/TelegramOCAsyncDisplayKit.h>

#if DEBUG
static id Control(UIView *root, NSString *key) {
    if ([root.accessibilityIdentifier isEqualToString:key]) {
        return root;
    }
    for (UIView *view in root.subviews) {
        UIView *found = Control(view, key);
        if (found) {
            return found;
        }
    }
    return nil;
}

// 用真实的目录和详情控制器验证 iPad 双栏导航，不向外部链接发送请求。
static void VerifyColumns(UISplitViewController *split, UIViewController *catalog) {
    UITableView *list = Control(catalog.view, @"Lab.List");
    UISearchBar *search = Control(catalog.view, @"Lab.Search");
    UIButton *filter = Control(catalog.view, @"Lab.Filter.1");
    NSCAssert(list && search && filter, @"Missing catalog controls");
    [filter sendActionsForControlEvents:UIControlEventTouchUpInside];
    NSUInteger total = [list numberOfRowsInSection:0];
    NSCAssert(total > 0 && total < Catalog().count, @"Filtering did not change the list");
    search.text = @"_no_such_entry_";
    [search.delegate searchBar:search textDidChange:search.text];
    NSCAssert([list numberOfRowsInSection:0] == 0, @"Expected empty search");
    search.text = @"componentflow";
    [search.delegate searchBar:search textDidChange:search.text];
    NSCAssert([list numberOfRowsInSection:0] > 0, @"Search missed ComponentFlow");
    NSIndexPath *first = [NSIndexPath indexPathForRow:0 inSection:0];
    [list.delegate tableView:list didSelectRowAtIndexPath:first];
    UINavigationController *stack = (id)[split viewControllerForColumn:UISplitViewControllerColumnSecondary];
    UIView *detail = stack.topViewController.view;
    [split.view layoutIfNeeded];
    [detail layoutIfNeeded];
    NSCAssert([stack.topViewController.navigationItem.title isEqual:@"ComponentFlow"], @"Wrong detail");
    UISegmentedControl *cases = Control(detail, @"Lab.Cases");
    UIView *preview = Control(detail, @"Lab.Preview");
    UIView *original = preview.subviews.firstObject;
    cases.selectedSegmentIndex = 1;
    [cases sendActionsForControlEvents:UIControlEventValueChanged];
    NSCAssert(preview.subviews.count && preview.subviews.firstObject != original, @"Preview did not refresh");
    UIScrollView *body = Control(detail, @"Lab.Detail");
    CGFloat collapsed = body.contentSize.height;
    for (UIView *child in body.subviews) {
        if ([child isKindOfClass:UIButton.class] && [child.accessibilityLabel hasSuffix:@"ComponentFlowDemo.m"]) {
            [(UIButton *)child sendActionsForControlEvents:UIControlEventPrimaryActionTriggered];
            break;
        }
    }
    NSCAssert(body.contentSize.height > collapsed, @"Code did not expand");
    for (UIView *child in body.subviews) {
        if ([child isKindOfClass:UIButton.class] && [child.accessibilityLabel isEqual:@"Display"]) {
            [(UIButton *)child sendActionsForControlEvents:UIControlEventPrimaryActionTriggered];
            break;
        }
    }
    [stack.topViewController loadViewIfNeeded];
    NSCAssert([stack.topViewController.navigationItem.title isEqual:@"Display"], @"Dependency did not open");
    NSLog(@"LabFlow passed: %lu previews, empty search, ComponentFlow, mode, source, Display", (unsigned long)total);
}
#endif

@implementation LabScene

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)options {
    TelegramOCPrepareAsyncDisplayKit();
    self.window = [[UIWindow alloc] initWithWindowScene:(UIWindowScene *)scene];
    self.window.overrideUserInterfaceStyle = [NSUserDefaults.standardUserDefaults integerForKey:@"theme"];
    UISplitViewController *split = [[UISplitViewController alloc] initWithStyle:UISplitViewControllerStyleDoubleColumn];
    split.delegate = self;
    split.preferredDisplayMode = UISplitViewControllerDisplayModeOneBesideSecondary;
    split.minimumPrimaryColumnWidth = 322;
    split.maximumPrimaryColumnWidth = 474;
    split.preferredPrimaryColumnWidthFraction = 0.40;
    UIViewController *catalog = Home(Catalog(), nil);
    [split setViewController:[[UINavigationController alloc] initWithRootViewController:catalog]
                   forColumn:UISplitViewControllerColumnPrimary];
    NSDictionary *entry = Catalog().firstObject;
#if DEBUG
    NSString *requested = [NSUserDefaults.standardUserDefaults stringForKey:@"LabModule"];
    if (requested.length && Components()[requested]) {
        entry = Components()[requested];
    }
#endif
    [split setViewController:[[UINavigationController alloc] initWithRootViewController:Detail(entry)]
                   forColumn:UISplitViewControllerColumnSecondary];
    self.window.rootViewController = split;
    [self.window makeKeyAndVisible];
#if DEBUG
    if ([NSUserDefaults.standardUserDefaults boolForKey:@"LabChecks"]) {
        dispatch_async(dispatch_get_main_queue(), ^{
            RunChecks();
        });
    }
    if ([NSUserDefaults.standardUserDefaults boolForKey:@"LabFlow"]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC / 2), dispatch_get_main_queue(), ^{
            if (!split.isCollapsed) {
                VerifyColumns(split, catalog);
            }
        });
    }
#endif
}

- (UISplitViewControllerColumn)splitViewController:(UISplitViewController *)split
           topColumnForCollapsingToProposedTopColumn:(UISplitViewControllerColumn)column {
    return UISplitViewControllerColumnPrimary;
}

@end
