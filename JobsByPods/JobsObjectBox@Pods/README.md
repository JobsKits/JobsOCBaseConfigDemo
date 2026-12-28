# JobsObjectBox

## 🔥 <span id="前言">前言</span>

> 当前总行数：38（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**ObjectBox 人员记录桥接**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsByPods/JobsObjectBox/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

让 Objective-C 页面通过 Swift 存储层读写本地人员记录，按记录编号管理增删改查。

**适用环境**　`JobsObjectBox 1.0.0` · `iOS 16.6 及以上 · Swift 6.0`　[JobsObjectBox.podspec](./JobsObjectBox.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[ObjectBox](https://github.com/objectbox/objectbox-swift)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsObjectBox', :path => './JobsByPods/JobsObjectBox@Pods'
```

**调用示例**　在主线程调用 Swift 桥接接口。数据库位于应用支持目录的 objectbox-demo 子目录，需保留模型和生成的实体映射。

```objc
#import <JobsObjectBox/JobsObjectBox-Swift.h>

NSError *error = nil;
JobsObjectBoxDemoStore *store = [JobsObjectBoxDemoStore sharedStoreWithError:&error];
NSArray *records = [store allRecordsWithError:&error];
if (error) {
    NSLog(@"%@", error.localizedDescription);
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsObjectBox"]
  P --> A["JobsObjectBoxDemoStore"]
  A --> B["从 ObjectBox 读取实体"]
  P -.-> D["ObjectBox"]
```

**关键流程图**

```mermaid
flowchart LR
  A["人员记录查询"] --> B["JobsObjectBoxDemoStore"] --> C["从 ObjectBox 读取实体"] --> D["返回按编号倒序的记录"]
```

**数据库与版本**　宿主锁定 ObjectBox 5.3.0，演示库在应用的 Application Support 目录保存人员记录，底层引擎运行时版本未实测。

**工程评分 · 接入就绪度 90/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsObjectBox.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsObjectBox.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsObjectBox@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · iOS 27.3 · iPhone 17 模拟器 · Xcode 27.3 · Debug。XCTest 通过 1 项，失败 0，跳过 0。验证记录增删改查、名称去空白后持久化和空白名称拒绝。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「从 ObjectBox 读取实体 → 返回按编号倒序的记录」。** |
<!-- /component-guide -->

负责 Objective-C 示例与 ObjectBox 的桥接。通过 `JobsObjectBoxDemoStore` 的公开接口执行人员记录的新建、读取、更新及删除。

`Stability` 测试入口为 `JobsObjectBox-Unit-Stability`。在工作区选择该 scheme 后运行 Test。测试在独立宿主数据目录中验证记录变更和空姓名校验。
