//
//  JobsOCEditableListView.m
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCEditableListView.h"
#import "JobsOCEditableListRowView.h"
#import "JobsOCListDeleteConfirmation.h"
#import <Masonry/Masonry.h>

#if __has_include(<JobsOCListCellContextMenu/JobsOCListCellContextMenuBuilder.h>)
#import <JobsOCListCellContextMenu/JobsOCListCellContextMenuBuilder.h>
#else
#import "JobsOCListCellContextMenuBuilder.h"
#endif

static NSString *const JobsOCEditableRowIdentifier = @"JobsOCEditableList.row";
static NSInteger const JobsOCEditableRowViewTag = 75821;

@interface JobsOCEditableListView () <UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, strong) JobsOCEditableListModel *model;
@property (nonatomic, weak) UIViewController *presenter;
@property (nonatomic, copy) NSArray<JobsOCListItem *> *items;
@property (nonatomic, copy) NSArray<JobsOCListItem *> *displayItems;
@property (nonatomic, copy) NSArray<NSArray<JobsOCListItem *> *> *tableSections;
@property (nonatomic, copy) NSArray<NSString *> *tableSectionTitles;
@property (nonatomic, strong) NSMutableSet<NSString *> *selectedIDs;
@property (nonatomic, strong) NSMutableSet<NSString *> *pinnedIDs;
@property (nonatomic, strong) UIView *listContainer;
@property (nonatomic, strong) UITableView *table;
@property (nonatomic, strong) UICollectionView *collection;
@property (nonatomic, strong) UIView *toolbar;
@property (nonatomic, strong) MASConstraint *toolbarHeight;
@property (nonatomic, strong) UIButton *editButton;
@property (nonatomic, strong) UIButton *deleteButton;
@property (nonatomic, weak) JobsOCEditableListRowView *openRow;
@property (nonatomic) BOOL editingRows;
@property (nonatomic) BOOL collectionMode;

@end

@implementation JobsOCEditableListView

- (instancetype)initWithModel:(JobsOCEditableListModel *)model presenter:(UIViewController *)presenter {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _model = model;
        _presenter = presenter;
        _selectedIDs = [NSMutableSet set];
        _pinnedIDs = [NSMutableSet set];
        _items = model.items;
        [self setupViews];
    }
    return self;
}

- (void)setupViews {
    self.backgroundColor = UIColor.systemBackgroundColor;
    _toolbar = [[UIView alloc] init];
    _editButton = [UIButton buttonWithType:UIButtonTypeSystem];
    _editButton.accessibilityIdentifier = @"jobs.editableList.edit";
    [_editButton addTarget:self action:@selector(toggleEditing) forControlEvents:UIControlEventTouchUpInside];
    _deleteButton = [UIButton buttonWithType:UIButtonTypeSystem];
    _deleteButton.accessibilityIdentifier = @"jobs.editableList.deleteSelected";
    _deleteButton.accessibilityLabel = self.model.localize(@"删除");
    [_deleteButton addTarget:self action:@selector(confirmSelectedItems) forControlEvents:UIControlEventTouchUpInside];

    [_toolbar addSubview:_editButton];
    [_toolbar addSubview:_deleteButton];
    [_editButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.toolbar).offset(12);
        make.centerY.equalTo(self.toolbar);
        make.width.height.mas_equalTo(44);
    }];
    [_deleteButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.toolbar).offset(-12);
        make.centerY.equalTo(self.toolbar);
        make.width.height.mas_equalTo(44);
    }];

    _listContainer = [[UIView alloc] init];
    [self addSubview:_toolbar];
    [self addSubview:_listContainer];
    [_toolbar mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        self.toolbarHeight = make.height.mas_equalTo(52);
    }];
    [_listContainer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.toolbar.mas_bottom);
        make.left.right.bottom.equalTo(self);
    }];
    [self useCollectionView:NO];
}

- (UITableView *)table {
    if (!_table) {
        _table = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        _table.dataSource = self;
        _table.delegate = self;
        _table.estimatedRowHeight = 72;
        _table.rowHeight = UITableViewAutomaticDimension;
        _table.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        _table.accessibilityIdentifier = @"jobs.editableList.table";
        [_table registerClass:UITableViewCell.class forCellReuseIdentifier:JobsOCEditableRowIdentifier];
        [self.listContainer addSubview:_table];
        [_table mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.listContainer);
        }];
    }
    return _table;
}

- (UICollectionView *)collection {
    if (!_collection) {
        UICollectionLayoutListConfiguration *configuration = [[UICollectionLayoutListConfiguration alloc]
            initWithAppearance:UICollectionLayoutListAppearancePlain];
        UICollectionViewLayout *layout = [UICollectionViewCompositionalLayout layoutWithListConfiguration:configuration];
        _collection = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        _collection.dataSource = self;
        _collection.delegate = self;
        _collection.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        _collection.accessibilityIdentifier = @"jobs.editableList.collection";
        [_collection registerClass:UICollectionViewListCell.class forCellWithReuseIdentifier:JobsOCEditableRowIdentifier];
        [self.listContainer addSubview:_collection];
        [_collection mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.listContainer);
        }];
    }
    return _collection;
}

- (void)reloadItems:(NSArray<JobsOCListItem *> *)items {
    self.items = [items copy];
    NSMutableSet<NSString *> *identifiers = [NSMutableSet setWithCapacity:items.count];
    for (JobsOCListItem *item in items) {
        [identifiers addObject:item.identifier];
    }
    [self.selectedIDs intersectSet:identifiers];
    [self.pinnedIDs intersectSet:identifiers];
    [self reloadPresentation];
}

- (void)useCollectionView:(BOOL)useCollectionView {
    self.collectionMode = useCollectionView;
    if (useCollectionView) {
        self.collection.hidden = NO;
        _table.hidden = YES;
    } else {
        self.table.hidden = NO;
        _collection.hidden = YES;
    }
    [self reloadPresentation];
}

- (void)reloadPresentation {
    [self.openRow closeActionsAnimated:NO];
    self.openRow = nil;
    self.displayItems = [self orderedItems];
    [self groupTableItems];
    [self updateButtons];
    if (self.collectionMode) {
        self.collection.backgroundView = self.items.count ? nil : [self emptyView];
        [self.collection reloadData];
    } else {
        self.table.backgroundView = self.items.count ? nil : [self emptyView];
        [self.table reloadData];
    }
}

- (void)groupTableItems {
    JobsOCListSectionTitle sectionTitle = self.model.sectionTitle;
    if (!sectionTitle || !self.displayItems.count) {
        self.tableSectionTitles = @[];
        self.tableSections = self.displayItems.count ? @[self.displayItems] : @[];
        return;
    }
    NSMutableArray<NSString *> *titles = [NSMutableArray array];
    NSMutableDictionary<NSString *, NSMutableArray<JobsOCListItem *> *> *groups = [NSMutableDictionary dictionary];
    for (JobsOCListItem *item in self.items) {
        NSString *title = sectionTitle(item) ?: @"";
        if (!groups[title]) {
            groups[title] = [NSMutableArray array];
            [titles addObject:title];
        }
    }
    for (JobsOCListItem *item in self.displayItems) {
        [groups[sectionTitle(item) ?: @""] addObject:item];
    }
    NSMutableArray<NSArray<JobsOCListItem *> *> *sections = [NSMutableArray arrayWithCapacity:titles.count];
    for (NSString *title in titles) {
        [sections addObject:groups[title]];
    }
    self.tableSectionTitles = titles;
    self.tableSections = sections;
}

- (UILabel *)emptyView {
    UILabel *label = [[UILabel alloc] init];
    label.text = self.model.localize(@"暂无数据");
    label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
    label.textColor = UIColor.secondaryLabelColor;
    label.textAlignment = NSTextAlignmentCenter;
    return label;
}

- (void)updateButtons {
    BOOL hideToolbar = !self.items.count && self.model.hidesToolbarWhenEmpty;
    self.toolbar.hidden = hideToolbar;
    [self.toolbarHeight setOffset:hideToolbar ? 0 : 52];

    UIButtonConfiguration *edit = UIButtonConfiguration.plainButtonConfiguration;
    edit.image = [UIImage systemImageNamed:self.editingRows ? @"checkmark" : @"square.and.pencil"];
    edit.contentInsets = NSDirectionalEdgeInsetsZero;
    self.editButton.configuration = edit;
    self.editButton.accessibilityLabel = self.model.localize(self.editingRows ? @"完成" : @"编辑");
    self.editButton.enabled = self.items.count > 0;

    UIButtonConfiguration *remove = UIButtonConfiguration.filledButtonConfiguration;
    remove.image = [UIImage systemImageNamed:@"trash"];
    remove.baseBackgroundColor = [UIColor colorWithRed:0.74 green:0.10 blue:0.17 alpha:1];
    remove.baseForegroundColor = UIColor.whiteColor;
    remove.contentInsets = NSDirectionalEdgeInsetsZero;
    remove.cornerStyle = UIButtonConfigurationCornerStyleMedium;
    self.deleteButton.configuration = remove;
    self.deleteButton.enabled = self.editingRows && self.selectedIDs.count > 0;
}

- (void)toggleEditing {
    self.editingRows = !self.editingRows;
    [self.selectedIDs removeAllObjects];
    [self reloadPresentation];
}

- (NSArray<JobsOCListItem *> *)orderedItems {
    if (self.pinnedIDs.count == 0) {
        return self.items;
    }
    NSMutableArray<JobsOCListItem *> *pinned = [NSMutableArray array];
    NSMutableArray<JobsOCListItem *> *remaining = [NSMutableArray array];
    for (JobsOCListItem *item in self.items) {
        [[self.pinnedIDs containsObject:item.identifier] ? pinned : remaining addObject:item];
    }
    [pinned addObjectsFromArray:remaining];
    return pinned;
}

- (void)confirmSelectedItems {
    NSArray<JobsOCListItem *> *items = [self.items filteredArrayUsingPredicate:
        [NSPredicate predicateWithBlock:^BOOL(JobsOCListItem *item, __unused NSDictionary *bindings) {
            return [self.selectedIDs containsObject:item.identifier];
        }]];
    [self confirmItems:items];
}

- (void)confirmItems:(NSArray<JobsOCListItem *> *)items {
    UIViewController *presenter = self.presenter;
    if (!items.count || !presenter.viewIfLoaded.window || presenter.presentedViewController) {
        return;
    }
    __weak typeof(self) weakSelf = self;
    JobsOCListDeleteConfirmation *confirmation = [[JobsOCListDeleteConfirmation alloc]
        initWithTitle:self.model.localize(@"删除")
          deleteTitle:self.model.localize(@"删除")
          cancelTitle:self.model.localize(@"取消")
              confirm:^{
        [weakSelf removeItems:items];
    }];
    [presenter presentViewController:confirmation animated:YES completion:nil];
}

- (void)removeItems:(NSArray<JobsOCListItem *> *)items {
    if (self.model.deletion && !self.model.deletion(items)) {
        return;
    }
    NSMutableSet<NSString *> *identifiers = [NSMutableSet setWithCapacity:items.count];
    for (JobsOCListItem *item in items) {
        [identifiers addObject:item.identifier];
    }
    NSArray *remaining = [self.items filteredArrayUsingPredicate:
        [NSPredicate predicateWithBlock:^BOOL(JobsOCListItem *item, __unused NSDictionary *bindings) {
            return ![identifiers containsObject:item.identifier];
        }]];
    if (!remaining.count) {
        self.editingRows = NO;
    }
    [self reloadItems:remaining];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.tableSections.count;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    if (section >= self.tableSectionTitles.count) {
        return nil;
    }
    NSString *title = self.tableSectionTitles[section];
    return title.length ? title : nil;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.tableSections[section].count;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.items.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:JobsOCEditableRowIdentifier forIndexPath:indexPath];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    [self configureContentView:cell.contentView withItem:self.tableSections[indexPath.section][indexPath.row]];
    return cell;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:JobsOCEditableRowIdentifier forIndexPath:indexPath];
    [self configureContentView:cell.contentView withItem:self.displayItems[indexPath.item]];
    return cell;
}

- (void)configureContentView:(UIView *)contentView withItem:(JobsOCListItem *)item {
    JobsOCEditableListRowView *row = (JobsOCEditableListRowView *)[contentView viewWithTag:JobsOCEditableRowViewTag];
    if (!row) {
        row = [[JobsOCEditableListRowView alloc] initWithFrame:CGRectZero];
        row.tag = JobsOCEditableRowViewTag;
        [contentView addSubview:row];
        [row mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(contentView);
        }];
    }
    if (self.openRow == row) {
        self.openRow = nil;
    }
    UIView *content = self.model.rowBuilder ? self.model.rowBuilder(item) : [self defaultContent:item];
    BOOL checked = [self.selectedIDs containsObject:item.identifier];
    UIView *checkbox = nil;
    NSArray<JobsOCListAction *> *actions = @[];
    if (self.editingRows) {
        checkbox = self.model.checkboxBuilder ? self.model.checkboxBuilder(item, checked) : [self defaultCheckbox:checked];
    } else if (self.model.swipeEnabled) {
        NSArray<JobsOCListAction *> *customActions = self.model.swipeProvider ? self.model.swipeProvider(item) : nil;
        actions = customActions ?: @[[self defaultDeleteAction]];
    }
    row.accessibilityIdentifier = [@"jobs.editableList.row." stringByAppendingString:item.identifier];
    row.absorbsLongPress = !self.model.longPressEnabled;
    [row configureWithItem:item content:content checkbox:checkbox checked:checked actions:actions];
    __weak typeof(self) weakSelf = self;
    row.activate = ^{
        [weakSelf activateItem:item];
    };
    row.didBeginSwipe = ^(JobsOCEditableListRowView *newRow) {
        JobsOCEditableListView *owner = weakSelf;
        if (owner.openRow != newRow) {
            [owner.openRow closeActionsAnimated:YES];
        }
        owner.openRow = newRow;
    };
}

- (UIView *)defaultContent:(JobsOCListItem *)item {
    UIListContentConfiguration *configuration = UIListContentConfiguration.subtitleCellConfiguration;
    configuration.text = item.title;
    configuration.secondaryText = item.subtitle;
    configuration.directionalLayoutMargins = NSDirectionalEdgeInsetsZero;
    configuration.image = [self.pinnedIDs containsObject:item.identifier] ? [UIImage systemImageNamed:@"pin.fill"] : nil;
    return [[UIListContentView alloc] initWithConfiguration:configuration];
}

- (UIView *)defaultCheckbox:(BOOL)checked {
    UIImageView *icon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:checked ? @"checkmark.square" : @"square"]];
    icon.contentMode = UIViewContentModeScaleAspectFit;
    icon.tintColor = checked ? UIColor.systemGreenColor : UIColor.secondaryLabelColor;
    return icon;
}

- (JobsOCListAction *)defaultDeleteAction {
    __weak typeof(self) weakSelf = self;
    return [[JobsOCListAction alloc] initWithTitle:self.model.localize(@"删除")
                                          image:[UIImage systemImageNamed:@"trash"]
                                          color:[UIColor colorWithRed:0.74 green:0.10 blue:0.17 alpha:1]
                                        perform:^(JobsOCListItem *item) {
        [weakSelf confirmItems:@[item]];
    }].byShowsTitle(NO);
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
    [self activateItem:self.tableSections[indexPath.section][indexPath.row]];
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [collectionView deselectItemAtIndexPath:indexPath animated:NO];
    [self activateItem:self.displayItems[indexPath.item]];
}

- (void)activateItem:(JobsOCListItem *)item {
    if (self.openRow.actionsVisible) {
        [self.openRow closeActionsAnimated:YES];
        self.openRow = nil;
        return;
    }
    if (!self.editingRows) {
        if (self.model.selection) {
            self.model.selection(item);
        }
        return;
    }
    if ([self.selectedIDs containsObject:item.identifier]) {
        [self.selectedIDs removeObject:item.identifier];
    } else {
        [self.selectedIDs addObject:item.identifier];
    }
    [self reloadPresentation];
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    [self.openRow closeActionsAnimated:YES];
    self.openRow = nil;
}

- (UIContextMenuConfiguration *)tableView:(UITableView *)tableView
    contextMenuConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath point:(CGPoint)point {
    return [self contextMenuForItem:self.tableSections[indexPath.section][indexPath.row]];
}

- (UIContextMenuConfiguration *)collectionView:(UICollectionView *)collectionView
    contextMenuConfigurationForItemsAtIndexPaths:(NSArray<NSIndexPath *> *)indexPaths point:(CGPoint)point {
    if (indexPaths.count != 1) {
        return nil;
    }
    return [self contextMenuForItem:self.displayItems[indexPaths.firstObject.item]];
}

- (UIContextMenuConfiguration *)contextMenuForItem:(JobsOCListItem *)item {
    if (!self.model.longPressEnabled || self.editingRows) {
        return nil;
    }
    BOOL pinned = [self.pinnedIDs containsObject:item.identifier];
    __weak typeof(self) weakSelf = self;
    return [JobsOCListCellContextMenuBuilder configurationWithIdentifier:item.identifier
                                                                  title:self.model.localize(pinned ? @"取消置顶" : @"置顶")
                                                                 pinned:pinned
                                                            deleteTitle:self.model.localize(@"删除")
                                                                  onPin:^{
        JobsOCEditableListView *owner = weakSelf;
        if (pinned) {
            [owner.pinnedIDs removeObject:item.identifier];
        } else {
            [owner.pinnedIDs addObject:item.identifier];
        }
        [owner reloadPresentation];
    } onDelete:^{
        [weakSelf confirmItems:@[item]];
    }];
}

@end
