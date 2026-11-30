# JobsOCListCellSwipeActions

`JobsOCListCellSwipeActionsView` 给表格或网格行提供尾部左滑操作。将行内容加入 `contentView`，用 `configureActionButtons:` 配置按钮。按钮总宽超过可用区域时可继续横向滚动。空数组关闭手势。

`buttonWithTitle:image:color:showsTitle:handler:` 统一生成按钮。隐藏可见标题时仍保留无障碍名称，未提供图标则保留可见文字。宿主在复用、滚动或打开另一行时可以调用 `closeActionsAnimated:`。业务动作和持久化由宿主负责。
