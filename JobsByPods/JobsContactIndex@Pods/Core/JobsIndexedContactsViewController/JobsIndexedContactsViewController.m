//
//  JobsIndexedContactsViewController.m
//  JobsContactIndex
//
//  Created by Jobs on 2026年11月28日，星期六.
//

#import "JobsIndexedContactsViewController.h"
#import "JobsContactIndexView.h"

#if __has_include(<Masonry/Masonry.h>)
#import <Masonry/Masonry.h>
#else
#import "Masonry.h"
#endif

@interface JobsIndexedContactsViewController () <UITableViewDataSource, UITableViewDelegate>

@end

@implementation JobsIndexedContactsViewController {

    NSArray<NSString *> *_contacts;
    NSArray<NSString *> *_keys;
    NSDictionary<NSString *, NSArray<NSString *> *> *_groups;
    JobsContactIndexView *_indexView;
    UITableView *_table;
}

- (instancetype)initWithContacts:(NSArray<NSString *> *)contacts {
    self = [super initWithNibName:nil bundle:nil];
    if (self) {
        _contacts = [contacts copy];
        _keys = JobsContactIndexView.standardKeys;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    if (@available(iOS 13.0, *)) {
        self.view.backgroundColor = UIColor.systemBackgroundColor;
    } else {
        self.view.backgroundColor = UIColor.whiteColor;
    }

    NSMutableDictionary<NSString *, NSMutableArray<NSString *> *> *groups = [NSMutableDictionary dictionary];
    NSArray<NSString *> *sorted = [_contacts sortedArrayUsingSelector:@selector(localizedStandardCompare:)];
    for (NSString *name in sorted) {
        NSString *key = [JobsContactIndexView sectionKeyForName:name];
        if (!groups[key]) {
            groups[key] = [NSMutableArray array];
        }
        [groups[key] addObject:name];
    }
    _groups = [groups copy];

    _table = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    _table.translatesAutoresizingMaskIntoConstraints = NO;
    _table.dataSource = self;
    _table.delegate = self;
    _table.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    _table.rowHeight = UITableViewAutomaticDimension;
    _table.estimatedRowHeight = 58;
    [_table registerClass:UITableViewCell.class forCellReuseIdentifier:@"contact"];
    _table.accessibilityIdentifier = @"indexedContacts.list";
    [self.view addSubview:_table];

    __weak typeof(self) weakSelf = self;
    _indexView = [[JobsContactIndexView alloc] initWithKeys:_keys selectionHandler:^(NSInteger index) {
        [weakSelf showSection:index];
    }];
    _indexView.translatesAutoresizingMaskIntoConstraints = NO;
    _indexView.accessibilityLabel = NSLocalizedString(@"Contact index", nil);
    _indexView.accessibilityIdentifier = @"indexedContacts.index";
    [_indexView setIndicatorAccessibilityIdentifier:@"indexedContacts.indicator"];
    NSIndexSet *available = [_keys indexesOfObjectsPassingTest:^BOOL(NSString *key, NSUInteger index, BOOL *stop) {
        return groups[key].count > 0;
    }];
    [_indexView updateAvailable:available];
    _indexView.hidden = available.count == 0;
    [self.view addSubview:_indexView];

    [_table mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(4);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
        make.left.equalTo(self.view.mas_safeAreaLayoutGuideLeft);
        make.right.equalTo(self->_indexView.mas_left);
    }];
    [_indexView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.view.mas_safeAreaLayoutGuideRight).offset(-6);
        make.centerY.equalTo(self->_table);
        make.top.greaterThanOrEqualTo(self->_table).offset(8);
        make.bottom.lessThanOrEqualTo(self->_table).offset(-8);
        make.width.mas_equalTo(28);
        make.height.mas_equalTo(self->_indexView.preferredHeight).priorityHigh();
    }];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return _keys.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return _groups[_keys[section]].count;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return _groups[_keys[section]].count > 0 ? _keys[section] : nil;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return _groups[_keys[section]].count > 0 ? UITableViewAutomaticDimension : CGFLOAT_MIN;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"contact" forIndexPath:indexPath];
    NSString *name = _groups[_keys[indexPath.section]][indexPath.row];
    cell.textLabel.text = name;
    cell.textLabel.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
    cell.textLabel.adjustsFontForContentSizeCategory = YES;
    cell.textLabel.numberOfLines = 0;
    cell.imageView.image = [self avatarImageForName:name];
    cell.accessibilityLabel = name;
    return cell;
}

- (UIImage *)avatarImageForName:(NSString *)name {
    CGFloat side = 40;
    NSString *initial = [JobsContactIndexView avatarTextForName:name];
    NSDictionary<NSAttributedStringKey, id> *attributes = @{
        NSFontAttributeName: [UIFont systemFontOfSize:20 weight:UIFontWeightSemibold],
        NSForegroundColorAttributeName: UIColor.whiteColor
    };
    CGSize textSize = [initial sizeWithAttributes:attributes];
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(side, side)];
    return [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
        [[JobsContactIndexView avatarBackgroundColorForName:name] setFill];
        [[UIBezierPath bezierPathWithOvalInRect:CGRectMake(0, 0, side, side)] fill];
        CGPoint origin = CGPointMake((side - textSize.width) / 2, (side - textSize.height) / 2);
        [initial drawAtPoint:origin withAttributes:attributes];
    }];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    if (self.contactSelectionHandler) {
        self.contactSelectionHandler(_groups[_keys[indexPath.section]][indexPath.row]);
    }
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (!scrollView.isDragging && !scrollView.isDecelerating) {
        return;
    }
    NSIndexPath *first = _table.indexPathsForVisibleRows.firstObject;
    [_indexView showSelection:first ? first.section : NSNotFound];
}

- (void)showSection:(NSInteger)section {
    if (section < 0 || section >= (NSInteger)_keys.count || _groups[_keys[section]].count == 0) {
        return;
    }
    NSIndexPath *first = [NSIndexPath indexPathForRow:0 inSection:section];
    [_table scrollToRowAtIndexPath:first atScrollPosition:UITableViewScrollPositionTop animated:NO];
}

@end
