# JobsOCEditableList

## 🔥 <span id="前言">前言</span>

> 当前总行数：58（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**可编辑列表**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCEditableList/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

通过同一个列表模型管理表格与网格的选择、长按和删除行为。

**适用环境**　`JobsOCEditableList 1.0.0` · `iOS 16.6 及以上`　[JobsOCEditableList.podspec](./JobsOCEditableList.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[Masonry](https://github.com/SnapKit/Masonry)、[JobsOCListCellSwipeActions](../JobsOCListCellSwipeActions@Pods/.官网/index.html)、[JobsOCListCellContextMenu](../JobsOCListCellContextMenu@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCEditableList', :path => './JobsOCModules/JobsOCEditableList@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCEditableList
```

**调用示例**　在 UIViewController 内创建并布局 list。为每项提供稳定标识，删除回调按业务存储的实际结果返回。

```objc
#import <JobsOCEditableList/JobsOCEditableList.h>

JobsOCListItem *item = [[JobsOCListItem alloc] initWithIdentifier:@"order-1"
                                                            title:@"订单"
                                                         subtitle:nil
                                                          payload:nil];
JobsOCEditableListModel *model = [JobsOCEditableListModel new];
model.byItems(@[item]);
JobsOCEditableListView *list = [[JobsOCEditableListView alloc] initWithModel:model
                                                                    presenter:self];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCEditableList"]
  P --> A["JobsOCEditableListModel"]
  A --> B["装配列表与交互"]
  P -.-> D["Masonry · JobsOCListCellSwipeActions 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["带标识的列表项"] --> B["JobsOCEditableListModel"] --> C["装配列表与交互"] --> D["选择或删除回调"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCEditableList.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsOCEditableList.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCEditableList@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsOCEditableListView` 使用 `JobsOCEditableListModel` 在真实 `UITableView` 和 `UICollectionView` 间切换。视图在会话内维护编辑、勾选和置顶状态，调用方传入稳定且唯一的项目 ID。

## 一、<span id="usage">列表配置与手势回调</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

编辑勾选多条后，从右侧删除按钮打开确认。左侧删除执行，右侧取消保留。

```objc
JobsOCEditableListModel *model = [[JobsOCEditableListModel alloc] init];
model.byItems(items)
     .bySelection(^(JobsOCListItem *item) {
         [host showItem:item];
     })
     .byDeletion(^BOOL(NSArray<JobsOCListItem *> *selected) {
         return [store removeItems:selected];
     });
JobsOCEditableListView *list = [[JobsOCEditableListView alloc] initWithModel:model presenter:host];
[list useCollectionView:YES];
```

- `byRow` 和 `byCheckbox` 可为每项生成自有内容和选择视图。留空分别使用系统文本内容和带绿色勾选的方格。
- `bySwipeEnabled(NO)` 关闭横滑。启用时 `bySwipeActions` 可返回自定义行为，`nil` 使用默认的图标删除，空数组关闭单项横滑。自定义按钮保留标题，可单独隐藏。多项超出可见宽度时继续横向滚动。[左滑组件](../JobsOCListCellSwipeActions@Pods/README.md)
- `byLongPressEnabled(NO)` 关闭默认原生长按菜单。默认支持置顶、取消置顶和删除。
- `bySectionTitle` 为表格分组，不显示空分组。`byHidesToolbarWhenEmpty(YES)` 可在项目为空时收起编辑和删除工具栏。列表使用同一数据源，网格按原顺序显示各项。
- `byDeletion` 返回成功后才移除可见项目。业务持久化由宿主完成。数据显示更新使用 `reloadItems:`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
