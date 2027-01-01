//
//  LabCatalog.m
//  TelegramOCKitDemo
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "LabCatalog.h"

UIViewController *Home(NSArray *list, NSString *heading) {
    LabCatalog *controller = [LabCatalog new];
    controller.items = list;
    controller.heading = heading;
    return controller;
}

@implementation LabCatalog {
    UISearchBar *_search;
    UIScrollView *_filters;
    UITableView *_list;
    NSArray<NSDictionary *> *_visible;
    NSArray<NSString *> *_groups;
    UILabel *_count;
    UILabel *_empty;
    NSInteger _choice;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    _choice = self.heading ? 0 : 1;
    self.view.backgroundColor = UIColor.systemGroupedBackgroundColor;
    _search = [[UISearchBar alloc] initWithFrame:CGRectZero];
    _search.searchBarStyle = UISearchBarStyleMinimal;
    _search.delegate = self;
    _search.accessibilityIdentifier = @"Lab.Search";
    _search.autocapitalizationType = UITextAutocapitalizationTypeNone;
    _search.autocorrectionType = UITextAutocorrectionTypeNo;
    [self.view addSubview:_search];
    _filters = [[UIScrollView alloc] initWithFrame:CGRectZero];
    _filters.showsHorizontalScrollIndicator = NO;
    [self.view addSubview:_filters];
    _count = TGOCLabel(@"", 13, YES);
    [self.view addSubview:_count];
    _empty = TGOCLabel(@"", 16, NO);
    _empty.textAlignment = NSTextAlignmentCenter;
    _list = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleInsetGrouped];
    _list.dataSource = self;
    _list.delegate = self;
    _list.sectionHeaderTopPadding = 0;
    _list.tableHeaderView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 1, 1)];
    _list.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
    _list.estimatedRowHeight = 89;
    _list.rowHeight = UITableViewAutomaticDimension;
    _list.accessibilityIdentifier = @"Lab.List";
    [self.view addSubview:_list];
    for (NSString *name in @[@"LabLocale", UIContentSizeCategoryDidChangeNotification, NSCurrentLocaleDidChangeNotification]) {
        [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(localize) name:name object:nil];
    }
    [self localize];
}

- (void)localize {
    self.navigationItem.title = self.heading ?: L(Title);
    self.navigationItem.backButtonDisplayMode = UINavigationItemBackButtonDisplayModeMinimal;
    if (!self.heading) {
        InstallMenu(self);
    }
    _search.placeholder = L(Search);
    _empty.text = L(NoHits);
    NSMutableOrderedSet *groups = [NSMutableOrderedSet orderedSet];
    for (NSDictionary *item in self.items) {
        [groups addObject:item[@"group"]];
    }
    _groups = [@[L(All), L(Play)] arrayByAddingObjectsFromArray:groups.array];
    for (UIView *subview in _filters.subviews.copy) {
        [subview removeFromSuperview];
    }
    CGFloat x = 16;
    for (NSUInteger i = 0; i < _groups.count; i++) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
        [button setTitle:_groups[i] forState:UIControlStateNormal];
        button.titleLabel.font = [UIFontMetrics.defaultMetrics scaledFontForFont:[UIFont systemFontOfSize:14 weight:UIFontWeightSemibold] maximumPointSize:19];
        button.tag = 100 + i;
        button.accessibilityIdentifier = [NSString stringWithFormat:@"Lab.Filter.%lu", (unsigned long)i];
        button.layer.cornerRadius = 16;
        button.frame = CGRectMake(x, 4, ceil(button.titleLabel.intrinsicContentSize.width) + 28, 38);
        x = CGRectGetMaxX(button.frame) + 8;
        [button addTarget:self action:@selector(selectGroup:) forControlEvents:UIControlEventTouchUpInside];
        [_filters addSubview:button];
    }
    _filters.contentSize = CGSizeMake(x + 8, 46);
    [self refresh];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect box = self.view.safeAreaLayoutGuide.layoutFrame;
    CGFloat width = MIN(920, box.size.width);
    CGFloat x = CGRectGetMidX(box) - width * 0.5;
    _search.frame = CGRectMake(x + 7, box.origin.y + 1, MAX(1, width - 14), 54);
    _filters.frame = CGRectMake(x, CGRectGetMaxY(_search.frame), width, 46);
    _count.frame = CGRectMake(x + 20, CGRectGetMaxY(_filters.frame), MAX(1, width - 40), 36);
    CGFloat top = CGRectGetMaxY(_count.frame);
    _list.frame = CGRectMake(x, top, width, MAX(0, CGRectGetMaxY(box) - top));
}

- (void)selectGroup:(UIButton *)sender {
    _choice = sender.tag - 100;
    [_filters scrollRectToVisible:CGRectInset(sender.frame, -12, 0) animated:YES];
    [self refresh];
    [_list setContentOffset:CGPointZero animated:NO];
}

- (void)refresh {
    for (NSUInteger i = 0; i < _groups.count; i++) {
        UIButton *button = [_filters viewWithTag:i + 100];
        BOOL selected = i == _choice;
        button.backgroundColor = selected ? TGOCTone(0) : UIColor.secondarySystemGroupedBackgroundColor;
        [button setTitleColor:selected ? UIColor.whiteColor : UIColor.labelColor forState:UIControlStateNormal];
        button.accessibilityTraits = UIAccessibilityTraitButton | (selected ? UIAccessibilityTraitSelected : 0);
    }
    NSString *query = [_search.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    NSMutableArray *filtered = [NSMutableArray array];
    NSUInteger populated = 0;
    for (NSDictionary *entry in self.items) {
        if (_choice == 1 && !DemoKind(entry[@"name"])) {
            continue;
        }
        if (_choice >= 2 && ![_groups[_choice] isEqual:entry[@"group"]]) {
            continue;
        }
        if (query.length) {
            BOOL matches = NO;
            for (NSString *key in @[@"name", @"path", @"symbol", @"group", @"summary", @"function", @"label"]) {
                if ([entry[key] localizedCaseInsensitiveContainsString:query]) {
                    matches = YES;
                    break;
                }
            }
            if (!matches) {
                continue;
            }
        }
        [filtered addObject:entry];
        if (DemoKind(entry[@"name"])) {
            populated++;
        }
    }
    _visible = filtered.copy;
    _count.text = [NSString stringWithFormat:@"Objective-C    %lu  /  %lu    ·    %@  %lu",
                   (unsigned long)_visible.count, (unsigned long)self.items.count, L(Play), (unsigned long)populated];
    _list.backgroundView = _visible.count ? nil : _empty;
    [_list reloadData];
}

- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)text {
    [self refresh];
    [_list setContentOffset:CGPointZero animated:NO];
}

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar {
    [searchBar resignFirstResponder];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return _visible.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"module"];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"module"];
    }
    NSDictionary *item = _visible[indexPath.row];
    NSString *name = item[@"name"];
    NSString *kind = DemoKind(name);
    UIListContentConfiguration *content = UIListContentConfiguration.subtitleCellConfiguration;
    content.text = name;
    content.textProperties.font = [UIFont preferredFontForTextStyle:UIFontTextStyleHeadline];
    content.textProperties.numberOfLines = 2;
    content.textProperties.lineBreakMode = NSLineBreakByCharWrapping;
    content.secondaryText = kind ? [NSString stringWithFormat:@"%@  ·  %@", item[@"group"], kind] : item[@"group"];
    content.secondaryTextProperties.color = TGOCInk();
    content.secondaryTextProperties.font = [UIFont preferredFontForTextStyle:UIFontTextStyleFootnote];
    content.secondaryTextProperties.numberOfLines = 2;
    content.textToSecondaryTextVerticalPadding = 5;
    content.image = [UIImage systemImageNamed:kind ? @"play.circle.fill" : @"chevron.left.forwardslash.chevron.right"];
    content.imageProperties.tintColor = kind ? self.view.tintColor : TGOCInk();
    content.imageProperties.preferredSymbolConfiguration = [UIImageSymbolConfiguration configurationWithPointSize:20];
    content.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(14, 13, 14, 12);
    cell.contentConfiguration = content;
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    cell.accessibilityIdentifier = [@"Lab.Item." stringByAppendingString:name];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    [_search resignFirstResponder];
    ShowEntry(self, _visible[indexPath.row]);
}

@end
