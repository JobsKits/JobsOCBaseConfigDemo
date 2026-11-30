//
//  JobsOCListItem.h
//  JobsOCEditableList
//
//  Created by Jobs on 2026年11月29日，星期日.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsOCListItem : NSObject

@property (nonatomic, copy, readonly) NSString *identifier;
@property (nonatomic, copy, readonly) NSString *title;
@property (nonatomic, copy, readonly, nullable) NSString *subtitle;
@property (nonatomic, strong, readonly, nullable) id payload;

- (instancetype)initWithIdentifier:(NSString *)identifier
                             title:(NSString *)title
                          subtitle:(nullable NSString *)subtitle
                           payload:(nullable id)payload;

@end

NS_ASSUME_NONNULL_END
