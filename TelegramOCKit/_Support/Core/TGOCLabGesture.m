//
//  TGOCLabGesture.m
//  TelegramOCSupport
//
//  Created by Jobs on 2027年1月1日，星期五.
//

#import "TGOCLabGesture.h"

void TGOCGestures(UIView *canvas, NSInteger mode, NSString *kind) {
    TGOCLabGesture *gesture = [[TGOCLabGesture alloc] initWithFrame:canvas.bounds];
    gesture.mode = mode;
    gesture.kind = kind;
    [canvas addSubview:gesture];
    [gesture configure];
}

@implementation TGOCLabGesture

- (void)configure {
    CGFloat width = self.bounds.size.width;
    self.hint = TGOCPlace(self, self.kind, CGRectMake(8, 13, width - 16, 44), -1);
    self.marker = TGOCPlace(self, @"", CGRectMake(28, 74, width - 56, 84), self.mode);
    if ([self.kind isEqual:@"Tab"]) {
        UISegmentedControl *control = [[UISegmentedControl alloc] initWithItems:@[@"Chat", @"Calls", @"Profile"]];
        control.frame = CGRectMake(30, 90, width - 60, 48);
        control.selectedSegmentIndex = self.mode;
        [control addTarget:self action:@selector(tab:) forControlEvents:UIControlEventValueChanged];
        [self addSubview:control];
        self.marker.hidden = YES;
        [self tab:control];
    } else if ([self.kind isEqual:@"Touch"]) {
        UILongPressGestureRecognizer *recognizer = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(touch:)];
        recognizer.minimumPressDuration = self.mode * 0.25;
        [self addGestureRecognizer:recognizer];
        self.marker.text = [NSString stringWithFormat:@"☝︎   %.2f s", recognizer.minimumPressDuration];
    } else {
        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(pan:)];
        [self addGestureRecognizer:pan];
        if ([self.kind isEqual:@"Axis"]) {
            self.marker.text = @[@"↔", @"↕", @"⤢"][self.mode];
        } else {
            self.marker.text = [NSString stringWithFormat:@"%@   %ld pt", [self.kind isEqual:@"Reply"] ? @"←" : @"↓",
                                (long)(28 + self.mode * 16)];
        }
    }
}

- (void)tab:(UISegmentedControl *)control {
    self.hint.text = [control titleForSegmentAtIndex:control.selectedSegmentIndex];
}

- (void)touch:(UILongPressGestureRecognizer *)gesture {
    self.hint.text = gesture.state == UIGestureRecognizerStateBegan ? @"Touch ↓" : @"Touch ↑";
}

- (void)pan:(UIPanGestureRecognizer *)pan {
    CGPoint delta = [pan translationInView:self];
    BOOL axis = [self.kind isEqual:@"Axis"];
    BOOL reply = [self.kind isEqual:@"Reply"];
    CGFloat x = axis ? (self.mode == 1 ? 0 : delta.x) : (reply ? MIN(0, delta.x) : 0);
    CGFloat y = axis ? (self.mode == 0 ? 0 : delta.y) : (reply ? 0 : MAX(0, delta.y));
    BOOL activated = hypot(x, y) >= 28 + self.mode * 16;
    self.hint.text = [NSString stringWithFormat:@"%.0f, %.0f   %@", x, y, activated ? @"✓" : @"·"];
    self.marker.transform = CGAffineTransformMakeTranslation(x * 0.45, y * 0.45);
    if (pan.state == UIGestureRecognizerStateEnded || pan.state == UIGestureRecognizerStateCancelled) {
        [UIView animateWithDuration:0.2 animations:^{
            self.marker.transform = CGAffineTransformIdentity;
        }];
    }
}

@end
