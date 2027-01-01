# JobsOCListCellSwipeActions

## 🔥 <span id="前言">前言</span>

> 当前总行数：44（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**列表行侧滑按钮**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCListCellSwipeActions/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

把按钮组放在可滑开的内容层后面，为不同列表行配置独立的快捷操作。

**适用环境**　`JobsOCListCellSwipeActions 1.0.0` · `iOS 16.6 及以上`　[JobsOCListCellSwipeActions.podspec](./JobsOCListCellSwipeActions.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[Masonry](https://github.com/SnapKit/Masonry)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCListCellSwipeActions', :path => './JobsOCModules/JobsOCListCellSwipeActions@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCListCellSwipeActions
```

**调用示例**　把自定义行内容放到 row.contentView。配置回调时用稳定的条目标识，避免复用后操作错行。

```objc
#import <JobsOCListCellSwipeActions/JobsOCListCellSwipeActions.h>

JobsOCListCellSwipeActionsView *row = [JobsOCListCellSwipeActionsView new];
UIButton *button = [JobsOCListCellSwipeActionsView buttonWithTitle:@"收藏"
                                                            image:nil
                                                            color:UIColor.blueColor
                                                       showsTitle:YES
                                                          handler:^{
    NSLog(@"收藏当前条目");
}];
[row configureActionButtons:@[button]];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCListCellSwipeActions"]
  P --> A["JobsOCListCellSwipeActionsView"]
  A --> B["显示按钮组"]
  P -.-> D["Masonry"]
```

**关键流程图**

```mermaid
flowchart LR
  A["侧滑一行"] --> B["JobsOCListCellSwipeActionsView"] --> C["显示按钮组"] --> D["触发按钮回调"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCListCellSwipeActions.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsOCListCellSwipeActions.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCListCellSwipeActions@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsOCListCellSwipeActionsView` 给表格或网格行提供尾部左滑操作。将行内容加入 `contentView`，用 `configureActionButtons:` 配置按钮。按钮总宽超过可用区域时可继续横向滚动。空数组关闭手势。

## 一、<span id="usage">按钮配置与回调</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`buttonWithTitle:image:color:showsTitle:handler:` 统一生成按钮。隐藏可见标题时仍保留无障碍名称，未提供图标则保留可见文字。宿主在复用、滚动或打开另一行时可以调用 `closeActionsAnimated:`。业务动作和持久化由宿主负责。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
