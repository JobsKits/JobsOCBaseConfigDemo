# JobsOCListCellContextMenu

## 🔥 <span id="前言">前言</span>

> 当前总行数：42（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**列表长按菜单**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCListCellContextMenu/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

在 UIKit 列表中组合置顶与删除动作，通过稳定标识把操作交还宿主。

**适用环境**　`JobsOCListCellContextMenu 1.0.0` · `iOS 16.6 及以上`　[JobsOCListCellContextMenu.podspec](./JobsOCListCellContextMenu.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCListCellContextMenu', :path => './JobsOCModules/JobsOCListCellContextMenu@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCListCellContextMenu
```

**调用示例**　在列表的上下文菜单代理方法中返回 menu。示例只记录操作，实际数据变更由回调执行。

```objc
#import <JobsOCListCellContextMenu/JobsOCListCellContextMenu.h>

UIContextMenuConfiguration *menu =
    [JobsOCListCellContextMenuBuilder configurationWithIdentifier:@"row-1"
                                                          title:@"置顶"
                                                         pinned:NO
                                                    deleteTitle:@"删除"
                                                          onPin:^{
        NSLog(@"置顶第 1 项");
    } onDelete:^{
        NSLog(@"请求删除第 1 项");
    }];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCListCellContextMenu"]
  P --> A["JobsOCListCellContextMenuBuilder"]
  A --> B["生成原生菜单"]
```

**关键流程图**

```mermaid
flowchart LR
  A["长按列表行"] --> B["JobsOCListCellContextMenuBuilder"] --> C["生成原生菜单"] --> D["回调置顶或删除"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCListCellContextMenu.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsOCListCellContextMenu.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCListCellContextMenu@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsOCListCellContextMenuBuilder` 为 UIKit 表格或网格的长按委托生成原生菜单。宿主传入稳定 ID、显示文案、当前置顶状态、切换置顶及删除回调。宿主通过返回 `nil` 关闭菜单，并负责确认删除及保存记录。
