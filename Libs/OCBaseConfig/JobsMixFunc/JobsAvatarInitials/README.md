# <span id="前言">JobsAvatarInitials</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、头像文字和底色](#behavior)
- [二、工程接入](#integration)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：9（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

## 一、<span id="behavior">头像文字和底色</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

去掉昵称首尾空白后，取第一个完整字符。英文字母显示大写，保留汉字、数字、旗帜和组合 Emoji。大写转换会产生多个字符时显示原字符。空昵称显示 `#`。

先对完整昵称做 Unicode NFKC 归一化，再以 `en_US_POSIX` 转小写，对 UTF-8 字节计算 32 位 FNV-1a。哈希映射到十种固定底色，空昵称取第十色。调用方可显示白字，并按界面配置头像尺寸与圆角。

## 二、<span id="integration">工程接入</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

`JobsAvatarInitials.h` 和 `JobsAvatarInitials.m` 由 `Libs` 同步目录编入 `JobsOCBaseConfigDemo` 主 target。朋友圈与联系人字母索引直接 `#import "JobsAvatarInitials.h"`，使用 `textForName:` 和 `backgroundColorForName:`。

从 `JobsOCBaseConfigDemo` Scheme 执行 `JobsOCBaseConfigDemoTests/JobsAvatarInitialsTests`。 [测试源码](../../../../Tests/ComponentStability/JobsAvatarInitials/JobsAvatarInitialsTests.m)

<a id="🔚" href="#前言">返回首页</a>
