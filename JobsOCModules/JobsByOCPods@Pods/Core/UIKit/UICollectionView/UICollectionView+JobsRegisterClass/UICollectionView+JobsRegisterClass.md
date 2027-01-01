# ***UICollectionView+JobsRegisterClass***

## 🔥 <span id="前言">前言</span>

> 当前总行数：8（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

`UICollectionView+JobsRegisterClass` 统一管理可复用视图的注册。

## 一、<span id="registration">统一注册的原因和取值方式</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

* 我为什么要这么做
  * 所有的关于***UICollectionView***复用的模块统一进行管理，因为从本质上来讲他们是View
  * 需要进行注册，那么在`@interface UICollectionView (JobsRegisterClass)`这个类进行统一的管理
  * 这么做的好处是：防止业务变更，UI界面的调整，程序员要在每一个具体的单位进行调整，造成代码很难看而且增加crash的风险
  * 统一注册之后，那么用的时候用字符串进行取值，从而达到代码和业务逻辑强烈变更的某种平衡

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
