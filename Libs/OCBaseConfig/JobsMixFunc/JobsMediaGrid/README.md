# JobsMediaGrid · Objective-C

## 🔥 <span id="前言">前言</span>

> 当前总行数：13（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

三列方形媒体格最多接收九项。`JobsOCMediaItem` 可接收本地静态图、GIF 等动图数据及视频 URL。

## 一、<span id="actions">预览与编辑</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

非编辑状态按数组顺序紧凑铺排，点按或长按任一资源进入同一全屏黑底预览。左右划切换，底部圆点指示进度。图片支持捏合和双击放大，视频默认静音。图片恢复到基准缩放后，可向上或向下拖动关闭预览。

两种模式下长按已有资源格都触发一次强触感反馈。打开 `editing` 后出现描边加号格，打开共用的底部资源来源面板，依次显示「📷 拍摄」「从手机相册选择」和独立的「取消」。资源按相册选择顺序追加。编辑时长按资源格触发错开相位的左右轻晃。原地松开进入浏览，移动后可换位或放到带垃圾桶图标的底部红区删除。删除后其余格子带动画向前补齐，加号始终排在末尾，满九项时隐藏。结束拖动或退出编辑会停止晃动，系统启用减少动态效果时省略晃动和移位动画。使用 `onItemsChanged` 接收编辑结果。长按、浏览拖退和双击放大均复用现有 UIView 手势封装。

## 二、<span id="usage">布局、权限与接入</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`JobsOCMediaGridView` 按宽度与行数计算自身高度，可以放进 Masonry 定宽容器或竖向 `UIStackView`。可传入弱引用的 `presenter` 或让控件自动寻找宿主控制器。相机依赖宿主的 `NSCameraUsageDescription`，录制带声视频时也需要 `NSMicrophoneUsageDescription`。相册使用系统选取器，视频选取后为当前媒体项保留临时副本。持久保存媒体时由宿主接管存储。

```objc
#import "JobsMediaGrid.h"

JobsOCMediaGridView *grid = [[JobsOCMediaGridView alloc] initWithFrame:CGRectZero];
grid.presenter = self;
grid.items = @[[JobsOCMediaItem imageAtURL:photoURL kind:JobsOCMediaKindImage],
               [JobsOCMediaItem videoAtURL:videoURL]];
grid.editing = YES;
```

## 三、<span id="demos">示例与测试</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

在「基础功能与导航容器 → 九宫格」中选择 UIKit 示例。默认资源复用随包 JPEG、GIF 和 MP4。Stability 覆盖容量、添加格推进、编辑权限、重排、删除后补位与批量追加、全屏初始索引。

组件直接编入主 Target。测试位于宿主 `JobsOCBaseConfigDemoTests` 的 `Tests/ComponentStability`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
