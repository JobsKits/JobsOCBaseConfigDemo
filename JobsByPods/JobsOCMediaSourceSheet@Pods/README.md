# JobsOCMediaSourceSheet

## 🔥 <span id="前言">前言</span>

> 当前总行数：7（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

从可见的 UIKit 控制器调用 `presentFrom:libraryTitle:cameraTitle:cameraSubtitle:cancelTitle:selection:`。全宽深色面板从屏底出现，按「📷 拍摄」「从手机相册选择」「取消」分组呈现。

## 一、<span id="usage">面板转场、文案与测试</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

支持照片与视频的入口为拍摄行传入「照片或视频」副标题。只拍照片的入口可使用无副标题重载。

转场与 Swift 版对齐。全屏遮罩在原位淡入淡出，底部面板连同安全区独立滑动。进场 0.24 秒，退场 0.22 秒。启用系统「减少动态效果」时直接显示或关闭。

宿主提供当前语言的文案，在面板关闭后收到来源枚举。点遮罩和 VoiceOver 返回也会发送取消。宿主决定媒体权限、选择器和数据处理。「图文草稿编辑」、媒体九宫格编辑和头像伸缩示例共用这一面板。

`Stability` 测试入口为 `JobsOCMediaSourceSheet-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
