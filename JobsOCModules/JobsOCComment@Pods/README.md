# `JobsOCComment`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、Pod 定位](#jobs-toc-heading-2)
- [二、适用场景](#jobs-toc-heading-3)
- [三、目录结构](#jobs-toc-heading-4)
- [四、Core / Support 边界](#jobs-toc-heading-5)
- [五、公开能力与依赖](#jobs-toc-heading-6)
- [六、引用方式](#jobs-toc-heading-7)
- [七、资源说明](#jobs-toc-heading-8)
- [八、验证方式](#jobs-toc-heading-9)
- [九、风险说明](#jobs-toc-heading-10)
- [十、明暗主题契约](#jobs-toc-heading-11)
- [十一、架构脉络与关键设计](#jobs-toc-heading-12)
  - [11.1、设计目的与职责划分](#jobs-toc-heading-13)
  - [11.2、运行脉络](#jobs-toc-heading-14)
  - [11.3、关键设计与边界](#jobs-toc-heading-15)
  - [11.4、阅读与重建顺序](#jobs-toc-heading-16)
- [十二、目录计数与安装边界](#jobs-toc-heading-17)
- [十三、本轮单元验证](#jobs-toc-heading-18)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：139（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**多级评论列表**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCComment/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

将评论和子回复排成分层列表，可按不同内容页面切换评论布局。

**适用环境**　`JobsOCComment 1.0.0` · `iOS 12.0 及以上`　[JobsOCComment.podspec](./JobsOCComment.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[Masonry](https://github.com/SnapKit/Masonry)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCRefresher](../JobsOCRefresher@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCComment', :path => './JobsOCModules/JobsOCComment@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCComment
```

**调用示例**　items 为 JobsOCCommentModel 数组，子回复放在对应父评论中。分页请求和数据更新由宿主负责。

```objc
#import <JobsOCComment/JobsOCComment.h>

JobsOCCommentConfig *config = JobsOCCommentConfig.defaultConfig();
config.byMode(JobsOCCommentModeCustom);
JobsOCCommentView *comments = [[JobsOCCommentView alloc] initWithConfig:config];
comments.byComments(items);
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCComment"]
  P --> A["JobsOCCommentConfig"]
  A --> B["按回复层级设置缩进"]
  P -.-> D["Masonry · JobsBlock 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["评论树"] --> B["JobsOCCommentConfig"] --> C["按回复层级设置缩进"] --> D["JobsOCCommentView"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCComment.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCComment.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCComment@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `JobsOCComment` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsOCComment` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Comment list component for Jobs Objective-C projects. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/JobsOCComment@Pods/JobsOCComment.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 需要在业务页展示评论列表、楼中楼回复和回复对象提示。
- 模式一 `JobsOCCommentModeNetEase`：同一评论页内展示一级评论和二级回复，二级回复采用轻量缩进卡片。
- 模式二 `JobsOCCommentModeToutiao`：主列表只展示一级评论，点击后由业务侧单独开页展示该评论下的回复。
- 模式三 `JobsOCCommentModeCustom`：一级评论不缩进，二级及后续回复同级缩进；回复二级回复时显示 `回复：“用户名”` 和被回复人的头像。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCComment@Pods/
├── JobsOCComment.podspec
├── JobsOCComment.h
├── README.md
├── JobsPodspecKit.rb
├── LICENSE
├── Core/  # 公开入口与核心实现，7 个文件
│   ├── JobsOCCommentConfig/
│   ├── JobsOCCommentDefines/
│   ├── JobsOCCommentModel/
│   └── JobsOCCommentView/
└── Support/  # 内部支援，2 个文件
    └── JobsOCCommentCell/
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 暴露 `JobsOCCommentDefines`、`JobsOCCommentConfig`、`JobsOCCommentModel` 和 `JobsOCCommentView`。
- `Support` 只放内部 `UITableViewCell`，调用方不直接引用。
- `JobsOCComment.h` 是统一聚合入口，App 侧优先引用聚合头。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 数据单元：消息 ID、用户头像、昵称、回复 ID、回复用户名、发表时间、内容、设备、坐标、子评论。
- 展示模式：`JobsOCCommentModeNetEase`、`JobsOCCommentModeToutiao`、`JobsOCCommentModeCustom`。
- 公共定义：`JobsOCCommentDefines.h` 统一维护三种模式的缩进距离和子回复默认展示上限。
- 配置：`showsReplyEntrance` 控制模式二主评论里的 `查看 N 条回复` 入口，进入回复详情页后可关闭。
- 配置：三种模式都通过 `maxVisibleChildReplyCount` 控制每条一级评论下默认展示的二级及后续回复数量；全局默认值是 `3`，超出后展示 `——显示更多——`，点击后展开当前一级评论下的全部回复。
- 刷新：模式一和模式三默认接入 `JobsOCRefresher` 的下拉刷新与上拉加载；模式二保持单页跳转回复风格，不挂载刷新组件。
- 回调：`commentSelectedBlock` 让业务侧处理点击、跳转或回复动作。
- 回调：`pullRefreshBlock`、`loadMoreBlock` 让业务侧请求数据，请求完成后调用 `endPullRefresh`、`endLoadMore` 或 `endLoadMoreWithNoMoreData:` 收口刷新状态。
- 系统框架：`Foundation`、`UIKit`。
- Pod 依赖：`Masonry`、`JobsBlock`、`JobsBaseUI`、`JobsMakes`、`JobsOCDSL`、`JobsOCDefs`、`JobsOCRefresher`。
- 内部 UIKit 视图由 `JobsMakes` / `jobsMakeTableViewBy*` 创建，配置和装配统一使用 `JobsOCDSL`。
- 组件布局和动态缩进约束统一由 `Masonry` 管理，不直接创建或激活系统 `NSLayoutConstraint`。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsOCComment/JobsOCComment.h>)
#import <JobsOCComment/JobsOCComment.h>
#else
#import "JobsOCComment.h"
#endif
```

```objc
JobsOCCommentConfig *config = JobsOCCommentConfig.defaultConfig();
config.mode = JobsOCCommentModeCustom;
config.commentSelectedBlock = ^(id _Nullable data) {
    NSLog(@"comment = %@", data);
};
JobsOCCommentView *commentView = [JobsOCCommentView.alloc initWithConfig:config];
commentView.byComments(commentArr);
```

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前 Pod 不依赖图片、字体、音视频、`xib`、`storyboard` 或 `xcassets` 资源。
- `userAvatar` 可传入项目内图片名；没有可用图片时，Cell 使用昵称首字生成圆形头像。
- 后续如果接入真实头像下载，优先由业务层提供图片或独立图片加载能力，不在本 Pod 内强绑网络图片依赖。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsOCComment.podspec
```

```shell
pod install --no-repo-update
```

- 增删依赖后重点检查 `.官网/Dependencies/graph.json`，避免循环依赖和公开头泄漏。
- 如果没有执行 `pod install`，`Podfile.lock`、`Pods/` 和依赖报告不会包含最新 Pod 状态。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 回复提示头像的约束 Block 通过 `self->_replyHintAvatarImageView` 直接引用已经创建的视图，保持原有约束与懒加载时序。

- 模式二只负责把“点击评论”交还给业务侧，真正的新页面由宿主 Demo 或业务控制器打开。
- 当前组件只做展示，不包含发布评论、点赞、删除、举报或网络请求。
- `Support` 内部 Cell 不作为公开 API 使用，外部只应通过 `JobsOCCommentView` 和模型配置。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">十、明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsSystemBackgroundColor` / `JobsSecondarySystemBackgroundColor`，正文、说明和占位文字使用 `JobsLabelColor` / `JobsSecondaryLabelColor` / `JobsPlaceholderTextColor`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer`、CoreText 或自绘上下文时，需要在主题通知或 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">十一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">11.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以评论模型、显示配置和评论视图拆分数据与表现。配置决定展示模式、设备/位置、回复入口和可见子回复数量，视图组织评论列表并通过回调把选择、回复、刷新和加载更多交给宿主。

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">11.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

提供评论模型和配置 → 渲染主评论/子回复 → 用户选择或触发刷新 → 宿主更新数据 → 列表重新展示。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">11.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 评论点击与回复点击有独立回调，刷新和加载更多也需分别结束。
- 可见子回复上限是展示策略，不等于服务器返回的数据总量。
- 组件不负责真正提交评论或分页接口请求，网络结果应由宿主写回。

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">11.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Model 和 Config，再看 View 如何展开子回复和接入 JobsOCRefresher；重建时先定义层级关系与事件。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCComment.h](<./JobsOCComment.h>)
- [Core/JobsOCCommentConfig/JobsOCCommentConfig.h](<./Core/JobsOCCommentConfig/JobsOCCommentConfig.h>)
- [Core/JobsOCCommentModel/JobsOCCommentModel.h](<./Core/JobsOCCommentModel/JobsOCCommentModel.h>)
- [Core/JobsOCCommentView/JobsOCCommentView.h](<./Core/JobsOCCommentView/JobsOCCommentView.h>)
- [Core/JobsOCCommentDefines/JobsOCCommentDefines.h](<./Core/JobsOCCommentDefines/JobsOCCommentDefines.h>)

依赖与编译入口：[JobsOCComment.podspec](<./JobsOCComment.podspec>)。其中根级依赖声明包括 `Masonry`、`JobsBlock`、`JobsBaseUI`、`JobsMakes`、`JobsOCDSL`、`JobsOCDefs`、`JobsOCRefresher`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">十二、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 7 | 7 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 2 | 2 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/`（无目录） | 0 | 0 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级私有头模式：`Support/**/*.h`；相应实现照常编译，头文件不从公共聚合入口消费。

## <span id="jobs-toc-heading-18" data-jobs-toc="v2">十三、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 无独立 Stability 回归；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCComment
```

当前没有 `Stability` test_spec；单独 Pod 的编译覆盖不能等同于行为测试通过，集成场景由宿主验收。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
