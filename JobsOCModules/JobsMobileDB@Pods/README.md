# JobsMobileDB

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、本地接入](#integration)
- [二、请求与返回值](#request)
- [三、核验与来源](#verification)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：74（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**离线消息数据库演示**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMobileDB/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

通过请求字典调用本地数据库核心，检查测试账号的离线消息状态和重启恢复结果。

**适用环境**　`JobsMobileDB 0.1.0-dev` · `iOS 13.0 及以上`　[JobsMobileDB.podspec](./JobsMobileDB.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsMobileDB', :path => './JobsOCModules/JobsMobileDB@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 单独添加本地包并保留随包的 XCFramework。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsMobileDB
```

**调用示例**　directory 为预先创建的私有演示目录 NSURL，在工作队列中串行调用。明文样例限测试账号 A 和 B，勿传入真实消息。

```objc
#import <JobsMobileDB/JobsMobileDB.h>

NSDictionary *result = JMDBDemoExecute(@{
    @"dir": directory.path,
    @"account": @"A",
    @"action": @"status",
    @"page": @0
});
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsMobileDB"]
  P --> A["JMDBDemoExecute"]
  A --> B["SQLite 演示核心"]
```

**关键流程图**

```mermaid
flowchart LR
  A["测试请求字典"] --> B["JMDBDemoExecute"] --> C["SQLite 演示核心"] --> D["状态结果字典"]
```

**数据库与版本**　组件 0.1.0-dev 内置 SQLite 3.53.0，将 A、B 两个测试账号的明文消息写入宿主提供的演示目录，运行时版本未实测。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsMobileDB.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsMobileDB.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsMobileDB@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-31 · iOS 27.3 · iPhone 17 模拟器 · Xcode 27.3 · Debug。XCTest 通过 2 项，失败 0，跳过 0。验证无效输入被拒绝，重开数据库后待处理记录仍在，并能处理重复确认。 |
| 应用联验 | 0 / 5 |  **待验证产品宿主内原生写入、重开与重复投递。** |
<!-- /component-guide -->

在「功能实验室 → 数据库 → 原生数据库 → [**JobsMobileDB**](<../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据库/README.md#jobs-mobile-db>)」中，可以验证离线消息能否在应用重启后恢复，以及重复确认会不会产生两条已发送记录。

0.1.0-dev 内置 [**SQLite**](https://www.sqlite.org/) 3.53.0。演示库以明文保存固定样例，只允许测试账号 A 和 B。请勿传入真实聊天记录或生产数据库目录。

## 一、<span id="integration">本地接入</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[**CocoaPods**](https://cocoapods.org/) 从 [工程依赖声明](../../Podfile.deps) 加载[模块配置](./JobsMobileDB.podspec)与 `Stability` 测试。组件的最低编译目标为 [**iOS**](https://developer.apple.com/ios/) 13，宿主仍按自身部署目标构建。安装依赖后用 [**Xcode**](https://developer.apple.com/xcode) 打开[工作空间](../../项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcworkspace)。

| 文件 | 用途 |
| --- | --- |
| [JobsMobileDB.h](./JobsMobileDB.h) · [公开声明](./Core/JMDBDemoBridge/JMDBDemoBridge.h) | 应用通过聚合头调用 `JMDBDemoExecute`，传入请求字典并取得结果字典 |
| [桥接实现](./Core/JMDBDemoBridge/JMDBDemoBridge.m) | 校验和编码请求，调用 `jmdb_demo_run`，复制结果并调用 `jmdb_demo_release`，调用方无需管理返回缓冲区 |
| [静态库及切片清单](./Frameworks/JobsMobileDBCore.xcframework/Info.plist) | 设备为 `arm64`，模拟器为 `arm64` 和 `x86_64`。库文件和模块使用 `JobsMobileDBCore` 名称，与外层桥接区分。重新封装保留两份原始静态库的字节内容 |
| [构建辅助](./JobsPodspecKit.rb) · [本地包清单](./Package.swift) | 链接 [**Foundation**](https://developer.apple.com/documentation/foundation) 和 [**libc++**](https://libcxx.llvm.org/)，无其他本地模块依赖。采用本地包时只选择一种接入方式，避免重复链接 |
| [示例页面](<../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据库/Demo@数据库/JobsMobileDB/JobsMobileDBDemoVC/JobsMobileDBDemoVC.m>) · [语言资源](<../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据库/Demo@数据库/JobsMobileDB/JobsMobileDBDemoVC/JobsMobileDBDemo.json>) | 页面、十语文案和测试目录由应用管理。组件的 `Core/` 只放接口和桥接实现，不含独立的 `Support/` 或 `Resource/` |

在调用页面的[同名头文件](<../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@数据库/Demo@数据库/JobsMobileDB/JobsMobileDBDemoVC/JobsMobileDBDemoVC.h>)中导入聚合头。

```objective-c
#if __has_include(<JobsMobileDB/JobsMobileDB.h>)
#import <JobsMobileDB/JobsMobileDB.h>
#else
#import "JobsMobileDB.h"
#endif
```

## 二、<span id="request">请求与返回值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`JMDBDemoExecute` 同步执行。先由宿主在应用私有目录创建 `Application Support/JobsMobileDBDemo`，再在工作队列中使用该目录的 `NSURL` 变量 `directory`。每次操作完成后再提交下一步，回主线程刷新界面。

```objective-c
NSDictionary *result = JMDBDemoExecute(@{
    @"dir": directory.path,
    @"account": @"A",
    @"action": @"status",
    @"page": @0
});
```

| `action` | 用法和核对项 |
| --- | --- |
| `status`、`reopen` | 读取状态，关库后重开核对。新账号的总数、待发和已发送均为 0 |
| `seed`、`send` | 先生成 1,000 条历史消息，再离线发送编号 1,001 的消息。重启应用后应仍有 1 条待发 |
| `ack` | 使用同一操作标识确认两次。总数为 1,001，待发为 0，已发送为 1 |
| `rollback` | 在同一事务内两次插入相同主键，核对冲突后统计值未变 |
| `page` | `page` 从 0 开始，取值 0 至 199，默认 0。每页最多 50 条，按消息编号倒序。1,001 条记录的第 21 页只有编号 1 |
| `bench` | 重建当前账号的独立压测数据，写入 10,000 条并重开核对。耗时包含数据库操作和校验，不含界面绘制 |
| `reset` | 清空当前账号演示库中的消息和待发队列，保留另一账号及独立压测库。页面先向用户确认，直接调用接口会立即执行 |

仅在 `ok` 与 `verified` 同时为真时读取 `count`、`pending`、`sent`、`rows` 和 `elapsedMs`。失败时读取 `error`。`seed_first` 表示需要先生成样例，`send_first` 表示需要先离线发送。`input` 应检查请求能否序列化、目录是否为绝对路径、账号及页码是否有效。

## 三、<span id="verification">核验与来源</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- [模块测试](./Tests/JobsMobileDBStabilityTests/JobsMobileDBStabilityTests.m)在临时目录覆盖非法输入、重开、重复确认、分页、事务回滚、账号隔离与重置。[首页测试](../../JobsOCBaseConfigDemoUITests/JobsOCBaseConfigDemoUITests.m)通过 `testJobsMobileDBFromHome` 从首页搜索进入，终止并重启应用后再次读取待发状态。[资产盘点与验收范围](<../../.项目相关报告/App骨架功能盘点.md#jobs-mobile-db>) · [首页实测](<../../.项目相关报告/JobsMobileDB/实测记录.tsv>) · [构建与测试记录](<../../.项目相关报告/JobsMobileDB/验证记录.json>)
- 缺少模块时检查[工程依赖声明](../../Podfile.deps)和[模块配置](./JobsMobileDB.podspec)。变更依赖后重新生成[工程依赖报告](../../.官网/Dependencies/graph.json)。链接失败时先按目标平台核对静态库切片。
- [核心源码包](<../../.项目相关报告/JobsMobileDB/Source.tar.gz>)中的 `Demo/Demo.cpp` 定义操作规则。[组件许可](./LICENSE)与[第三方许可说明](<../../.项目相关报告/JobsMobileDB/ThirdPartyNotices.txt>)随仓保留。以下命令从本目录执行，按[校验清单](<../../.项目相关报告/JobsMobileDB/SHA256SUMS>)检查文件。

  ```shell
  (cd ../.. && shasum -a 256 -c .项目相关报告/JobsMobileDB/SHA256SUMS)
  ```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
