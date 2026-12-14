//
//  JobsAsyncUIKitComponentDemoVC+SampleCollection.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+SampleCollection.h"

static NSString * const JobsAsyncUIKitSampleItem = @"JobsAsyncUIKitSampleItem";
static NSString * const JobsAsyncUIKitSampleHeader = @"JobsAsyncUIKitSampleHeader";

@implementation JobsAsyncUIKitComponentDemoVC (SampleCollection)

- (void)installSampleCollectionWithController:(BOOL)includeController {
    BOOL list = self.usesSampleListCell;
    BOOL hasHeader = self.showsSampleCollectionHeader;
    UICollectionViewLayout *layout;
    if (list) {
        UICollectionLayoutListConfiguration *configuration = [[UICollectionLayoutListConfiguration alloc] initWithAppearance:UICollectionLayoutListAppearanceInsetGrouped];
        layout = [UICollectionViewCompositionalLayout layoutWithListConfiguration:configuration];
    } else {
        UICollectionViewFlowLayout *flow = [UICollectionViewFlowLayout new];
        flow.itemSize = CGSizeMake(82, 76);
        flow.sectionInset = UIEdgeInsetsMake(12, 12, 12, 12);
        flow.minimumInteritemSpacing = 8;
        flow.minimumLineSpacing = 8;
        flow.headerReferenceSize = hasHeader ? CGSizeMake(1, 54) : CGSizeZero;
        layout = flow;
    }
    UICollectionViewController *controller = includeController
        ? [[UICollectionViewController alloc] initWithCollectionViewLayout:layout] : nil;
    UICollectionView *collection = controller ? controller.collectionView
        : [JobsAsyncUIKitControls collectionViewWithLayout:layout];
    collection
        .byDelegate(self)
        .byDataSource(self)
        .registerCollectionViewCellClass_(list ? UICollectionViewListCell.class : UICollectionViewCell.class,
                                         JobsAsyncUIKitSampleItem)
        .byRegisterSupplementaryView(UICollectionReusableView.class,
                                     UICollectionElementKindSectionHeader,
                                     JobsAsyncUIKitSampleHeader)
        .byBgColor(JobsSecondarySystemGroupedBackgroundColor)
        .byAccessibilityIdentifier(@"jobs.asyncUIKit.controls.collection.sample");
    self.sampleStatus.byText(@"选择一项".jobsTr());

    if (controller) {
        [self embedController:controller height:310];
    } else {
        [self addSampleView:collection height:310];
    }
}

- (NSInteger)collectionView:(UICollectionView *)collection numberOfItemsInSection:(NSInteger)section {
    return 15;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collection cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    UICollectionViewCell *cell = [collection dequeueReusableCellWithReuseIdentifier:JobsAsyncUIKitSampleItem forIndexPath:indexPath];
    BOOL list = [cell isKindOfClass:UICollectionViewListCell.class];
    UIListContentConfiguration *content = list ? [UIListContentConfiguration subtitleCellConfiguration]
        : [UIListContentConfiguration cellConfiguration];
    content.text = [NSString stringWithFormat:@"Item %02ld", (long)indexPath.item + 1];
    if (list) {
        content.secondaryText = @"UICollectionViewListCell";
        content.image = [UIImage systemImageNamed:@"list.bullet"];
    }
    UIBackgroundConfiguration *background = [UIBackgroundConfiguration clearConfiguration];
    background.backgroundColor = JobsTertiarySystemGroupedBackgroundColor;
    background.cornerRadius = 10;
    cell.backgroundConfiguration = background;
    cell.contentConfiguration = content;
    return cell;
}

- (UICollectionReusableView *)collectionView:(UICollectionView *)collection viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath {
    UICollectionReusableView *header = [collection dequeueReusableSupplementaryViewOfKind:kind
                                                                      withReuseIdentifier:JobsAsyncUIKitSampleHeader
                                                                             forIndexPath:indexPath];
    if (header.subviews.count == 0) {
        UILabel *title = [self sampleLabel:@"Section header"];
        title.addOn(header).byAdd(^(MASConstraintMaker *make) {
            make.leading.trailing.equalTo(header).inset(12);
            make.centerY.equalTo(header);
        });
    }
    return header;
}

- (void)collectionView:(UICollectionView *)collection didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    [collection deselectItemAtIndexPath:indexPath animated:YES];
    self.sampleStatus.byText([NSString stringWithFormat:@"Item %02ld", (long)indexPath.item + 1]);
}

@end
