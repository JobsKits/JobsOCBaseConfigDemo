# JobsOCMediaSourceSheet

## 🔥 <span id="前言">前言</span>

> 当前总行数：47（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**相册与拍摄选择面板**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCMediaSourceSheet/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

从当前页面底部弹出媒体来源选项，将拍摄、相册或取消结果返回给调用方。

**适用环境**　`JobsOCMediaSourceSheet 1.0.0` · `iOS 16.6 及以上`　[JobsOCMediaSourceSheet.podspec](./JobsOCMediaSourceSheet.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[Masonry](https://github.com/SnapKit/Masonry)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCMediaSourceSheet', :path => './JobsOCModules/JobsOCMediaSourceSheet@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCMediaSourceSheet
```

**调用示例**　从可见的 UIViewController 调用。面板只返回选择结果，宿主另行处理授权和媒体选择器。

```objc
#import <JobsOCMediaSourceSheet/JobsOCMediaSourceSheet.h>

[JobsOCMediaSourceSheetViewController presentFrom:self
                                      libraryTitle:@"相册"
                                       cameraTitle:@"拍摄"
                                       cancelTitle:@"取消"
                                         selection:^(JobsOCMediaSource source) {
    if (source == JobsOCMediaSourceCamera) {
        NSLog(@"已选择拍摄");
    }
}];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCMediaSourceSheet"]
  P --> A["JobsOCMediaSourceSheetViewController"]
  A --> B["选择来源并收起面板"]
  P -.-> D["Masonry"]
```

**关键流程图**

```mermaid
flowchart LR
  A["请求添加媒体"] --> B["JobsOCMediaSourceSheetViewController"] --> C["选择来源并收起面板"] --> D["回传来源枚举"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCMediaSourceSheet.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsOCMediaSourceSheet.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCMediaSourceSheet@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

从可见的 UIKit 控制器调用 `presentFrom:libraryTitle:cameraTitle:cameraSubtitle:cancelTitle:selection:`。全宽深色面板从屏底出现，按「📷 拍摄」「从手机相册选择」「取消」分组呈现。

## 一、<span id="usage">面板转场、文案与测试</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

支持照片与视频的入口为拍摄行传入「照片或视频」副标题。只拍照片的入口可使用无副标题重载。

转场与 Swift 版对齐。全屏遮罩在原位淡入淡出，底部面板连同安全区独立滑动。进场 0.24 秒，退场 0.22 秒。启用系统「减少动态效果」时直接显示或关闭。

宿主提供当前语言的文案，在面板关闭后收到来源枚举。点遮罩和 VoiceOver 返回也会发送取消。宿主决定媒体权限、选择器和数据处理。「图文草稿编辑」、媒体九宫格编辑和头像伸缩示例共用这一面板。

`Stability` 测试入口为 `JobsOCMediaSourceSheet-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
