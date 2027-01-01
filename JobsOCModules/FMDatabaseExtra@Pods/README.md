# `FMDatabaseExtra`

<iframe
  src="https://dragonir.github.io/3d/#/earth"
  title="Jobs出品，必属精品"
  width="100%"
  height="400"
  style="border:0; display:block;"
  allowfullscreen>
</iframe>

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
  - [5.1、公开头文件](#jobs-toc-heading-7)
  - [5.2、源码入口](#jobs-toc-heading-8)
  - [5.3、默认安装边界](#jobs-toc-heading-9)
  - [5.4、系统框架](#jobs-toc-heading-10)
  - [5.5、Pod 依赖](#jobs-toc-heading-11)
- [六、引用方式](#jobs-toc-heading-12)
- [七、资源说明](#jobs-toc-heading-13)
- [八、验证方式](#jobs-toc-heading-14)
- [九、风险说明](#jobs-toc-heading-15)
- [十、架构脉络与关键设计](#jobs-toc-heading-16)
  - [10.1、设计目的与职责划分](#jobs-toc-heading-17)
  - [10.2、运行脉络](#jobs-toc-heading-18)
  - [10.3、关键设计与边界](#jobs-toc-heading-19)
  - [10.4、阅读与重建顺序](#jobs-toc-heading-20)
- [十一、运行合同与失败边界](#jobs-toc-heading-21)
- [十二、目录计数与安装边界](#jobs-toc-heading-22)
- [十三、本轮单元验证](#jobs-toc-heading-23)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：143（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**数据库事务扩展**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/FMDatabaseExtra/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

用一个返回布尔值的事务块组织 FMDB 写入，在出错时回滚。

**适用环境**　`FMDatabaseExtra 1.0.0` · `iOS 12.0 及以上`　[FMDatabaseExtra.podspec](./FMDatabaseExtra.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[FMDB](https://github.com/ccgus/fmdb)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCRuntimeKits](../JobsOCRuntimeKits@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'FMDatabaseExtra', :path => './JobsOCModules/FMDatabaseExtra@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:FMDatabaseExtra
```

**调用示例**　示例使用内存库演示事务结果，业务数据需传入可写文件路径。事务块不可嵌套。

```objc
#import <FMDatabaseExtra/FMDatabaseExtra.h>

FMDatabase *db = [FMDatabase databaseWithPath:@":memory:"];
NSError *error = nil;
BOOL ok = [db jobsPerformTransaction:^BOOL(id connection) {
    return [(FMDatabase *)connection executeUpdate:@"CREATE TABLE notes (title TEXT)"];
} error:&error];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["FMDatabaseExtra"]
  P --> A["jobsPerformTransaction"]
  A --> B["执行 SQL 并检查返回值"]
  P -.-> D["FMDB · JobsBlock 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["SQLite 连接"] --> B["jobsPerformTransaction"] --> C["执行 SQL 并检查返回值"] --> D["提交或回滚"]
```

**数据库与版本**　当前宿主锁定 FMDB 2.7.12，SQLite 引擎版本随系统变化，数据库文件按指定路径打开，未指定时工厂使用 Documents 下的 test.db，运行时版本未实测。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | FMDatabaseExtra.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | FMDatabaseExtra.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/FMDatabaseExtra@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `FMDatabaseExtra` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `FMDatabaseExtra` |
| Pod 类型 | 本地扩展 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | FMDB manager helpers for Jobs. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/FMDatabaseExtra@Pods/FMDatabaseExtra.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 为 `FMDatabase` 或同名上游能力提供 Jobs 项目内的分类、桥接、资源或边界适配。
- 当 `FMDatabaseExtra` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
FMDatabaseExtra@Pods/
├── FMDatabaseExtra.podspec  # Pod 描述文件
├── README.md  # 当前自述
├── FMDatabaseExtra.h  # 根入口头文件
├── Core/  # 公开入口与核心实现，2 个文件
├── LICENSE  # 许可证文件
└── Tests/  # 独立回归，3 个文件
```

- `FMDatabaseExtra.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 当前包含 2 个文件，其中源码 / 头文件 2 个；按 Jobs 规范，它是 `FMDatabaseExtra` 对外公开 API 和核心实现的边界。
- 当前目录没有 `Support` 文件夹；如后续补内部兼容代码，优先放入 `Support` 并让 podspec 动态映射。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `FMDatabaseExtra.h`
- `Core/**/*.h`

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `FMDatabaseExtra.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Foundation`
- `UIKit`

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `FMDB`
- `JobsBlock`
- `JobsOCDefs`
- `JobsOCRuntimeKits`

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<FMDatabaseExtra/FMDatabaseExtra.h>)
#import <FMDatabaseExtra/FMDatabaseExtra.h>
#else
#import "FMDatabaseExtra.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- 如果 `FMDatabaseExtra.h` 不是最终公开入口，请先修正 `FMDatabaseExtra.podspec` 的 `public_header_files` 和入口头设计，再修改调用方。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前目录扫描到资源类文件 0 个，`Resource` 目录文件 0 个。
- podspec 资源声明如下：

- podspec 未显式声明 `resources`，如新增图片、xib、bundle、json、plist 等资源，需要同步补齐。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `FMDatabaseExtra` 后，优先按风险从低到高验证：

```shell
ruby -c FMDatabaseExtra.podspec
```

```shell
pod lib lint FMDatabaseExtra.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">10.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在 FMDB 之上集中组织数据库路径、执行更新、事务和队列访问。路径创建与 SQL 执行是两件事，数据库对象、结果集和串行队列仍由 FMDB 提供；本库还保留了针对 t_student 的演示方法。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">10.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

确定数据库路径 → 创建/打开 FMDatabase → 执行 SQL 或队列任务 → 消费结果并处理关闭。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">10.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 路径为空时创建入口使用 Documents/test.db；handleInsert、handleDelete、handleUpdate、handleQuery 中有固定表名和演示参数，不是通用数据仓库。
- handleExecuteUpdate 只关闭自己打开的连接；handleQuery 直接返回结果集，调用者负责关闭结果集和自己拥有的连接。
- 事务以 BOOL 事务体传播失败，带 NSError 返回提交结果；finally 仅负责回滚与连接清理。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">10.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读路径和通用 SQL 更新入口，再读结果集、事务、FMDatabaseQueue 分支；把演示 SQL 与真正可复用的连接管理分开理解。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [FMDatabaseExtra.h](<./FMDatabaseExtra.h>)
- [Core/FMDatabase+Manager/FMDatabase+Manager.h](<./Core/FMDatabase+Manager/FMDatabase+Manager.h>)

依赖与编译入口：[FMDatabaseExtra.podspec](<./FMDatabaseExtra.podspec>)。其中根级依赖声明包括 `FMDB`、`JobsBlock`、`JobsOCDefs`、`JobsOCRuntimeKits`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-21" data-jobs-toc="v2">十一、运行合同与失败边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `jobsPerformTransaction:error:` 返回提交成功，事务体将任一 SQL 失败返回 `NO`。异常、SQL helper 失败、commit 失败都会走回滚；`finally` 只做清理。嵌套事务被拒绝，不会结束调用方事务。
- `handleExecuteUpdate:withArgumentsInArray:` 只关闭自己打开的连接。兼容 `handleTargetObj:transaction:` 返回是否未能提交，推荐新代码使用带错误和 BOOL 事务体的新入口。直接使用 FMDB 原生 SQL 时仍必须把失败 BOOL 向上传递。
- 同一标准路径复用串行 FMDatabaseQueue；不要在队列回调里递归进入同路径队列，也不要将其中的 database 保留到回调外。
- 运行 `ruby Tests/run_regression.rb`，链接当前工程 FMDB 和 SQLite，验证部分写入回滚、异常、连接所有权及并发同路径写。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十二、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 2 | 2 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 3 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十三、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归、macOS 生产实现回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod FMDatabaseExtra
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod FMDatabaseExtra --simulator '<UDID>'
```

本地生产实现回归 harness：

```shell
ruby JobsOCModules/FMDatabaseExtra@Pods/Tests/run_regression.rb
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
