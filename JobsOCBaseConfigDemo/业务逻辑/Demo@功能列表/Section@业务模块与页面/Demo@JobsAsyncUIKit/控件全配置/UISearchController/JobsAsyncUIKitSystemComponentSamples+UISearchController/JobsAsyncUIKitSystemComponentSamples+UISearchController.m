//
//  JobsAsyncUIKitSystemComponentSamples+UISearchController.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

#import "JobsAsyncUIKitSystemComponentSamples+UISearchController.h"

#if __has_include(<JobsAsyncUIKit/JobsAsyncUIKit.h>)
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>
#else
#import "JobsAsyncUIKit.h"
#endif

@implementation JobsAsyncUIKitSystemComponentSamples (UISearchController)

- (void)mountSearch {
    self.controller.definesPresentationContext = YES;
    UISearchController *search = [JobsAsyncUIKitControls searchControllerWithResults:nil];
    search.searchResultsUpdater = self;
    search.obscuresBackgroundDuringPresentation = NO;
    search.hidesNavigationBarDuringPresentation = NO;
    search.searchBar.placeholder = @"筛选水果";
    self.search = search;
    [self mount:search.searchBar height:56];
    [self showOutput:[self.fruits componentsJoinedByString:@" · "]];
}

- (NSArray<NSString *> *)fruits {
    return @[@"Apple", @"Apricot", @"Banana", @"Peach"];
}

- (void)updateSearchResultsForSearchController:(UISearchController *)searchController {
    NSString *query = searchController.searchBar.text;
    NSMutableArray<NSString *> *matches = [NSMutableArray array];
    for (NSString *fruit in self.fruits) {
        if (!query.length || [fruit localizedCaseInsensitiveContainsString:query]) {
            [matches addObject:fruit];
        }
    }
    [self showOutput:matches.count ? [matches componentsJoinedByString:@" · "] : @"没有匹配项目"];
}

@end
