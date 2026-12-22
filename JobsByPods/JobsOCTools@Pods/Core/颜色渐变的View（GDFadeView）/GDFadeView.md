# GDFadeView

## 🔥 <span id="前言">前言</span>

> 当前总行数：10（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

```objective-c
self.addSubview(jobsMakeGDFadeView(^(__kindof GDFadeView * _Nullable view) {
    view.frame = CGRectMake(0, 0, JobsMainScreen_WIDTH(), 40);
    view.text = @"伟易博".tr;
    view.foreColor = JobsRedColor;
    view.backColor = JobsGrayColor;
    view.font = UIFontWeightRegularSize(JobsWidth(39));
    view.alignment = NSTextAlignmentCenter;
    view.center = CGPointMake(JobsMainScreen_WIDTH()/2, 64+100);
}).iPhoneFadeWithDuration(2));
```

