# `JobsCountdownBtn`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、功能说明](#jobs-toc-heading-2)
- [二、接入示例](#jobs-toc-heading-3)
- [三、验证方式](#jobs-toc-heading-4)
- [四、架构脉络与关键设计](#jobs-toc-heading-5)
  - [4.1、设计目的与职责划分](#jobs-toc-heading-6)
  - [4.2、运行脉络](#jobs-toc-heading-7)
  - [4.3、关键设计与边界](#jobs-toc-heading-8)
  - [4.4、阅读与重建顺序](#jobs-toc-heading-9)
- [五、目录计数与安装边界](#jobs-toc-heading-10)
- [六、本轮单元验证](#jobs-toc-heading-11)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：87（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**验证码倒计时按钮**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsCountdownBtn/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

管理短信验证码按钮的常态标题、等待时长和倒计时恢复。

**适用环境**　`JobsCountdownBtn 1.0.0` · `iOS 12.0 及以上`　[JobsCountdownBtn.podspec](./JobsCountdownBtn.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsByOCPods](../JobsByOCPods@Pods/.官网/index.html)、[JobsOCTimer](../JobsOCTimer@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsCountdownBtn', :path => './JobsOCModules/JobsCountdownBtn@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsCountdownBtn
```

**调用示例**　requestCode 为宿主发送短信的方法，点击后组件先回调再自动启动倒计时。

```objc
#import <JobsCountdownBtn/JobsCountdownBtn.h>

JobsCountdownBtn *button = JobsCountdownBtn.verificationCodeButton();
button.byJobsCountdownDuration(60);
__weak typeof(self) weakSelf = self;
button.byJobsCountdownClickBlock(^(id sender) {
    [weakSelf requestCode];
});
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsCountdownBtn"]
  P --> A["jobsStartCountdown"]
  A --> B["定时更新剩余秒数"]
  P -.-> D["JobsBlock · JobsOCDefs 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["点击回调"] --> B["jobsStartCountdown"] --> C["定时更新剩余秒数"] --> D["恢复获取按钮"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsCountdownBtn.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsCountdownBtn.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsCountdownBtn@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsCountdownBtn` 是验证码倒计时按钮 Pod，把 `UIButton+Timer` 的倒计时配置收口成一个可复用按钮。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、功能说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 默认标题为 `获取验证码`。
- `verificationCodeButton` 在组件内订阅 `UIControlEventTouchUpInside` 的 RAC 信号；重复配置前会先释放旧订阅，不会叠加响应。
- 点击后先回调 `jobsCountdownClickBlock`，再启动倒计时。
- 倒计时期间居中显示本地化的剩余时间，例如中文 `还剩 49 秒`、英文 `49 sec left`，结束后恢复默认标题。
- 默认标题使用紧凑 `10pt` 单行布局，在固定宽度内自动缩放；旧标题层与 iOS 16+ `UIButtonConfiguration` 标题管线都禁止换行。
- 内部复用 `UIButton+Timer` 和 `JobsTimer`，不重复造定时器。
- 默认标题色通过 `JobsOCDefs` 的 `RGBA_COLOR` 工厂表达，输入继续使用 0～255 分量语义。

依赖：`JobsBlock`、`JobsOCDefs`、`JobsByOCPods`、`JobsOCTimer`、`JobsLanMgr`。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、接入示例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#import <JobsCountdownBtn/JobsCountdownBtn.h>

JobsCountdownBtn *button = JobsCountdownBtn.verificationCodeButton();
button.byJobsCountdownDuration(60);
button.byJobsCountdownClickBlock(^(id data) {
    NSLog(@"获取验证码");
});
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsCountdownBtn.podspec
```

```shell
pod install --no-repo-update
```

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">4.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

把验证码按钮的普通标题、倒计时标题、点击回调与计时生命周期封装在 UIButton 子类。JobsOCTimer 驱动倒计时，JobsLanMgr 提供文字表达，按钮不负责发送短信请求。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">4.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

配置普通标题与时长 → 业务决定启动倒计时 → 定时更新剩余时间和按钮状态 → 结束后恢复普通标题。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">4.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 点击业务回调与开始计时有独立入口，重建时需明确验证码请求成功/失败与计时启动的关系。
- 重复开始、重新配置时长和恢复标题要分别处理，不能只追加另一个 timer。
- 代码创建与 nib 唤醒最终都需要建立一致的默认配置。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">4.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看验证码按钮工厂和默认值，再看 jobsStartCountdown、标题生成与重置；外部请求留给宿主。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsCountdownBtn.h](<./JobsCountdownBtn.h>)
- [Core/JobsCountdownBtn/JobsCountdownButton/JobsCountdownButton.h](<./Core/JobsCountdownBtn/JobsCountdownButton/JobsCountdownButton.h>)

依赖与编译入口：[JobsCountdownBtn.podspec](<./JobsCountdownBtn.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsOCDefs`、`JobsByOCPods`、`JobsOCTimer`、`JobsLanMgr`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">五、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 2 | 2 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/`（无目录） | 0 | 0 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 无独立 Stability 回归；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsCountdownBtn
```

当前没有 `Stability` test_spec；单独 Pod 的编译覆盖不能等同于行为测试通过，集成场景由宿主验收。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
