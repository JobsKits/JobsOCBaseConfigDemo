//
//  JobsOCContactIndexDemoVC.m
//  JobsOCBaseConfigDemo
//
//  Created by Jobs on 2026年11月28日，星期六.
//

#import "JobsOCContactIndexDemoVC.h"

#import <JobsContactIndex/JobsContactIndex.h>

@interface JobsOCContactIndexDemoVC ()

Prop_strong() JobsIndexedContactsViewController *indexedContacts;

@end

@implementation JobsOCContactIndexDemoVC

- (JobsRetStrByVoidBlock)demoNavigationTitle {
    return ^NSString *{
        return @"联系人字母索引".jobsTr();
    };
}

- (jobsByVoidBlock)configureDemo {
    __weak typeof(self) weakSelf = self;
    return ^{
        [weakSelf installIndexedContacts];
    };
}

- (void)installIndexedContacts {
    self.parityScrollView.byRemove();
    self.indexedContacts = [[JobsIndexedContactsViewController alloc] initWithContacts:@[
        @"Alice", @"Alina", @"Bella", @"陈羽", @"Charles", @"David", @"Diana",
        @"Emma", @"Felix", @"顾宁", @"Grace", @"韩佳", @"Helen", @"Ian", @"Julia",
        @"Kevin", @"林间", @"Leo", @"Mia", @"Nora", @"Oliver", @"潘安", @"Priya",
        @"Quinn", @"Rita", @"Sam", @"Tina", @"Uma", @"Victor", @"王雪", @"William",
        @"Xavier", @"Yuki", @"郑彤", @"Zoe", @"10086", @"👩🏽‍💻 开发小组",
    ]];
    self.indexedContacts.contactSelectionHandler = ^(NSString *name) {
        name.toast();
    };
    [self addChildViewController:self.indexedContacts];
    self.indexedContacts.view.byAddTo(self.view, ^(MASConstraintMaker *make) {
        make.top.greaterThanOrEqualTo(self.view.mas_safeAreaLayoutGuideTop);
        make.top.equalTo(self.gk_navigationBar.mas_bottom).priorityHigh();
        make.leading.trailing.equalTo(self.view);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    });
    [self.indexedContacts didMoveToParentViewController:self];
}

@end
