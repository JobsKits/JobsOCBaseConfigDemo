# `JobsAppDoor`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、Pod 定位](#jobs-toc-heading-2)
- [二、默认注册规则](#jobs-toc-heading-3)
- [三、引用与基础用法](#jobs-toc-heading-4)
- [四、可选手机绑定](#jobs-toc-heading-5)
- [五、图形验证码组合](#jobs-toc-heading-6)
- [六、背景配置](#jobs-toc-heading-7)
- [七、第一套面板的视觉规则](#jobs-toc-heading-8)
- [八、第二套卡片视觉规则](#jobs-toc-heading-9)
- [九、目录边界](#jobs-toc-heading-10)
- [十、验证方式](#jobs-toc-heading-11)
- [十一、明暗主题契约](#jobs-toc-heading-12)
- [十二、架构脉络与关键设计](#jobs-toc-heading-13)
  - [12.1、设计目的与职责划分](#jobs-toc-heading-14)
  - [12.2、运行脉络](#jobs-toc-heading-15)
  - [12.3、关键设计与边界](#jobs-toc-heading-16)
  - [12.4、阅读与重建顺序](#jobs-toc-heading-17)
- [十三、目录计数与安装边界](#jobs-toc-heading-18)
- [十四、本轮单元验证](#jobs-toc-heading-19)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：171（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**登录与注册模板**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAppDoor/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

以同一套配置切换登录、注册和密码找回界面，按需加入手机号或图形验证码。

**适用环境**　`JobsAppDoor 1.0.0` · `iOS 12.0 及以上`　[JobsAppDoor.podspec](./JobsAppDoor.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[Masonry](https://github.com/SnapKit/Masonry)、[ReactiveObjC](https://github.com/ReactiveCocoa/ReactiveObjC)、[ZFPlayer](https://github.com/renzifeng/ZFPlayer)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsModel](../JobsModel@Pods/.官网/index.html)、[JobsModelDSL](../JobsModelDSL@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)、[UIBaseTextFieldDSL](../UIBaseTextFieldDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsCountdownBtn](../JobsCountdownBtn@Pods/.官网/index.html)、[JobsOCGraphicCaptcha](../JobsOCGraphicCaptcha@Pods/.官网/index.html)、[JobsOCKeyboardMgr](../JobsOCKeyboardMgr@Pods/.官网/index.html)、[JobsByOCPods](../JobsByOCPods@Pods/.官网/index.html)、[JobsOCTools](../JobsOCTools@Pods/.官网/index.html)、[JobsHotLabel](../JobsHotLabel@Pods/.官网/index.html)、[JobsDeviceInfo](../JobsDeviceInfo@Pods/.官网/index.html)、[JobsOCProtocols](../JobsOCProtocols@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)、[JobsOCCountryCodeCtrl](../JobsOCCountryCodeCtrl@Pods/.官网/index.html)、[JobsFuseAnimation](../JobsFuseAnimation@Pods/.官网/index.html)、[ZFPlayerExtra](../ZFPlayerExtra@Pods/.官网/index.html)、[XYColorOC](https://github.com/RayJiang16/XYColor)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsAppDoor', :path => './JobsOCModules/JobsAppDoor@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsAppDoor
```

**调用示例**　示例从导航栈中的控制器打开默认风格。短信下发和身份验证仍需对接业务服务。

```objc
#import <JobsAppDoor/JobsAppDoor.h>

JobsAppDoorConfig *config = JobsAppDoorConfig.defaultConfig();
config.registerConfig.showsMobileBinding = YES;
JobsAppDoorVC *page = [[JobsAppDoorVC alloc] initWithConfiguration:config];
[self.navigationController pushViewController:page animated:YES];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsAppDoor"]
  P --> A["JobsAppDoorConfig"]
  A --> B["JobsAppDoorVC 组装表单"]
  P -.-> D["Masonry · ReactiveObjC 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["注册选项"] --> B["JobsAppDoorConfig"] --> C["JobsAppDoorVC 组装表单"] --> D["展示认证页面"]
```

**数据库与版本**　登录表单展示和输入保留在页面中，账号及登录凭据的存储由宿主负责，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsAppDoor.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsAppDoor.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsAppDoor@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsAppDoor` 将 `JobsAppDoorVC` 和 `JobsAppDoorVC_Style2` 两套注册、登录、忘记密码模板收口为独立 Pod。外部只需选择页面风格并传入 `JobsAppDoorConfig`，不再直接组装内部视图。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsAppDoor` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `iOS 12.0` |
| 入口 | `JobsAppDoor.h` |
| 页面模板 | `JobsAppDoorVC`、`JobsAppDoorVC_Style2` |

两套模板都是全屏认证页面，默认不安装系统或 GK 导航栏，也不显示导航标题和左上角返回按钮。

Swift Package 构建通过模块资源包加载认证图片、Asset Catalog 和背景视频。CocoaPods 构建继续使用 `JobsAppDoorResources.bundle`。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、默认注册规则 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsAppDoorConfig.defaultConfig` 只展示注册的三个基础字段：

1. 用户名。
2. 密码。
3. 二次确认密码。

手机号绑定与短信验证码、图形验证码都是可选能力，分别由 `showsMobileBinding` 和 `showsGraphicCaptcha` 控制。两套页面使用同一份配置语义，只保留动效和布局差异。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、引用与基础用法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsAppDoor/JobsAppDoor.h>)
#import <JobsAppDoor/JobsAppDoor.h>
#else
#import "JobsAppDoor.h"
#endif
```

第一套面板切换风格，使用默认基础注册表单：

```objc
JobsAppDoorConfig *config = JobsAppDoorConfig.defaultConfig();
JobsAppDoorVC *vc = [[JobsAppDoorVC alloc] initWithConfiguration:config];
```

第二套卡片横滑风格，开启手机绑定和图形验证码：

```objc
JobsAppDoorConfig *config = JobsAppDoorConfig.fullConfig();
JobsAppDoorVC_Style2 *vc = [[JobsAppDoorVC_Style2 alloc] initWithConfiguration:config];
```

也可继续使用项目统一的 `requestParams`。控制器会识别 `JobsAppDoorConfig`，同时保留旧版 `JobsAppDoorBgType` 数值参数的兼容解析。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、可选手机绑定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
JobsAppDoorConfig *config = JobsAppDoorConfig.defaultConfig();
config.registerConfig.showsMobileBinding = YES;
```

开启后会同时加入手机号与短信验证码两个字段，并自动重算注册容器高度和位置。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、图形验证码组合 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

认证模块将大写和小写字母统一视为“英文”一类。每个已选字符组都保证至少出现一次。

| 组合 | 工厂配置 |
| ---- | ---- |
| 数字 + 英文（含大小写） | `numberAndEnglishConfig` |
| 数字 + 中文 | `numberAndChineseConfig` |
| 英文（含大小写）+ 中文 | `englishAndChineseConfig` |
| 数字 + 英文（含大小写）+ 中文 | `allCharactersConfig` |

```objc
JobsAppDoorConfig *config = JobsAppDoorConfig.defaultConfig();
config.registerConfig.showsGraphicCaptcha = YES;
config.registerConfig.graphicCaptchaConfig = JobsAppDoorGraphicCaptchaConfig.numberAndEnglishConfig();
```

验证码长度和大小写校验策略可继续细化：

```objc
config.registerConfig.graphicCaptchaConfig.length = 6;
config.registerConfig.graphicCaptchaConfig.caseSensitive = YES;
```

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、背景配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `backgroundType`：选择图片或视频背景。
- `backgroundImageName`：图片资源名。
- `notchVideoResourceName`：刘海屏视频资源名。
- `compactVideoResourceName`：非刘海屏视频资源名。
- AppDoor-1、AppDoor-2 使用视频背景时，App 进入后台立即暂停播放；回到前台后，只恢复本次由后台切换自动暂停且仍处于可见窗口中的页面。
- 两套样式的右上角音量面板在点击面板和音量按钮以外的位置时收起；同一次触摸仍交给原输入框或按钮处理，不需要再点一次。
- 真机面板使用 [**MPVolumeView**](https://developer.apple.com/documentation/mediaplayer/mpvolumeview) 调整系统媒体音量，播放器保持未静音和 `1.0` 局部音量；硬件音量键造成的 `AVAudioSession.outputVolume` 变化会刷新百分比。模拟器使用自定义滑条调整播放器局部音量；Apple 明确说明模拟器不支持通过 MPVolumeView 改系统音量，侧边音量键是否影响宿主输出还需按当前模拟器环境实测，不能把模拟器滑条百分比等同于系统音量。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、第一套面板的视觉规则 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 输入框采用静态占位符；聚焦后由系统隐藏，不再叠加旧悬浮标签。
- 占位符与真实输入文字保持相同字号，颜色比真实文字更暗，避免两种状态混淆。
- 切换到注册态或键盘出现时隐藏 Logo；返回登录态且键盘收起后恢复。
- 登录态 Logo 使用 `150pt × 50pt` 横向比例；“记住我 / 忘记密码”按输入框中心线分栏，字号与 AppDoor-2 对齐为 `12pt`，图标使用 `14pt`，并强制单行显示。
- 登录 / 注册切换侧栏与提交按钮使用 `UIFontWeightSemiboldSize(JobsWidth(18))`，标题为 `JobsWidth(22)`；“返回首页”保留 `UIFontWeightSemiboldSize(JobsWidth(15))`。字体同时写入 `UIButtonConfiguration` 兼容入口和标题标签，避免 iOS 16+ 回退成系统默认字体。注册输入框使用 `12pt` 纵向间距整体上提，提交按钮与最后一个输入框保留 `16pt` 间距，避免贴近面板底部。
- 手机号国旗与区号以不换行空格 `U+00A0` 连接并固定单行显示，使用紧凑 `12pt` 字号；首次显示和国家选择回写均保持同行。注册提交按钮与上方输入框使用相同宽高和水平中线。
- “获取验证码”按钮默认宽度收紧为 `82pt`，标题使用 `10pt` 单行自适应；倒计时文案居中显示本地化的剩余时间。AppDoor-1 通过手机号 `rac_textSignal` 单向驱动按钮状态，手机号为空或倒计时执行中时禁用；组件点击同样使用 RAC 信号，启用后触发验证码回调和倒计时。AppDoor-2 当前不监控手机号，按钮保持可点击。
- “返回首页”固定跟在登录 / 注册提交按钮下方，不按切换前的面板高度缓存位置。
- “返回首页”从按钮当前可见标题和普通态标题中兼容识别动作，再调用控制器统一返回链；页面需要通过 `push` / `present` 进入，若业务把认证页直接设为根控制器，则必须由宿主提供首页替换逻辑，因为根控制器本身没有可返回目标。
- AppDoor-1、AppDoor-2 及共用忘记密码页的“在线客服”按钮统一使用同一枚耳麦客服头像前景图、双行文案和紧凑字号。
- 忘记密码页的密码输入框先完成明文 / 密文按钮挂载与内部文本信号初始化，再绑定外部密码一致性校验回调；初始渲染不得在懒加载属性赋值前触发校验，避免 getter 同步重入和约束引擎崩溃。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、第二套卡片视觉规则 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

第二套卡片横滑风格遵守以下页面级规则：

- 页面不创建或展示系统 / GK 导航栏，不保留导航标题和返回按钮；Logo 只服务初始登录卡片，切到注册或忘记密码卡片时立即隐藏，音量入口仍作为背景视频的独立悬浮控件存在。
- 登录态 Logo 使用 `82pt × 82pt` 正方形容器和等比缩放，禁止把正方形原图横向拉伸；用户名、密码、确认密码、短信验证码和图形验证码的占位文字与真实输入起点统一前移。手机号继续使用独立的国旗 / 区号复合布局，号码占位文字、光标与真实输入使用 `4pt` 内部起点，缩短和 `+86` 之间的空白。
- 登录卡片保留“返回首页”；注册卡片的提交按钮上移，并在其下方提供同样的“返回首页”。
- 注册卡片按字段数使用 `12pt` 纵向间距动态计算高度；登录 / 注册切换侧栏与提交按钮使用 `18pt` 半粗体，标题使用 `22pt` 半粗体，输入文字与占位符保持原有紧凑字号。国旗与区号复用公共输入件的不换行空格和单行规则，完整六字段表单也不再被上下边缘挤压。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">九、目录边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsAppDoor@Pods/
├── JobsAppDoor.h
├── JobsAppDoor.podspec
├── Core/  # 公开入口与核心实现，60 个文件
│   ├── 登录注册模块公共件/
│   ├── JobsAppDoorStyle1/
│   └── JobsAppDoorStyle2/
├── Resource/  # 非代码资源，99 个文件
│   ├── AppDoor.xcassets
│   ├── Images/
│   └── Videos/
├── LICENSE
└── README.md
```

- `Core/登录注册模块公共件`：两套认证页面共用的资源访问、基础内容视图、忘记密码页、Logo、输入组件和配置模型。
- `Core/JobsAppDoorStyle1`：第一套面板变形动效和页面编排。
- `Core/JobsAppDoorStyle2`：第二套登录、注册卡片横滑实现。
- `Resource`：认证页面内部使用的图片和视频资源；Podspec 通过 `Resource` 分组映射真实目录，并由 `JobsAppDoorResource` 从 `JobsAppDoorResources.bundle` 统一读取，业务工程不需要再单独复制这批素材。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">十、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 分别进入 AppDoor-1 和 AppDoor-2，点击“忘记密码”，确认页面首帧不崩溃；连续输入、删除两次密码，确认“确认”按钮仅在内容相同且非空时启用。
- 分别检查登录 / 注册字号与国家切换后的国旗区号同行；展开音量面板后点击输入框和切换按钮，确认面板收起且原动作同时生效。模拟器检查局部滑条数值和可听音量，真机另验原生媒体音量及硬件音量键；二者的验证结果分别记录。

```shell
ruby -c JobsAppDoor.podspec
pod install --no-repo-update
xcodebuild -workspace 项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcworkspace -scheme JobsAppDoor -sdk iphonesimulator build
```

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">十一、明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsSystemBackgroundColor` / `JobsSecondarySystemBackgroundColor`，正文、说明和占位文字使用 `JobsLabelColor` / `JobsSecondaryLabelColor` / `JobsPlaceholderTextColor`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer`、CoreText 或自绘上下文时，需要在主题通知或 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">十二、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">12.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

将登录、注册、忘记密码及公共输入件分层，Style1 采用侧栏/面板切换，Style2 采用独立卡片横滑。公共层提供配置、资源与输入组件，验证码、倒计时、键盘和国家代码由独立 Pod 组合。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">12.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择样式并注入配置 → 构建登录/注册输入内容 → 用户切换页面状态 → 校验并回调业务 → 根据结果更新界面。

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
flowchart LR
    A["配置与公共表单"] --> B{"选择样式"}
    B --> C["Style1 侧轨面板"]
    B --> D["Style2 独立卡片"]
    C --> E["登录、注册、找回密码模式"]
    D --> E
    E --> F["收集输入并分发动作"]
    F --> G["宿主执行认证业务"]
```

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">12.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 两套入口与公共输入件的功能 Block 在弱引用提升后，通过 `self->_xxx` 访问既有成员，避免隐式捕获原始 `self`；音量、播放器和输入框行为保持原有管线。

- 两套样式共享公共能力，但切换布局与运动方式不同，不能只换颜色。
- 认证页面只收集输入并分发业务动作，真实账号认证仍需宿主接入。
- 资源统一放在 JobsAppDoorResources.bundle；键盘跟随与页面切换需要协调，不能让旧状态继续驱动新卡片。
- Style2 的 Logo 只属于初始登录态，注册/忘记密码和返回首页的行为需按原文保持。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">12.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读配置和公共输入件，再分别跟踪 Style1/Style2 的切换，最后组合验证码、倒计时、键盘与业务回调。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsAppDoor.h](<./JobsAppDoor.h>)
- [Core/JobsAppDoorStyle1/View/JobsAppDoorContentView/JobsAppDoorContentView.h](<./Core/JobsAppDoorStyle1/View/JobsAppDoorContentView/JobsAppDoorContentView.h>)
- [Core/登录注册模块公共件/View/BaseContentView/BaseContentView.h](<./Core/登录注册模块公共件/View/BaseContentView/BaseContentView.h>)
- [Core/登录注册模块公共件/View/JobsAppDoorForgotCodeContentView/JobsAppDoorForgotCodeContentView.h](<./Core/登录注册模块公共件/View/JobsAppDoorForgotCodeContentView/JobsAppDoorForgotCodeContentView.h>)
- [Core/登录注册模块公共件/View/JobsAppDoorInputViewBaseStyle/JobsAppDoorInputViewBaseStyle.h](<./Core/登录注册模块公共件/View/JobsAppDoorInputViewBaseStyle/JobsAppDoorInputViewBaseStyle.h>)

依赖与编译入口：[JobsAppDoor.podspec](<./JobsAppDoor.podspec>)。其中根级依赖声明包括 `Masonry`、`ReactiveObjC`、`ZFPlayer`、`JobsBlock`、`JobsMakes`、`JobsModel`、`JobsModelDSL`、`JobsOCDSL`、`JobsBaseUI`、`UIBaseTextFieldDSL`、`JobsOCDefs`、`JobsCountdownBtn`、`JobsOCGraphicCaptcha`、`JobsOCKeyboardMgr`、`JobsByOCPods`、`JobsOCTools`、`JobsHotLabel`、`JobsDeviceInfo`、`JobsOCProtocols`、`JobsLanMgr`、`JobsOCCountryCodeCtrl`、`JobsFuseAnimation`、`ZFPlayerExtra`、`XYColorOC`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-18" data-jobs-toc="v2">十三、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 60 | 49 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/` | 99 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/`（无目录） | 0 | 0 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-19" data-jobs-toc="v2">十四、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 无独立 Stability 回归；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsAppDoor
```

当前没有 `Stability` test_spec；单独 Pod 的编译覆盖不能等同于行为测试通过，集成场景由宿主验收。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➔点我回到首页</a>

Debug 页面巡检为两种登录样式、注册切换、记住我和忘记密码控件提供 `jobs.coverage.auth.*` 标识；`submitted` 仅在真实按钮回调收到点击后记录，表示本地表单动作已送达，不表示服务端登录、注册或密码重置成功。本 Demo 未提供后台认证成功契约，巡检不会伪造已登录状态或真实账号。
