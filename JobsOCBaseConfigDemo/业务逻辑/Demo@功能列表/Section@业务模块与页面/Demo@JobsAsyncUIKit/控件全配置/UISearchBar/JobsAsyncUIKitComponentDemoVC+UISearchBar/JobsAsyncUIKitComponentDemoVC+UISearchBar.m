//
//  JobsAsyncUIKitComponentDemoVC+UISearchBar.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitComponentDemoVC+UISearchBar.h"

@implementation JobsAsyncUIKitComponentDemoVC (UISearchBar)

- (void)showSearchBar {
    UISearchBar *search = [UISearchBar new];
    search.placeholder = @"搜索".jobsTr();
    search.searchBarStyle = UISearchBarStyleMinimal;
    search.showsCancelButton = YES;
    search.delegate = self;
    [self addSampleView:search height:56];
    self.sampleStatus.byText(@"搜索".jobsTr());
}

- (void)searchBar:(UISearchBar *)search textDidChange:(NSString *)text {
    self.sampleStatus.byText(text.length ? text : @"搜索".jobsTr());
}

- (void)searchBarCancelButtonClicked:(UISearchBar *)search {
    search.text = @"";
    [search resignFirstResponder];
    self.sampleStatus.byText(@"搜索".jobsTr());
}

@end
