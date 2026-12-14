//
//  JobsAsyncUIKitComponentDemoVC+SampleTable.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+SampleTable.h"

static NSString * const JobsAsyncUIKitSampleRow = @"JobsAsyncUIKitSampleRow";
static NSString * const JobsAsyncUIKitSampleHeader = @"JobsAsyncUIKitSampleHeader";

@implementation JobsAsyncUIKitComponentDemoVC (SampleTable)

- (UITableView *)installSampleTableWithController:(BOOL)includeController {
    UITableViewController *controller = includeController
        ? [[UITableViewController alloc] initWithStyle:UITableViewStyleInsetGrouped] : nil;
    UITableView *table = controller ? controller.tableView : [JobsAsyncUIKitControls tableViewWithStyle:UITableViewStyleInsetGrouped];
    table
        .byDelegate(self)
        .byDataSource(self)
        .byRowHeight(UITableViewAutomaticDimension)
        .byEstimatedRowHeight(64)
        .byRegisterHeaderFooterOnID(UITableViewHeaderFooterView.class, JobsAsyncUIKitSampleHeader)
        .byContentInsetAdjustmentBehavior(UIScrollViewContentInsetAdjustmentNever)
        .byAccessibilityIdentifier(@"jobs.asyncUIKit.controls.table.sample");

    self.sampleStatus.byText(@"选择一项".jobsTr());

    if (controller) {
        [self embedController:controller height:310];
    } else {
        [self addSampleView:table height:310];
    }
    return table;
}

- (NSInteger)tableView:(UITableView *)table numberOfRowsInSection:(NSInteger)section {
    return self.sampleRowCount > 0 ? self.sampleRowCount : 9;
}

- (UITableViewCell *)tableView:(UITableView *)table cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [table dequeueReusableCellWithIdentifier:JobsAsyncUIKitSampleRow];
    if (!cell) {
        cell = [JobsAsyncUIKitControls tableCellWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:JobsAsyncUIKitSampleRow];
    }
    UIListContentConfiguration *content = [UIListContentConfiguration subtitleCellConfiguration];
    content.text = [NSString stringWithFormat:@"Row %02ld", (long)indexPath.row + 1];
    content.secondaryText = self.showsSampleCellDetails ? @"UIListContentConfiguration" : nil;
    content.textProperties.numberOfLines = 0;
    content.secondaryTextProperties.numberOfLines = 0;
    content.secondaryTextProperties.color = [JobsLabelColor colorWithAlphaComponent:0.68];
    content.secondaryTextProperties.lineBreakMode = NSLineBreakByCharWrapping;
    content.textToSecondaryTextVerticalPadding = 3;
    content.image = [UIImage systemImageNamed:indexPath.row == 0 ? @"star" : @"circle"];
    return cell
        .byContentConfiguration(content)
        .byAccessoryType(self.showsSampleCellDetails ? UITableViewCellAccessoryDetailButton : UITableViewCellAccessoryNone);
}

- (UIView *)tableView:(UITableView *)table viewForHeaderInSection:(NSInteger)section {
    if (!self.showsSampleTableHeader) {
        return nil;
    }
    UITableViewHeaderFooterView *header = [table dequeueReusableHeaderFooterViewWithIdentifier:JobsAsyncUIKitSampleHeader];
    UIListContentConfiguration *content = [UIListContentConfiguration cellConfiguration];
    content.text = @"Section header";
    content.image = [UIImage systemImageNamed:@"list.bullet"];
    header.contentConfiguration = content;
    return header;
}

- (void)tableView:(UITableView *)table didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [table deselectRowAtIndexPath:indexPath animated:YES];
    self.sampleStatus.byText([NSString stringWithFormat:@"Row %02ld", (long)indexPath.row + 1]);
}

@end
