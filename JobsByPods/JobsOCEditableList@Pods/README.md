# JobsOCEditableList

## 🔥 <span id="前言">前言</span>

> 当前总行数：19（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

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
