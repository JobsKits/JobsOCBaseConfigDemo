# JobsOCListCellSwipeActions

## 🔥 <span id="前言">前言</span>

> 当前总行数：4（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

`JobsOCListCellSwipeActionsView` 给表格或网格行提供尾部左滑操作。将行内容加入 `contentView`，用 `configureActionButtons:` 配置按钮。按钮总宽超过可用区域时可继续横向滚动。空数组关闭手势。

## 一、<span id="usage">按钮配置与回调</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`buttonWithTitle:image:color:showsTitle:handler:` 统一生成按钮。隐藏可见标题时仍保留无障碍名称，未提供图标则保留可见文字。宿主在复用、滚动或打开另一行时可以调用 `closeActionsAnimated:`。业务动作和持久化由宿主负责。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
