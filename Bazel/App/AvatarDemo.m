//
//  AvatarDemo.m
//  JobsOCBazel
//
//  Created by Jobs on 2026年12月27日，星期日.
//

#import <UIKit/UIKit.h>
#import "JobsAvatarInitials.h"

// UIKit 分别创建应用代理和场景代理。窗口、输入及预览只属于当前场景。
@interface JobsAvatarDemo : UIResponder <UIApplicationDelegate, UIWindowSceneDelegate>
@property(nonatomic, strong) UIWindow *window;
@property(nonatomic, strong) UIStackView *canvas;
@property(nonatomic, strong) UIStackView *content;
@property(nonatomic, strong) UIStackView *editor;
@property(nonatomic, strong) UIImageView *preview;
@property(nonatomic, strong) UILabel *heading;
@property(nonatomic, strong) UITextField *nameField;
@property(nonatomic, assign) CGFloat diameter;
@end

@implementation JobsAvatarDemo

- (void)scene:(UIScene *)scene
    willConnectToSession:(UISceneSession *)session
                 options:(UISceneConnectionOptions *)connectionOptions {
    if (![scene isKindOfClass:UIWindowScene.class]) {
        return;
    }
    self.window = [[UIWindow alloc] initWithWindowScene:(UIWindowScene *)scene];
    self.window.rootViewController = UIViewController.new;
    self.window.rootViewController.view = self.canvas;
    [self updateLayoutForKeyboard:CGRectZero];
    [self.window makeKeyAndVisible];

    [NSNotificationCenter.defaultCenter addObserver:self
                                          selector:@selector(keyboardChanged:)
                                              name:UIKeyboardWillChangeFrameNotification
                                            object:nil];
    [NSNotificationCenter.defaultCenter addObserver:self
                                          selector:@selector(localeChanged:)
                                              name:NSCurrentLocaleDidChangeNotification
                                            object:nil];
}

- (void)sceneDidDisconnect:(UIScene *)scene {
    [NSNotificationCenter.defaultCenter removeObserver:self];
    self.window = nil;
}

- (void)windowScene:(UIWindowScene *)windowScene
    didUpdateCoordinateSpace:(id<UICoordinateSpace>)previousCoordinateSpace
        interfaceOrientation:(UIInterfaceOrientation)previousInterfaceOrientation
             traitCollection:(UITraitCollection *)previousTraitCollection {
    [self updateLayoutForKeyboard:self.canvas.keyboardLayoutGuide.layoutFrame];
}

- (void)keyboardChanged:(NSNotification *)notification {
    CGRect screenRect = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGRect keyboard = [self.window convertRect:screenRect
                          fromCoordinateSpace:self.window.windowScene.screen.coordinateSpace];
    [self updateLayoutForKeyboard:keyboard];
}

- (void)updateLayoutForKeyboard:(CGRect)keyboard {
    CGRect bounds = self.window.bounds;
    CGRect overlap = CGRectIntersection(bounds, keyboard);
    CGFloat inset = CGRectGetMaxY(overlap) >= CGRectGetMaxY(bounds) ? CGRectGetHeight(overlap) : 0;
    CGFloat margin = MAX(20, (CGRectGetWidth(bounds) - 320) / 2);
    CGFloat height = CGRectGetHeight(bounds) - inset - self.window.safeAreaInsets.top;
    self.canvas.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(8, margin, inset + 8, margin);
    self.content.spacing = height < 310 ? 12 : 24;
    self.heading.hidden = height < 250;
    self.preview.hidden = height < 155;
    self.diameter = height < 310 ? 72 : 124;
    [self updateAvatar];
}

- (void)updateAvatar {
    NSString *name = self.nameField.text ?: @"";
    NSString *initial = [JobsAvatarInitials textForName:name];
    UIColor *color = [JobsAvatarInitials backgroundColorForName:name];
    CGFloat size = self.diameter;
    UIFont *font = [UIFont systemFontOfSize:size * 0.45 weight:UIFontWeightSemibold];
    UIFontDescriptor *rounded = [font.fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
    NSDictionary *attributes = @{
        NSFontAttributeName: rounded ? [UIFont fontWithDescriptor:rounded size:0] : font,
        NSForegroundColorAttributeName: UIColor.whiteColor
    };

    // 按单个组合字符的实际宽度居中，保留带肤色或连字的 Emoji。
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(size, size)];
    self.preview.image = [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
        [color setFill];
        [[UIBezierPath bezierPathWithOvalInRect:context.format.bounds] fill];
        CGSize text = [initial sizeWithAttributes:attributes];
        [initial drawAtPoint:CGPointMake((size - text.width) / 2, (size - text.height) / 2)
              withAttributes:attributes];
    }];
    self.preview.accessibilityLabel = initial;
}

- (void)localeChanged:(NSNotification *)notification {
    [self localizeEditor];
}

- (void)localizeEditor {
    NSDictionary *names = @{
        @"zh-Hans": @"姓名", @"zh-Hant": @"姓名", @"bo": @"མིང་",
        @"en": @"Name", @"ja": @"名前", @"fr": @"Nom", @"es": @"Nombre",
        @"de": @"Name", @"ru": @"Имя", @"ko": @"이름"
    };
    NSArray *supported = [names.allKeys sortedArrayUsingSelector:@selector(compare:)];
    NSArray *preferences = [NSLocale.preferredLanguages arrayByAddingObject:@"en"];
    NSString *language = [NSBundle preferredLocalizationsFromArray:supported
                                                   forPreferences:preferences].firstObject;
    NSString *title = names[language] ?: names[@"en"];
    UIColor *ink = [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *traits) {
        return [UIColor colorWithWhite:traits.userInterfaceStyle == UIUserInterfaceStyleDark ? 0.77 : 0.36
                                 alpha:1];
    }];
    self.nameField.attributedPlaceholder = [[NSAttributedString alloc] initWithString:title
                                                                          attributes:@{NSForegroundColorAttributeName: ink}];
    self.nameField.accessibilityLabel = title;
}

- (UIImageView *)preview {
    if (!_preview) {
        _preview = UIImageView.new;
        _preview.contentMode = UIViewContentModeCenter;
        _preview.isAccessibilityElement = YES;
        _preview.accessibilityIdentifier = @"avatarPreview";
    }
    return _preview;
}

- (UILabel *)heading {
    if (!_heading) {
        _heading = UILabel.new;
        _heading.text = @"JobsAvatarInitials";
        _heading.textAlignment = NSTextAlignmentCenter;
        _heading.textColor = UIColor.labelColor;
        _heading.font = [UIFont preferredFontForTextStyle:UIFontTextStyleHeadline];
        _heading.adjustsFontForContentSizeCategory = YES;
        _heading.adjustsFontSizeToFitWidth = YES;
        _heading.minimumScaleFactor = 0.5;
        _heading.accessibilityTraits = UIAccessibilityTraitHeader;
    }
    return _heading;
}

- (UITextField *)nameField {
    if (!_nameField) {
        _nameField = UITextField.new;
        _nameField.text = @"Jobs";
        _nameField.textAlignment = NSTextAlignmentCenter;
        _nameField.textColor = UIColor.labelColor;
        _nameField.font = [UIFont preferredFontForTextStyle:UIFontTextStyleBody];
        _nameField.adjustsFontForContentSizeCategory = YES;
        _nameField.autocorrectionType = UITextAutocorrectionTypeNo;
        _nameField.clearButtonMode = UITextFieldViewModeWhileEditing;
        _nameField.returnKeyType = UIReturnKeyDone;
        _nameField.accessibilityIdentifier = @"avatarName";
        [_nameField addTarget:self action:@selector(updateAvatar) forControlEvents:UIControlEventEditingChanged];
        [_nameField addTarget:_nameField action:@selector(resignFirstResponder) forControlEvents:UIControlEventEditingDidEndOnExit];
        [self localizeEditor];
    }
    return _nameField;
}

- (UIStackView *)editor {
    if (!_editor) {
        _editor = [[UIStackView alloc] initWithArrangedSubviews:@[self.nameField]];
        _editor.backgroundColor = UIColor.secondarySystemBackgroundColor;
        _editor.layer.cornerRadius = 14;
        _editor.layoutMarginsRelativeArrangement = YES;
        _editor.directionalLayoutMargins = NSDirectionalEdgeInsetsMake(14, 12, 14, 12);
        UITapGestureRecognizer *focus = [[UITapGestureRecognizer alloc] initWithTarget:self.nameField
                                                                                action:@selector(becomeFirstResponder)];
        focus.cancelsTouchesInView = NO;
        [_editor addGestureRecognizer:focus];
    }
    return _editor;
}

- (UIStackView *)content {
    if (!_content) {
        _content = [[UIStackView alloc] initWithArrangedSubviews:@[self.preview, self.heading, self.editor]];
        _content.axis = UILayoutConstraintAxisVertical;
    }
    return _content;
}

- (UIStackView *)canvas {
    if (!_canvas) {
        _canvas = [[UIStackView alloc] initWithArrangedSubviews:@[UILabel.new, self.content, UILabel.new]];
        _canvas.axis = UILayoutConstraintAxisVertical;
        _canvas.distribution = UIStackViewDistributionEqualSpacing;
        _canvas.layoutMarginsRelativeArrangement = YES;
        _canvas.backgroundColor = UIColor.systemBackgroundColor;
    }
    return _canvas;
}

@end

int main(int argc, char *argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass(JobsAvatarDemo.class));
    }
}
