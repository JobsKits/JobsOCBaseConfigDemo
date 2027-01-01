//
//  LabDetail.m
//  TelegramOCKitDemo
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "LabDetail.h"

UIViewController *Detail(NSDictionary *entry) {
    LabDetail *detail = [LabDetail new];
    detail.entry = entry;
    return detail;
}

@implementation LabDetail {
    UIScrollView *_scroll;
    UIView *_preview;
    UISegmentedControl *_mode;
    CGFloat _y;
    CGFloat _width;
    NSInteger _selection;
    BOOL _exampleOpen;
    BOOL _filesOpen;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.systemGroupedBackgroundColor;
    _scroll = [[UIScrollView alloc] initWithFrame:CGRectZero];
    _scroll.alwaysBounceVertical = YES;
    _scroll.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    _scroll.accessibilityIdentifier = @"Lab.Detail";
    [self.view addSubview:_scroll];
    self.navigationItem.title = self.entry[@"name"];
    self.navigationItem.backButtonDisplayMode = UINavigationItemBackButtonDisplayModeMinimal;
    for (NSString *name in @[@"LabLocale", UIContentSizeCategoryDidChangeNotification, NSCurrentLocaleDidChangeNotification]) {
        [NSNotificationCenter.defaultCenter addObserver:self selector:@selector(rebuild) name:name object:nil];
    }
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect area = self.view.safeAreaLayoutGuide.layoutFrame;
    CGFloat width = MIN(820, area.size.width);
    _scroll.frame = CGRectMake(CGRectGetMidX(area) - width * 0.5, area.origin.y, width, area.size.height);
    if (_width != width - 40 && width > 72) {
        _width = width - 40;
        [self rebuild];
    }
}

- (void)addText:(NSString *)text size:(CGFloat)size style:(NSInteger)style {
    if (!text.length) {
        return;
    }
    UILabel *label = TGOCLabel(text, size, style != 0);
    if (style == 2) {
        label.font = [UIFontMetrics.defaultMetrics scaledFontForFont:[UIFont monospacedSystemFontOfSize:size weight:UIFontWeightRegular]];
        label.textColor = TGOCInk();
    }
    label.lineBreakMode = NSLineBreakByCharWrapping;
    CGFloat height = ceil([label sizeThatFits:CGSizeMake(_width, CGFLOAT_MAX)].height);
    label.frame = CGRectMake(20, _y, _width, height);
    [_scroll addSubview:label];
    _y += height + 9;
}

- (void)section:(LabText)key {
    _y += 15;
    [self addText:L(key) size:18 style:1];
}

- (void)button:(NSString *)text symbol:(NSString *)symbol callback:(void (^)(LabDetail *owner))block {
    __weak LabDetail *owner = self;
    UIAction *action = [UIAction actionWithTitle:text image:[UIImage systemImageNamed:symbol] identifier:nil handler:^(UIAction *item) {
        if (owner) {
            block(owner);
        }
    }];
    UIButtonConfiguration *config = UIButtonConfiguration.plainButtonConfiguration;
    config.imagePadding = 9;
    config.titleLineBreakMode = NSLineBreakByTruncatingMiddle;
    config.background.backgroundColor = UIColor.secondarySystemGroupedBackgroundColor;
    config.background.cornerRadius = 12;
    UIButton *button = [UIButton buttonWithConfiguration:config primaryAction:action];
    button.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeading;
    button.frame = CGRectMake(20, _y, _width, 48);
    button.accessibilityLabel = text;
    [_scroll addSubview:button];
    _y += 54;
}

- (void)addLinks:(NSArray *)names title:(LabText)title {
    NSMutableArray *entries = [NSMutableArray array];
    for (NSString *term in names) {
        NSDictionary *entry = Components()[term];
        if (entry) {
            [entries addObject:entry];
        }
    }
    [self section:title];
    if (!entries.count) {
        [self addText:names.count ? [names componentsJoinedByString:@"  ·  "] : @"—" size:15 style:0];
    } else if (entries.count > 5) {
        NSString *heading = [NSString stringWithFormat:@"%@  (%lu)", L(title), (unsigned long)entries.count];
        [self button:heading symbol:@"list.bullet" callback:^(LabDetail *owner) {
            [owner.navigationController pushViewController:Home(entries, heading) animated:YES];
        }];
    } else {
        for (NSDictionary *entry in entries) {
            [self button:entry[@"name"] symbol:@"arrow.turn.down.right" callback:^(LabDetail *owner) {
                [owner.navigationController pushViewController:Detail(entry) animated:YES];
            }];
        }
    }
}

- (void)changed:(UISegmentedControl *)sender {
    _selection = sender.selectedSegmentIndex;
    [self displayCase];
}

- (void)displayCase {
    for (UIView *child in _preview.subviews.copy) {
        [child removeFromSuperview];
    }
    Render(_preview, self.entry[@"name"], _selection);
    if (!UIAccessibilityIsReduceMotionEnabled()) {
        [UIView transitionWithView:_preview duration:0.18 options:UIViewAnimationOptionTransitionCrossDissolve
                       animations:nil completion:nil];
    }
}

- (void)rebuild {
    if (_width < 1) {
        return;
    }
    CGPoint offset = _scroll.contentOffset;
    for (UIView *child in _scroll.subviews.copy) {
        if ([child isKindOfClass:UILabel.class] || [child isKindOfClass:UIControl.class] || child == _preview) {
            [child removeFromSuperview];
        }
    }
    _y = 14;
    NSDictionary *entry = self.entry;
    NSString *name = entry[@"name"];
    [self addText:[NSString stringWithFormat:@"%@    /    %@", entry[@"group"], entry[@"status"]] size:13 style:0];
    [self addText:name size:26 style:1];
    [self addText:entry[@"summary"] size:16 style:0];
    NSString *kind = DemoKind(name);
    if (kind) {
        [self section:Example];
        [self addText:kind size:14 style:0];
        NSArray *labels = [name isEqual:@"ComponentFlow"] ? @[@"↔", @"↕", @"▣"] : @[@"A", @"B", @"C"];
        _mode = [[UISegmentedControl alloc] initWithItems:labels];
        _mode.selectedSegmentIndex = _selection;
        _mode.frame = CGRectMake(20, _y, _width, 36);
        _mode.accessibilityIdentifier = @"Lab.Cases";
        [_mode addTarget:self action:@selector(changed:) forControlEvents:UIControlEventValueChanged];
        [_scroll addSubview:_mode];
        _y += 46;
        _preview = [[UIView alloc] initWithFrame:CGRectMake(20, _y, _width, 202)];
        _preview.backgroundColor = UIColor.secondarySystemGroupedBackgroundColor;
        _preview.accessibilityIdentifier = @"Lab.Preview";
        _preview.layer.cornerRadius = 18;
        _preview.clipsToBounds = YES;
        [_scroll addSubview:_preview];
        _y += 212;
        [self displayCase];
        [self button:[NSString stringWithFormat:@"%@   ·   %@Demo.m", L(Code), name]
              symbol:_exampleOpen ? @"chevron.up" : @"chevron.down"
            callback:^(LabDetail *owner) {
            owner->_exampleOpen = !owner->_exampleOpen;
            [owner rebuild];
        }];
        if (_exampleOpen) {
            [self addText:DemoSource(name) size:13 style:2];
        }
    }
    [self section:Mechanism];
    [self addText:entry[@"mechanism"] size:16 style:0];
    [self section:Review];
    [self addText:entry[@"review"] size:16 style:0];
    [self section:Structure];
    [self addText:entry[@"label"] size:13 style:2];
    [self addText:entry[@"source"] size:13 style:2];
    NSArray *files = entry[@"files"];
    if (files.count) {
        [self button:[NSString stringWithFormat:@"%lu   ·   %@", (unsigned long)files.count, entry[@"path"]]
              symbol:_filesOpen ? @"folder.fill" : @"folder"
            callback:^(LabDetail *owner) {
            owner->_filesOpen = !owner->_filesOpen;
            [owner rebuild];
        }];
        if (_filesOpen) {
            [self addText:[files componentsJoinedByString:@"\n"] size:12 style:2];
        }
    }
    [self addLinks:entry[@"deps"] title:Depends];
    [self addLinks:entry[@"uses"] title:UsedBy];
    if ([entry[@"outside"] count]) {
        [self section:External];
        [self addText:[entry[@"outside"] componentsJoinedByString:@"\n"] size:14 style:2];
    }
    if ([entry[@"sample"] length]) {
        [self section:File];
        [self addText:entry[@"sample"] size:13 style:2];
    }
    [self button:L(Source) symbol:@"arrow.up.right.square" callback:^(LabDetail *owner) {
        NSURL *url = [NSURL URLWithString:entry[@"link"]];
        if ([url.host isEqual:@"github.com"] && [url.scheme isEqual:@"https"]) {
            [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil];
        }
    }];
    _scroll.contentSize = CGSizeMake(_width + 40, _y + 24);
    offset.y = MIN(MAX(0, _scroll.contentSize.height - _scroll.bounds.size.height), MAX(0, offset.y));
    _scroll.contentOffset = offset;
}

@end
