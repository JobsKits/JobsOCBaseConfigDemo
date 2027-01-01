# JobsOCStabilitySupport

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、目录与公开入口](#layout)
- [二、测试宿主装配](#integration)
- [三、验证入口](#validation)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：49（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**独立测试宿主场景**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCStabilitySupport/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

让隔离的 UIKit 测试宿主连接空白窗口，避免测试依赖主应用的业务启动流程。

**适用环境**　`JobsOCStabilitySupport 1.0.0` · `iOS 13.0 及以上`　[JobsOCStabilitySupport.podspec](./JobsOCStabilitySupport.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCStabilitySupport', :path => './JobsOCModules/JobsOCStabilitySupport@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCStabilitySupport
```

**调用示例**　示例位于测试宿主的场景配置代理方法内。本工程由 Podfile 配置测试宿主 plist 和 -ObjC，业务 App 保持自己的委托。

```objc
#import <JobsOCStabilitySupport/JobsOCStabilitySupport.h>

UISceneConfiguration *config =
    [[UISceneConfiguration alloc] initWithName:@"Stability"
                                   sessionRole:connectingSceneSession.role];
config.delegateClass = JobsPodsStabilitySceneDelegate.class;
return config;
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCStabilitySupport"]
  P --> A["JobsPodsStabilitySceneDelegate"]
  A --> B["创建空白根控制器"]
```

**关键流程图**

```mermaid
flowchart LR
  A["测试宿主连接场景"] --> B["JobsPodsStabilitySceneDelegate"] --> C["创建空白根控制器"] --> D["测试获得独立窗口"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCStabilitySupport.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCStabilitySupport.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCStabilitySupport@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

为隔离的 [**UIKit**](https://developer.apple.com/documentation/uikit) 稳定性测试宿主提供空白 Scene。只创建窗口和空控制器，不启动业务服务，不替代主 App 的 SceneDelegate。

## 一、<span id="layout">目录与公开入口</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 根入口：`JobsOCStabilitySupport.h`。
- 核心：`Core/JobsPodsStabilitySceneDelegate/JobsPodsStabilitySceneDelegate.h/.m`，提供 `UIWindowSceneDelegate` 和窗口属性。
- 仅依赖系统 UIKit，最低 iOS 13；没有 Support、资源或其它 Pod 依赖。
- `JobsPodspecKit.rb` 管理排除项及模块配置，`LICENSE` 使用 MIT。

```objc
#if __has_include(<JobsOCStabilitySupport/JobsOCStabilitySupport.h>)
#import <JobsOCStabilitySupport/JobsOCStabilitySupport.h>
#else
#import "JobsOCStabilitySupport.h"
#endif
```

## 二、<span id="integration">测试宿主装配</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`Podfile.deps` 声明本地 Pod；`Podfile` 的 `configure_jobs_stability_test_hosts` 为 `AppHost-*-Unit-Tests` 增加构建依赖和静态框架链接、框架搜索路径及 `-ObjC`，并把生成宿主 plist 的 Scene 类配置为 `JobsPodsStabilitySceneDelegate`。Scene 源码只在 Pod 内编译，不再分别加入每个宿主 Sources。Keychain 专用宿主原有权限配置保持在 `Tests/JobsPodsStabilityHost/JobsBaseUIKeychain`。

类通过 plist 名称加载，`-ObjC` 用于防止静态链接裁剪。正常业务 App 继续使用自身的 SceneDelegate。迁移项目时带齐本 Pod、依赖声明与宿主配置，不能只复制头文件。

## 三、<span id="validation">验证入口</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

在项目根目录运行 `pod install --no-repo-update` 刷新 Development Pods；通过 `JobsOCStabilitySupport` scheme 构建组件，通过现有 Stability scheme 验证宿主。组件编译不能替代主 App、设备运行或全部稳定性测试验收。完整入口见[稳定性验证工具](../../Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/README.md)。

`Stability` 测试入口为 `JobsOCStabilitySupport-Unit-Stability`。在工作区选择该 scheme 后运行 Test。 该 Pod 的测试直接验证非窗口场景的保护分支，避免先将自身静态链接到测试宿主，再链接到测试包。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
