//
//  JobsOCEditableListModel.m
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import "JobsOCEditableListModel.h"

@implementation JobsOCEditableListModel

- (instancetype)init {
    self = [super init];
    if (self) {
        _items = @[];
        _longPressEnabled = YES;
        _swipeEnabled = YES;
        _localize = ^NSString *(NSString *text) {
            return NSLocalizedString(text, nil);
        };
    }
    return self;
}

- (JobsOCEditableListModel *(^)(NSArray<JobsOCListItem *> *items))byItems {
    return ^JobsOCEditableListModel *(NSArray<JobsOCListItem *> *items) {
        self->_items = [items copy];
        return self;
    };
}

- (JobsOCEditableListModel *(^)(BOOL enabled))byLongPressEnabled {
    return ^JobsOCEditableListModel *(BOOL enabled) {
        self->_longPressEnabled = enabled;
        return self;
    };
}

- (JobsOCEditableListModel *(^)(BOOL enabled))bySwipeEnabled {
    return ^JobsOCEditableListModel *(BOOL enabled) {
        self->_swipeEnabled = enabled;
        return self;
    };
}

- (JobsOCEditableListModel *(^)(BOOL enabled))byHidesToolbarWhenEmpty {
    return ^JobsOCEditableListModel *(BOOL enabled) {
        self->_hidesToolbarWhenEmpty = enabled;
        return self;
    };
}

- (JobsOCEditableListModel *(^)(JobsOCListSectionTitle title))bySectionTitle {
    return ^JobsOCEditableListModel *(JobsOCListSectionTitle title) {
        self->_sectionTitle = [title copy];
        return self;
    };
}

- (JobsOCEditableListModel *(^)(JobsOCListRowBuilder builder))byRow {
    return ^JobsOCEditableListModel *(JobsOCListRowBuilder builder) {
        self->_rowBuilder = [builder copy];
        return self;
    };
}

- (JobsOCEditableListModel *(^)(JobsOCListCheckboxBuilder builder))byCheckbox {
    return ^JobsOCEditableListModel *(JobsOCListCheckboxBuilder builder) {
        self->_checkboxBuilder = [builder copy];
        return self;
    };
}

- (JobsOCEditableListModel *(^)(JobsOCListSwipeProvider provider))bySwipeActions {
    return ^JobsOCEditableListModel *(JobsOCListSwipeProvider provider) {
        self->_swipeProvider = [provider copy];
        return self;
    };
}

- (JobsOCEditableListModel *(^)(JobsOCListSelection selection))bySelection {
    return ^JobsOCEditableListModel *(JobsOCListSelection selection) {
        self->_selection = [selection copy];
        return self;
    };
}

- (JobsOCEditableListModel *(^)(JobsOCListDeletion deletion))byDeletion {
    return ^JobsOCEditableListModel *(JobsOCListDeletion deletion) {
        self->_deletion = [deletion copy];
        return self;
    };
}

- (JobsOCEditableListModel *(^)(JobsOCListLocalizer localize))byLocalize {
    return ^JobsOCEditableListModel *(JobsOCListLocalizer localize) {
        self->_localize = [localize copy];
        return self;
    };
}

@end
