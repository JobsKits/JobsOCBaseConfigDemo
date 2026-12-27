# [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 相关经验

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、C 语言指针](#jobs-toc-heading-2)
  - [1.1、C 语言特殊指针与有效性](#jobs-toc-heading-3)
  - [1.2、C 语言各种指针的声明与读法](#jobs-toc-heading-4)
  - [1.3、首元素指针、数组指针与指针数组](#array-pointers)
- [二、内存](#jobs-toc-heading-6)
  - [2.1、内存分布](#%E5%86%85%E5%AD%98%E5%88%86%E5%B8%83)
  - [2.2、内存中的数据](#jobs-toc-heading-8)
  - [2.3、内存表示](#jobs-toc-heading-9)
  - [2.4、内存对齐](#jobs-toc-heading-10)
- [三、数据结构](#jobs-toc-heading-11)
  - [3.1、数据结构总览](#jobs-toc-heading-12)
  - [3.2、各个数据结构的介绍](#jobs-toc-heading-13)
- [四、atomic 与 nonatomic](#jobs-toc-heading-14)
- [五、strong 与 copy](#jobs-toc-heading-15)
- [六、Objective-C / C Block](#jobs-toc-heading-16)
  - [6.1、类方法返回 Block 时的 self 与 weak/strong](#jobs-toc-heading-17)
- [七、常见锁](#jobs-toc-heading-18)
- [八、Objective-C 中的有序去重集合](#jobs-toc-heading-19)
- [九、属性、访问器与动态实现](#jobs-toc-heading-20)
- [十、Objective-C 的 copy](#jobs-toc-heading-21)
- [十一、Objective-C 关联对象（Associated Objects）](#jobs-toc-heading-22)
- [十二、UIViewController 视图生命周期](#jobs-toc-heading-23)
- [十三、序列化 VS 反序列化](#jobs-toc-heading-24)
- [十四、Objective-C 泛型与 KVC / KVO](#jobs-toc-heading-25)
  - [14.1、轻量级泛型的协变与逆变](#jobs-toc-heading-26)
  - [14.2、KVC（Key-Value Coding）与键值访问](#jobs-toc-heading-27)
  - [14.3、KVO（Key-Value Observing）与属性观察](#jobs-toc-heading-28)
  - [14.4、KVO 观察回调与取消注册](#jobs-toc-heading-29)
  - [14.5、KVC 与 KVO 的协作关系](#jobs-toc-heading-30)
    - [14.5.1、使用 KVC 会触发 KVO 吗？](#jobs-toc-heading-31)
    - [14.5.2、使用 KVO 必须主动调用 KVC 吗？](#jobs-toc-heading-32)
- [十五、RAC（ReactiveObjC）](#rac)
  - [15.1、冷信号与独立订阅](#jobs-toc-heading-34)
  - [15.2、热信号与事件回放](#jobs-toc-heading-35)
  - [15.3、共享上游与取消订阅](#jobs-toc-heading-36)
- [十六、MVP](#jobs-toc-heading-37)
- [十七、Objective-C 非正式协议](#jobs-toc-heading-38)
- [十八、Objective-C 与 JavaScript 交互](#jobs-toc-heading-39)
- [十九、Objective-C 依赖注入](#jobs-toc-heading-40)
- [二十、函数（方法）签名](#jobs-toc-heading-41)
- [二十一、函数重载与 Objective-C Selector](#jobs-toc-heading-42)
- [二十二、Objective-C 系统计时机制](#system-timers)
  - [22.1、系统计时接口对比](#jobs-toc-heading-44)
  - [22.2、回调时机与生命周期](#jobs-toc-heading-45)
    - [22.2.1、NSTimer](#jobs-toc-heading-46)
    - [22.2.2、GCD Timer](#jobs-toc-heading-47)
    - [22.2.3、CADisplayLink](#jobs-toc-heading-48)
    - [22.2.4、CFRunLoopTimerRef](#jobs-toc-heading-49)
  - [22.3、一次性延迟与后台任务](#jobs-toc-heading-50)
  - [22.4、倒计时与周期任务示例](#jobs-toc-heading-51)
- [二十三、Objective-C 多线程](#jobs-toc-heading-52)
  - [23.1、pthread](#jobs-toc-heading-53)
  - [23.2、NSThread](#jobs-toc-heading-54)
  - [23.3、GCD](#jobs-toc-heading-55)
  - [23.4、NSOperation](#jobs-toc-heading-56)
- [二十四、Objective-C Runtime 消息转发机制](#jobs-toc-heading-57)
- [二十五、+load 和 +initialize 的区别](#jobs-toc-heading-58)
- [二十六、objc\_msgSend 方法调用流程](#jobs-toc-heading-59)
- [二十七、Objective-C 数据持久化](#jobs-toc-heading-60)
  - [27.1、SQLite](#jobs-toc-heading-61)
  - [27.2、FMDB](#jobs-toc-heading-62)
  - [27.3、Realm](#jobs-toc-heading-63)
- [二十八、FAQ](#jobs-toc-heading-64)
- [二十九、其他](#jobs-toc-heading-65)
  - [29.1、时间复杂度与空间复杂度](#jobs-toc-heading-66)
  - [29.2、固态硬盘可以替代内存吗？](#jobs-toc-heading-67)
  - [29.3、雪花算法](#jobs-toc-heading-68)
  - [29.4、IPv6](#jobs-toc-heading-69)
  - [29.5、一个 IP 能有多少个端口？](#jobs-toc-heading-70)
  - [29.6、dylib](#dylib)
  - [29.7、开发与调试杂记](#jobs-toc-heading-72)
  - [29.8、参考资料与阅读约定](#jobs-toc-heading-73)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：2416（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）
>
> 本文整理 [**C**](https://www.open-std.org/jtc1/sc22/wg14/) 指针与内存、Objective-C 对象模型、Runtime、并发、持久化、网络和 [**UIKit**](https://developer.apple.com/documentation/uikit) 开发经验。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、C 语言指针 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

**先读声明，再判断能否访问。** 声明决定解引用后的类型。访问前还要确认指针已初始化、对象仍然存活、访问没有越界，并且类型和对齐符合要求。

### <span id="jobs-toc-heading-3" data-jobs-toc="v2">1.1、C 语言特殊指针与有效性 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 常用名称                     | 示例或成因                                                   | 如何判断和处理                                                                                                            |
| :--------------------------- | :----------------------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------ |
| **空指针**                   | <code><font color=red>int</font> *p = NULL;</code>           | 可以判空，不能解引用。`NULL` 是空指针常量宏，C 不保证空指针的内存表示全为零。                                             |
| **野指针**                   | 函数内的自动变量 <code><font color=red>int</font> *p;</code> | 未初始化时值不确定，连 <code><font color=red>if</font> (p)</code> 也不能用来检查。声明时给它有效地址或空指针。            |
| **悬空指针**（悬垂指针）     | `free(p)` 释放了对象，或局部对象已离开作用域                 | 原指针和指向同一对象的别名都失效。可给 `p` 重新赋值 `NULL`，其他别名仍不能用。                                            |
| **通用指针**（俗称万能指针） | <code><font color=red>void</font> *buf = malloc(30);</code>  | <code><font color=red>void</font> *</code> 是类型，也可能为空或悬空。确认分配成功、类型和边界后，再用合适的对象指针访问。 |

- **初始化看存储期。** 具有静态存储期的指针未显式初始化时会初始化为空指针。`free(NULL)` 无操作，解引用空指针访问对象会产生未定义行为。
- **通用指针只解决类型转换。** 在 C 中，保留限定符时，<code><font color=red>void</font> *</code> 和对象指针可以隐式互转。标准 C 不允许直接对 <code><font color=red>void</font> *</code> 做指针算术，也不保证它能存放函数指针。[**C++**](https://isocpp.org/) 从 <code><font color=red>void</font> *</code> 转回具体对象指针通常需要显式转换。

<details>
<summary><b>分配 30 字节，判空后写入字符串并释放</b> · C</summary>
<pre><code class="language-c"><font color=red>#include</font> &lt;stdio.h&gt;
<font color=red>#include</font> &lt;stdlib.h&gt;
<font color=red>#include</font> &lt;string.h&gt;&#10;
<font color=red>int</font> main(<font color=red>void</font>) {
    <font color=red>void</font> *buf = malloc(30);
    <font color=red>if</font> (buf == NULL) {
        <font color=red>return</font> EXIT_FAILURE;
    }&#10;
    <font color=red>char</font> *str = buf;
    memcpy(str, "Hello,World", <font color=red>sizeof</font> "Hello,World");
    puts(str);
    free(buf);
    buf = NULL;
    str = NULL;
    <font color=red>return</font> EXIT_SUCCESS;
}</code></pre>
</details>

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">1.2、C 语言各种指针的声明与读法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以下示例中，<code><font color=red>int</font> a = 10;</code>，<code><font color=red>int</font> *p = &amp;a;</code>。`&a` 取出变量的地址，`*p` 访问该地址上的整数。执行 `*p = 20;` 后，`a` 的值也变成了 `20`。

| 类别             | 声明                                                                                                                     | 怎么读                                                                                                                             |
| :--------------- | :----------------------------------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------------------------------------- |
| **普通指针**     | <code><font color=red>int</font> *p = &amp;a;</code>                                                                     | `p` 指向 `a`，初始时 `*p == 10`。                                                                                                  |
| **二级指针**     | <code><font color=red>int</font> **pp = &amp;p;</code>                                                                   | `pp` 指向指针变量 `p`。`*pp` 是 `p`，`**pp` 是 `a`。                                                                               |
| **字符串指针**   | <code><font color=red>char</font> str[] = "Hello,World";</code><br><code><font color=red>char</font> *pstr = str;</code> | `pstr` 指向首字符，数组以 `'\0'` 结尾。数组可写，字符串字面量不可修改。                                                            |
| **函数指针**     | <code><font color=red>void</font> (*pf)(<font color=red>void</font>) = myFunc;</code>                                    | 先声明 <code><font color=red>void</font> myFunc(<font color=red>void</font>);</code>，再用 `pf()` 调用这个无参数、无返回值的函数。 |
| **通用对象指针** | <code><font color=red>void</font> *raw = p;</code><br><code><font color=red>int</font> *q = raw;</code>                  | 在 C 中转回原类型后，`q` 和 `p` 指向同一个整数。                                                                                   |

<details>
<summary><b>用二级指针修改整数，再通过函数指针调用函数</b> · C</summary>
<pre><code class="language-c"><font color=red>#include</font> &lt;stdio.h&gt;&#10;
<font color=red>static</font> <font color=red>void</font> myFunc(<font color=red>void</font>) {
    puts("Hello,World");
}&#10;
<font color=red>int</font> main(<font color=red>void</font>) {
    <font color=red>int</font> a = 10;
    <font color=red>int</font> *p = &amp;a;
    <font color=red>int</font> **pp = &amp;p;
    printf("%d\n", **pp);
    **pp = 20;
    printf("%d\n", a);&#10;
    <font color=red>void</font> (*pf)(<font color=red>void</font>) = myFunc;
    pf();
    <font color=red>return</font> 0;
}</code></pre>
</details>

### 1.3、<span id="array-pointers">首元素指针、数组指针与指针数组</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**从变量名向外读。** 对于 <code><font color=red>int</font> arr[3] = {1, 2, 3};</code>，`arr` 在多数表达式中转换为 `&arr[0]`。`&arr` 则取整个数组的地址。

| 声明                                                         | 变量本身                                                    | 访问第二个元素         |
| :----------------------------------------------------------- | :---------------------------------------------------------- | :--------------------- |
| <code><font color=red>int</font> *p = arr;</code>            | **首元素指针**。`p + 1` 指向下一个整数。                    | `p[1]`                 |
| <code><font color=red>int</font> (*pa)[3] = &amp;arr;</code> | **数组指针**。`pa + 1` 跨过整个数组，落在尾后，不能解引用。 | `(*pa)[1]`             |
| <code><font color=red>int</font> *items[3];</code>           | **指针数组**。`items` 含三个指针，每个元素都能独立改指向。  | 初始化后读 `*items[1]` |

括号决定了 `*` 和 `[]` 的结合顺序。`(*pa)[3]` 先声明指针，`*items[3]` 先声明数组。将 `items` 各项依次初始化为对应元素的地址后，三种访问方式都读到 `2`。

<details>
<summary><b>对比三种访问方式，检查数组大小和指针步长</b> · C</summary>
<pre><code class="language-c"><font color=red>#include</font> &lt;assert.h&gt;
<font color=red>#include</font> &lt;stdio.h&gt;&#10;
<font color=red>int</font> main(<font color=red>void</font>) {
    <font color=red>int</font> arr[3] = {1, 2, 3};
    <font color=red>int</font> *p = arr;
    <font color=red>int</font> (*pa)[3] = &amp;arr;
    <font color=red>int</font> *items[3] = {&amp;arr[0], &amp;arr[1], &amp;arr[2]};&#10;
    assert(<font color=red>sizeof</font> *pa == 3 * <font color=red>sizeof</font> *p);
    assert(<font color=red>sizeof</font> items == 3 * <font color=red>sizeof</font> items[0]);
    <font color=red>for</font> (size_t i = 0; i &lt; 3; ++i) {
        assert(p[i] == (*pa)[i] &amp;&amp; p[i] == *items[i]);
        printf("%d %d %d\n", p[i], (*pa)[i], *items[i]);
    }
    <font color=red>return</font> 0;
}</code></pre>
</details>

参见 [**WG14 的 C11 公开草案 N1570**](https://www.open-std.org/jtc1/sc22/wg14/www/docs/n1570.pdf) 的 6.2.4（生存期）、6.3.2.1 和 6.3.2.3（数组和指针转换）、6.4.5（字符串字面量）、6.7.6 和 6.7.9（声明和初始化）、7.22.3（动态内存）。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">二、内存 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### 2.1、<span id="内存分布">内存分布</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

> 以 Apple 平台常见的进程虚拟地址空间为例。前四行是 Mach-O 映像中的常见内容，后三行是运行中的进程使用的内存。按用途分组，各区域没有固定的地址顺序。

| 区域                  | 常见内容                                                     | 生命周期与访问特点                                                                  |
| :-------------------- | :----------------------------------------------------------- | :---------------------------------------------------------------------------------- |
| **代码区**            | 编译后的机器指令，如 `__TEXT,__text`                         | 通常可读、可执行，禁止写入。随程序或动态库映射。                                    |
| **只读数据区**        | 字符串字面量、部分只读常量，如 `__TEXT,__cstring`            | 字面量不能修改。<font color=red>const</font> 限定访问方式，不能单凭它推断存储位置。 |
| **已初始化数据区**    | 具有非零初值的可写全局变量、静态局部变量，如 `__DATA,__data` | 初值通常来自文件。变量在函数返回后仍可保留上次写入的值。                            |
| **零初始化区（BSS）** | 未显式初始化或初值为零的静态存储期对象，如 `__DATA,__bss`    | 装载时按需提供零填充页，文件无需逐字节保存整段零值。                                |
| **堆（Heap）**        | `malloc`、`calloc` 等申请的动态存储                          | 生命周期由分配和释放决定。函数返回不会自动释放这块内存。                            |
| **内存映射区**        | 文件映射、共享库、匿名映射等                                 | 权限和共享方式由映射参数决定。堆分配器也可能使用匿名映射。                          |
| **线程栈（Stack）**   | 调用帧、需要存储的局部变量、保存的寄存器等                   | 每个线程有自己的栈，容量有限。函数返回时通常回收对应栈帧。                          |

**分清变量本身和它指向的对象。** 函数里的 <code><font color=red>int</font> *p = malloc(<font color=red>sizeof</font> *p);</code> 涉及两种存储期。局部变量 `p` 可能放在寄存器或栈上，分配成功后它指向的对象在动态存储中。返回指针可以把这块内存交给调用方管理，返回自动局部变量的地址则会留下悬空指针。

- **分配与释放要配对。** `malloc` / `calloc` 对应 `free`。C++ 中普通 <font color=red>new</font> 对应 <font color=red>delete</font>，<code><font color=red>new</font>[]</code> 对应 <code><font color=red>delete</font>[]</code>。Objective-C 的 ARC 管理对象引用，手动申请的 C 缓冲区仍要明确释放责任。
- **调用栈与数据结构。** 栈按后进先出组织，压栈和出栈都在栈顶进行，也适用于表达式求值和逆波兰式计算。参数和返回地址可能放在寄存器里，内联调用也可能没有独立栈帧。
- **地址要实测。** 地址空间布局随机化（ASLR）、加载器、分配器和 ABI 都会影响实际布局。堆不一定连续或向高地址增长，栈的增长方向也依平台而定。段与节的命名可查 [**Apple 的 Mach-O 格式说明**](https://developer.apple.com/library/archive/documentation/Performance/Conceptual/CodeFootprint/Articles/MachOOverview.html)。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">2.2、内存中的数据 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在当前 Apple 平台上，一个字节是 8 位，多字节整数按**小端序**存储。以 32 位无符号整数 `0x00123456` 为例，最低有效字节 `0x56` 放在最低地址。

| 地址偏移 | `+0`  | `+1`  | `+2`  | `+3`  |
| :------- | :---: | :---: | :---: | :---: |
| 小端序   | `56`  | `34`  | `12`  | `00`  |
| 大端序   | `00`  | `12`  | `34`  | `56`  |

跨平台代码用 `<limits.h>` 中的 `CHAR_BIT` 查询每字节的位数。要查看对象的实际字节，可通过 <code><font color=red>unsigned</font> <font color=red>char</font> *</code> 读取。

<details>
<summary><b>按地址从低到高打印整数的四个字节</b> · C</summary>
<pre><code class="language-c"><font color=red>#include</font> &lt;limits.h&gt;
<font color=red>#include</font> &lt;stdint.h&gt;
<font color=red>#include</font> &lt;stdio.h&gt;&#10;
<font color=red>int</font> main(<font color=red>void</font>) {
    <font color=red>_Static_assert</font>(CHAR_BIT == 8, "Requires 8-bit bytes");
    uint32_t value = 0x00123456;
    <font color=red>const</font> <font color=red>unsigned</font> <font color=red>char</font> *bytes = (<font color=red>const</font> <font color=red>unsigned</font> <font color=red>char</font> *)&amp;value;
    <font color=red>for</font> (size_t i = 0; i &lt; <font color=red>sizeof</font> value; ++i) {
        printf("%02X%c", (<font color=red>unsigned</font>)bytes[i], i + 1 == <font color=red>sizeof</font> value ? '\n' : ' ');
    }
    <font color=red>return</font> 0;
}</code></pre>
</details>

**起点相同，步长可以不同。** 以 <code><font color=red>int</font> arr[5];</code> 为例，结合[数组指针的声明](#array-pointers)看下面三种写法。

| 表达式             | 类型                                           | 加 1 时跨过的字节数                                                                                      |
| :----------------- | :--------------------------------------------- | :------------------------------------------------------------------------------------------------------- |
| `arr` 转换为指针后 | <code><font color=red>int</font> *</code>      | <code><font color=red>sizeof</font> arr[0]</code>                                                        |
| `&arr[0]`          | <code><font color=red>int</font> *</code>      | <code><font color=red>sizeof</font> arr[0]</code>                                                        |
| `&arr`             | <code><font color=red>int</font> (*)[5]</code> | <code><font color=red>sizeof</font> arr</code>，即 <code>5 * <font color=red>sizeof</font> arr[0]</code> |

在数组定义所在的作用域，<code><font color=red>sizeof</font> arr</code> 计算整个数组的大小。函数形参写作 <code><font color=red>int</font> arr[5]</code> 时，参数类型会调整为指针，在函数体中对这个参数使用 <font color=red>sizeof</font> 得到的是指针大小。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">2.3、内存表示 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

**同一串比特可以有不同的含义。** 当前 Apple 平台上的有符号整数采用二进制补码。把八个全为 1 的位解释为 8 位有符号整数得到 `-1`，解释为无符号整数则得到 `255`。读取对象时仍须遵守类型和对齐规则。

ASCII 把 `0…127` 映射到字符或控制码。下面比较存入一个字节后的结果。

| 内容       | 十六进制 |   二进制   | 十进制 | 按 ASCII 解读     |
| :--------- | :------: | :--------: | -----: | :---------------- |
| 字符 `'A'` |   `41`   | `01000001` |     65 | 大写 A            |
| 字符 `'9'` |   `39`   | `00111001` |     57 | 数字字符 9        |
| 数值 `9`   |   `09`   | `00001001` |      9 | 水平制表符 `'\t'` |

**字符个数与字节数。** UTF-8、UTF-16 的码元宽度不同，一个用户可见字符还可能由多个 Unicode 标量组成。[**Swift**](https://www.swift.org/) 的 `Character` 表示一个扩展字素簇。`MemoryLayout<Character>.size` 给出值本身的存储大小，编码后的字节数要从对应的编码视图读取。

<details>
<summary><b>查看字符 A 的 ASCII 值和 UTF-8 字节数</b> · Swift</summary>
<pre><code class="language-swift">let character: Character = "A"
let asciiValue = character.asciiValue
let utf8Bytes = String(character).utf8.count&#10;
print(asciiValue as Any) // Optional(65)
print(utf8Bytes)         // 1</code></pre>
</details>

**浮点数。** 当前 Apple 64 位平台通常使用下面两种 IEEE 754 格式。符号位决定正负，指数字段决定数量级，小数部分提供有效数字。表中只计实际存储的位，规格化数还有一位隐含的前导 1。

| 类型                          | 常见大小 | 格式     | 符号位 | 指数位 | 小数位 |
| :---------------------------- | -------: | :------- | -----: | -----: | -----: |
| <font color=red>float</font>  |   4 字节 | binary32 |      1 |      8 |     23 |
| <font color=red>double</font> |   8 字节 | binary64 |      1 |     11 |     52 |

C 标准允许其他实现。用 <code><font color=red>sizeof</font>(<font color=red>float</font>)</code>、<code><font color=red>sizeof</font>(<font color=red>double</font>)</code> 确认当前平台的大小，用 <code>&lt;<font color=red>float</font>.h&gt;</code> 查询精度和范围。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">2.4、内存对齐 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 比较项   | 结构体（<font color=red>struct</font>）        | 联合体（<font color=red>union</font>）               |
| :------- | :--------------------------------------------- | :--------------------------------------------------- |
| 成员布局 | 普通成员按声明顺序排列，中间或末尾可能有填充。 | 成员共用起始地址，存储空间重叠。                     |
| 大小     | 容纳全部成员及填充。                           | 至少容纳最大成员，末尾可能补齐。                     |
| 读取方式 | 可以同时使用多个成员。                         | 通常按最后写入的成员读取，用额外的标签记录当前成员。 |
| 常见用途 | 一条记录中的多个字段。                         | 同一位置按需存放不同类型的值。                       |

按常见 ABI，假设 <font color=red>char</font> 占 1 字节，<font color=red>int</font> 占 4 字节且按 4 字节对齐。依次声明 <code><font color=red>char</font> a</code>、<code><font color=red>int</font> b</code>、<code><font color=red>char</font> c</code> 时，**结构体占 12 字节**。成员偏移量为 `0、4、8`，`a` 后补 3 字节，末尾再补 3 字节，保证数组中的下一项仍满足对齐要求。

同样的条件下，联合体若包含 <code><font color=red>char</font> a[6]</code> 和 <code><font color=red>int</font> b</code>，最大成员占 6 字节，整体通常补齐到 8 字节。改成 9 字节的数组后通常补齐到 12 字节。

<details>
<summary><b>验证结构体偏移量和三种联合体的大小</b> · C</summary>
<pre><code class="language-c"><font color=red>#include</font> &lt;stddef.h&gt;
<font color=red>#include</font> &lt;stdio.h&gt;&#10;
<font color=red>struct</font> S1 {
    <font color=red>char</font> a;
    <font color=red>int</font> b;
    <font color=red>char</font> c;
};&#10;
<font color=red>union</font> U1 {
    <font color=red>char</font> a[6];
    <font color=red>int</font> b;
    <font color=red>char</font> c;
};&#10;
<font color=red>union</font> U2 {
    <font color=red>char</font> a[9];
    <font color=red>int</font> b;
    <font color=red>union</font> U1 nested;
};&#10;
<font color=red>union</font> U3 {
    <font color=red>char</font> a[7];
    <font color=red>int</font> b;
    <font color=red>union</font> U1 nested;
};&#10;
<font color=red>int</font> main(<font color=red>void</font>) {
    printf("S1 size=%zu align=%zu\n", <font color=red>sizeof</font>(<font color=red>struct</font> S1), <font color=red>_Alignof</font>(<font color=red>struct</font> S1));
    printf("offsets=%zu,%zu,%zu\n", offsetof(<font color=red>struct</font> S1, a),
           offsetof(<font color=red>struct</font> S1, b), offsetof(<font color=red>struct</font> S1, c));
    printf("U1=%zu U2=%zu U3=%zu\n", <font color=red>sizeof</font>(<font color=red>union</font> U1),
           <font color=red>sizeof</font>(<font color=red>union</font> U2), <font color=red>sizeof</font>(<font color=red>union</font> U3));
    <font color=red>return</font> 0;
}</code></pre>
</details>

**对齐由类型、ABI 和编译器共同决定。** C11 可用 <font color=red>_Alignof</font>，C++11 可用 <font color=red>alignof</font>，实际大小用 <font color=red>sizeof</font> 查询。结构体的存储位置取决于对象的存储期和分配方式。把地址传给函数不会改变它的存储位置。

<code><font color=red>#pragma</font> pack</code> 是编译器扩展。降低对齐要求可能带来非对齐访问和性能问题，取出成员地址后还可能违反目标类型的对齐要求。与二进制文件或网络协议互操作时，还要单独处理字节序和字段宽度。

<details>
<summary><b>限定 pack 的作用范围并恢复原有对齐设置</b> · C</summary>
<pre><code class="language-c"><font color=red>#pragma</font> pack(push, 1)
<font color=red>union</font> MyUnion {
    <font color=red>char</font> c;
    <font color=red>int</font> i;
    <font color=red>double</font> d;
};&#10;
<font color=red>struct</font> MyStruct {
    <font color=red>char</font> c;
    <font color=red>int</font> i;
    <font color=red>double</font> d;
};
<font color=red>#pragma</font> pack(pop)</code></pre>
</details>

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">三、数据结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">3.1、数据结构总览 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 一维线性结构

  | 数据结构               | 中文说明                     | 常见用途                       |
  | ---------------------- | ---------------------------- | ------------------------------ |
  | **数组 (Array)**       | 连续内存的元素集合，访问快   | 快速读取、固定大小数据         |
  | **链表 (Linked List)** | 一个个节点串起来，插入删除快 | 动态数据、频繁插入删除         |
  | **栈 (Stack)**         | 后进先出（LIFO）             | 函数调用、表达式计算、撤销操作 |
  | **队列 (Queue)**       | 先进先出（FIFO）             | 排队、任务调度                 |
  | **双端队列 (Deque)**   | 两头都能进出                 | 缓存、滑动窗口                 |

* 非线性结构

  | 数据结构                 | 中文说明                    | 常见用途                 |
  | ------------------------ | --------------------------- | ------------------------ |
  | **树 (Tree)**            | 每个节点有子节点，像家谱    | 搜索、分类、XML解析      |
  | **二叉树 (Binary Tree)** | 每个节点最多两个子节点      | 排序、搜索               |
  | **堆 (Heap)**            | 一种特殊的树，最大堆/最小堆 | 优先队列、Top K 问题     |
  | **Trie 树（字典树）**    | 专门用来处理字符串前缀的树  | 自动补全、拼写检查       |
  | **B 树/B+ 树**           | 多叉平衡树                  | 数据库、文件系统索引     |
  | **图 (Graph)**           | 节点+边，可有环             | 地图、社交关系、网络拓扑 |

* 杂项 & 复合结构

  | 数据结构                      | 中文说明                               | 常见用途             |
  | ----------------------------- | -------------------------------------- | -------------------- |
  | **哈希表 (Hash Table)**       | 键值对结构，查找超快                   | 字典、缓存、键值映射 |
  | **并查集 (Union-Find)**       | 用来快速判断“两个元素是否属于同一集合” | 网络连通性、分组     |
  | **布隆过滤器 (Bloom Filter)** | 用很小空间判断“某个值是否可能存在”     | 数据库、去重、缓存   |
  | **跳表 (Skip List)**          | 类似多层链表，查找效率接近平衡树       | Redis 内部、排序结构 |
  | **位图 (BitMap)**             | 用一堆 0/1 表示状态                    | 去重、统计、压缩存储 |

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">3.2、各个数据结构的介绍 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 树（Tree）

  | 工具/功能    | 说明                                                    |
  | ------------ | ------------------------------------------------------- |
  | 文件夹结构   | 操作系统的目录结构（C盘、D盘）就是树形的                |
  | UI 层级结构  | iOS / Android 的界面控件是树形排列的                    |
  | 搜索引擎索引 | 比如字典排序、拼音联想功能，用的是“字典树（Trie Tree）” |
  | 数据库索引   | 数据库如 MySQL 用“B+树”加快查找速度                     |
  | 游戏技能树   | 技能之间有父子关系，也是树                              |
  | 决策树（AI） | 机器学习里，决策树是一种模型结构                        |

* 链表（Linked List）

  | 工具/功能            | 说明                                                 |
  | -------------------- | ---------------------------------------------------- |
  | 音乐播放器的播放队列 | 一首接一首，可以随时插入/删除某一首歌                |
  | 操作系统的任务队列   | 比如打印任务，按顺序处理，每次取一个任务             |
  | 实现“栈”和“队列”     | 比如浏览器“后退/前进”，经常用链表实现                |
  | 内存管理系统         | 操作系统分配/回收内存，常用双向链表表示内存块        |
  | Undo/Redo 功能       | 像 Word 的“撤销”功能，背后是一个链表串着每一步的记录 |

* 图（Graph）

  | 工具/功能              | 说明                                                         |
  | ---------------------- | ------------------------------------------------------------ |
  | 地图导航（高德、百度） | 城市就是“点”，道路就是“边”，用图算法找最短路径，比如 Dijkstra 算法 |
  | 社交网络               | 每个人是一个“点”，好友关系是“边”，朋友圈背后是社交图结构     |
  | 游戏地图               | 游戏中的迷宫、路径选择，也是图                               |
  | 网络拓扑               | 网络设备的连接结构（比如服务器、交换机）就是图               |
  | 项目依赖管理           | 比如编译一个程序，不同模块之间有依赖关系，用图可以管理编译顺序 |
  | 知识图谱               | AI 和搜索引擎中的知识关联就是一个超大的图结构                |

* 哈希表（Hash Table）的本质

  * 本质是通过将键（key）映射到一个确定的位置（”哈希桶”或“槽位”）来实现高效的数据存储和检索；
    * **快速查找**：哈希表可以在平均情况下以常量时间复杂度（O(1)）进行查找、插入和删除操作。这是因为哈希函数将键转换成一个固定长度的值，使得每个键都有一个确定的位置，从而可以直接在该位置进行操作；
    * **均匀分布**：良好设计的哈希函数可以使键在哈希表中均匀分布，尽量减少哈希冲突的发生。哈希冲突是指不同的键经过哈希函数后映射到了同一个桶中，解决冲突的方法通常包括链地址法和开放地址法等；
    * **灵活性**：哈希表适用于各种类型的数据，可以存储键值对、对象等各种形式的数据；
    * **空间效率**：尽管哈希表可能会消耗一定的内存空间，但在大多数情况下，哈希表的空间效率是很高的，尤其是在数据量较大时；

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">四、<font color=red>atomic</font> 与 <font color=red>nonatomic</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>atomic</font> / <font color=red>nonatomic</font> 控制编译器合成访问器时是否提供**单次 getter 或 setter 调用的原子性**；未显式声明时，Objective-C 属性默认是 <font color=red>atomic</font>。
* <font color=red>atomic</font> 不等于“属性线程安全”，更不等于对象或业务逻辑线程安全：

  - <code><font color=red>self</font>.count += 1</code> 包含读取、计算、写入三个步骤，即使访问器是 <font color=red>atomic</font>，多个线程仍可能丢失更新。
  - 先读取一个集合再修改集合，是跨多次调用的复合操作，仍需要串行队列、锁、Actor 或其它同步策略。
  - 不应依赖某个 Runtime 版本内部使用的具体锁类型；这是实现细节，不属于公开 API 承诺。

* <font color=red>nonatomic</font> 不提供上述访问器级同步，开销更低，因此 UIKit 与大量业务属性通常使用 <font color=red>nonatomic</font>；真正的共享可变状态仍需在更高层明确同步。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">五、<font color=red>strong</font> 与 <font color=red>copy</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>copy</font> 是向对象发送 `copyWithZone:`，具体复制深度由类型实现决定，不能概括为“不可变对象浅复制，其它对象深复制”：

  - 不可变 Foundation 对象执行 <font color=red>copy</font> 时经常返回自身，这是安全的实现优化。
  - 可变 Foundation 对象执行 <font color=red>copy</font> 时通常得到不可变副本；执行 `mutableCopy` 才得到可变副本。
  - 集合的普通 <font color=red>copy</font> 通常只复制容器，元素仍是原对象；需要逐元素复制时必须明确实现。

* **可变字符串赋值后再修改原对象，两个属性有什么区别？**

  <details>
  <summary><b>比较可变字符串赋给两种属性后的结果</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
  <font color=red>@interface</font> MyClass : NSObject&#10;
  <font color=red>@property</font> (<font color=red>nonatomic</font>,<font color=red>strong</font>)NSString *strongString;
  <font color=red>@property</font> (<font color=red>nonatomic</font>,<font color=red>copy</font>)NSString *snapshotString;&#10;
  <font color=red>@end</font>&#10;
  <font color=red>@implementation</font> MyClass
  <font color=red>@end</font>&#10;
  <font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
      <font color=red>@autoreleasepool</font> {
          NSMutableString *mutableStr = [NSMutableString stringWithString:@"初始值"];&#10;
          MyClass *obj = [[MyClass alloc] init];
          obj.strongString = mutableStr; // 使用 strong 属性赋值
          obj.snapshotString = mutableStr;   // 使用 copy 属性赋值&#10;
          NSLog(@"修改前 - strongString: %@, snapshotString: %@", obj.strongString, obj.snapshotString);&#10;
          // 修改原来的 mutableStr 的值
          [mutableStr appendString:@" - 修改后"];&#10;
          NSLog(@"修改后 - strongString: %@, snapshotString: %@", obj.strongString, obj.snapshotString);
      };<font color=red>return</font> 0;
  }</code></pre>
  </details>

  | 时机 | `strongString` | `snapshotString` |
  | :--- | :--- | :--- |
  | 赋值后 | 初始值 | 初始值 |
  | 修改原字符串后 | 初始值 - 修改后 | 初始值 |

  <font color=red>strong</font> 保留同一个可变对象，外部修改会反映到属性上。<font color=red>copy</font> 在赋值时保存字符串快照。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">六、Objective-C / C Block <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **Block 的变量捕获**

  * **值捕获（Value Capture）**。普通自动局部变量在创建 Block 时按值捕获，外部后续给变量重新赋值不会改变已捕获的值。对对象指针，捕获的是指针值，对象内容仍可能改变。

  * **<font color=red>__block</font> 修饰符**：<font color=red>__block</font> 变量由词法作用域与引用它的 Block 共享存储。Block 内的修改会反映到外部作用域以及同一作用域创建的其它 Block；如果相关 Block 被复制到堆，运行时会保证这份共享存储继续有效。编译器常用转发结构实现该语义，但结构布局属于实现细节。

    * **共享局部变量**。用 <font color=red>__block</font> 声明后，外部和 Block 内部都能修改同一变量。

      <details>
      <summary><b>共享局部变量，观察外部修改</b> · Objective-C</summary>
      <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
      <font color=red>typedef</font> <font color=red>void</font> (^SimpleBlock)(<font color=red>void</font>);
      <font color=red>int</font> main(<font color=red>void</font>) {
          // 定义一个局部变量
          <font color=red>__block</font> <font color=red>int</font> count = 0;
          // 定义一个Block，并在Block内部使用count变量
          SimpleBlock block = ^{
              NSLog(@"Count inside block: %d", count);
          };
          // 修改count的值
          count = 10;
          // 调用Block
          block(); // 输出 Count inside block: 10
          <font color=red>return</font> 0;
      }</code></pre>
      </details>

    * **普通局部变量**。捕获后再修改原值，Block 仍读到创建时的副本。

      <details>
      <summary><b>按值捕获局部变量，观察初始值</b> · Objective-C</summary>
      <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
      <font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
          <font color=red>@autoreleasepool</font> {
              <font color=red>int</font> localCount = 10;
              // 定义一个 block，捕获了 localCount（值捕获）
              <font color=red>void</font> (^printLocalCount)(<font color=red>void</font>) = ^{
                  NSLog(@"localCount = %d", localCount);
              };
              // 修改局部变量
              localCount = 20;
              // 执行 block
              printLocalCount();  // 输出 localCount = 10（被捕获时的值）
          };<font color=red>return</font> 0;
      }</code></pre>
      </details>

  * **全局变量**由 Block 直接访问，不需要 <font color=red>__block</font>。

    <details>
    <summary><b>直接读取全局变量的最新值</b> · Objective-C</summary>
    <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;
    // 定义一个全局变量
    <font color=red>int</font> globalCount = 0;
    <font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
        <font color=red>@autoreleasepool</font> {
            // 定义一个 block，它使用了全局变量
            <font color=red>void</font> (^printGlobalCount)(<font color=red>void</font>) = ^{
                NSLog(@"globalCount = %d", globalCount);
            };
            // 初始输出
            printGlobalCount();  // 输出 globalCount = 0
            // 修改全局变量
            globalCount = 100;
            // 再次输出
            printGlobalCount();  // 输出 globalCount = 100
        };<font color=red>return</font> 0;
    }</code></pre>
    </details>

* ❤️**Block 的存储与逃逸**

  * Block 是 Objective-C 对象，但 Block 表达式最初位于全局区、栈还是随后被复制到堆，取决于捕获情况、ARC/MRC、优化和它是否逃逸当前作用域，不能统一写成“Block 都在堆上”。
  * 普通自动局部变量在 Block 表达式处按值捕获；<font color=red>__block</font> 变量使用共享存储，外部作用域和所有相关 Block 观察到同一份可变状态。
  * 在 ARC 下，把捕获局部状态的 Block 保存到 <font color=red>copy</font> 属性、强引用变量或由系统异步 API 持有时，编译器 / Runtime 会按需把它复制到堆。不要依赖私有类名或地址高低判断 Block 类型。

  * **Block 的三种常见存储形式**（参见[内存分布](#内存分布)）

    | 常见 Runtime 形态 | 典型来源                   | 生命周期要点                                      |
    | ---------------- | -------------------------- | ------------------------------------------------- |
    | Global Block     | 不捕获自动局部状态         | 静态存储期；<font color=red>copy</font> 通常仍返回同一对象             |
    | Stack Block      | 捕获自动局部状态的临时值   | 不能在定义作用域结束后继续以未拥有引用使用        |
    | Heap Block       | 栈 Block 被复制或自动逃逸  | 由 ARC / 所有者管理生命周期                       |

    > ✅ 建议：Block 属性使用 <font color=red>copy</font>，明确表达“保存一份可逃逸 Block”的语义，并兼容手动引用计数代码。ARC 下 <font color=red>strong</font> 通常也能正确持有 Block，但 <font color=red>assign</font> 绝对不能用于拥有 Block。

* **在 Block 内弱引用 <font color=red>self</font>**

  * <code><font color=red>__weak</font> <font color=red>typeof</font>(<font color=red>self</font>) weakSelf = <font color=red>self</font>;</code> 不增加 <font color=red>self</font> 的强引用计数；对象释放后，弱引用会自动清零。
  * 进入异步回调后，如果一次任务执行期间需要保证对象存活，可先把 `weakSelf` 提升为局部强引用，再判空。弱引用变量究竟位于哪个物理地址不是业务代码应依赖的语义。

* **<font color=red>__block</font> 的适用范围**

  > 以下声明无效，属性上应去掉 <font color=red>__block</font>。
  >
  > <pre><code class="language-objective-c"><font color=red>@property</font> (<font color=red>nonatomic</font>,<font color=red>copy</font>,<font color=red>nullable</font>) <font color=red>__block</font> <font color=red>void</font> (^completion)(NSString *result);</code></pre>
  >
  > * <font color=red>__block</font> 用于方法或函数中的自动局部变量，允许 Block 修改该变量的绑定。
  > * <font color=red>__block</font> 不能修饰 <font color=red>@property</font> 声明；这不是可移植或有效的属性写法。
  > * 属性的修饰符（<font color=red>copy</font>/<font color=red>strong</font>/<font color=red>weak</font>）负责对象引用计数；<font color=red>__block</font> 是捕获规则，和属性机制不搭界。放在属性上没有意义。

  * 真正需要 <font color=red>__block</font> 的场景：只有在**方法或函数内部**，想要在 block 内部改变一个外部局部变量时，才写 <font color=red>__block</font>

    <details>
    <summary><b>在回调中修改外部完成标记</b> · Objective-C</summary>
    <pre><code class="language-objective-c">- (<font color=red>void</font>)doSomething {
        <font color=red>__block</font> BOOL finished = NO;
        <font color=red>self</font>.completion = ^(NSString *r) {
            finished = YES;   // 可以改，因为用了 __block
        };
    }</code></pre>
    </details>

    <details>
    <summary><b>在回调内临时持有实例</b> · Objective-C</summary>
    <pre><code class="language-objective-c">/// 在 block 内避免循环引用：
    <font color=red>__weak</font> <font color=red>typeof</font>(<font color=red>self</font>) weakSelf = <font color=red>self</font>;
    <font color=red>self</font>.completion = ^(NSString *r) {
        <font color=red>__strong</font> <font color=red>typeof</font>(weakSelf) <font color=red>self</font> = weakSelf;
        <font color=red>if</font> (!<font color=red>self</font>) <font color=red>return</font>;
        <font color=red>self</font>.status = r;   // 正常走 setter
    };</code></pre>
    </details>

* **Block 属性推荐使用 <font color=red>copy</font>，不能使用 <font color=red>assign</font> 持有。**

  * 属性可直接声明为返回对象的 Block。

    <pre><code class="language-objective-c"><font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>copy</font>) <font color=red>id</font> (^loadBlock)(<font color=red>id</font> input);</code></pre>

  * 原因：Block 可能捕获自动局部状态并逃逸出当前作用域，属性需要对它建立所有权；<font color=red>assign</font> 既不复制也不持有，会留下悬垂引用。

    * **内存管理：** 使用 <font color=red>copy</font> 修饰符表达“属性拥有一份可逃逸的 Block”。如果传入的是栈 Block，setter 会复制到堆；如果已经是堆 Block 或全局 Block，则按该对象的复制语义处理。

    * **生命周期管理：** 通过使用 <font color=red>copy</font> 修饰符，可以保证 block 在被设置到属性时会被正确地复制，并且 block 的生命周期会由属性拥有。这有助于避免在 block 离开作用域后访问悬垂指针的问题。

    * **全局 Block 与捕获局部变量的 Block**

      <details>
      <summary><b>对比无捕获与有捕获的 Block</b> · Objective-C</summary>
      <pre><code class="language-objective-c">/// 不捕获自动局部状态，通常会形成全局 Block。
      <font color=red>void</font> (^globalBlock)(<font color=red>void</font>) = ^{
          NSLog(@"我是全局 Block");
      };&#10;
      /// 捕获自动局部变量后，表达式可能先形成栈 Block；
      /// 保存到 copy 属性或交给逃逸 API 时会按需复制。
      <font color=red>int</font> a = 10;
      <font color=red>void</font> (^capturingBlock)(<font color=red>void</font>) = ^{
          NSLog(@"a = %d", a);
      };</code></pre>
      </details>

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">6.1、类方法返回 Block 时的 <font color=red>self</font> 与 <code><font color=red>weak</font>/<font color=red>strong</font></code> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **类方法返回的 Block 如果只捕获类对象 <font color=red>self</font>，通常无需弱引用。**

在实例方法中，<font color=red>self</font> 指向当前实例；在类方法中，<font color=red>self</font> 指向接收这条类消息的 **Class 对象**。类方法虽然从元类的方法列表中查找，此时的 <font color=red>self</font> 仍是接收消息的类对象。

普通业务类注册进 Objective-C Runtime 后，**Class 对象通常与 App 进程同生命周期**。即使按 Block 强捕获对象引用的语义理解，也不会像普通实例那样因为这次捕获而被额外延长业务生命周期，因此不存在最常见的引用环：

```text
实例对象 -> 强持有 Block -> Block 强持有实例对象
```

类方法里用 <font color=red>self</font> 发送消息可以保留动态派发。子类继承该方法后，Block 内的调用也能命中子类的重写。例如下面的 Block 在执行时会读取接收类的名称。

<details>
<summary><b>从类方法返回读取类名的 Block</b> · Objective-C</summary>
<pre><code class="language-objective-c">+ (NSString *(^)(<font color=red>void</font>))nameProvider {
    <font color=red>return</font> ^NSString *{
        <font color=red>return</font> NSStringFromClass(<font color=red>self</font>);
    };
}</code></pre>
</details>

- 只有 Block 还捕获了普通实例或其它外部对象时，才继续分析这些对象的持有关系；“代码写在类方法里”不能替其它捕获对象自动排除循环引用。

| 场景                                                           | 是否需要 <code><font color=red>weak</font>/<font color=red>strong</font></code> | 判断重点                                       |
| -------------------------------------------------------------- | ------------------------------------------------------------------------------- | ---------------------------------------------- |
| 类方法返回 Block，只捕获 Class <font color=red>self</font>     | 通常不需要                                                                      | Class 对象与进程同生命周期，不是业务实例引用环 |
| 实例持有 Block，Block 又捕获该实例 <font color=red>self</font> | 通常需要                                                                        | 是否形成“实例 -> Block -> 实例”闭环            |
| 类方法返回 Block，但还捕获了外部实例                           | 视持有关系决定                                                                  | 分析被捕获实例，而不是只看类方法形式           |
| Block 只在当前调用中同步执行且不逃逸                           | 通常不需要                                                                      | 是否真的存在长期相互持有                       |

## <span id="jobs-toc-heading-18" data-jobs-toc="v2">七、常见锁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 互斥锁（Mutex, Mutual Exclusion Lock）：
  * 互斥锁是一种基本的锁，用于确保一次只有一个线程可以访问某资源。
  * 如果一个线程获得了锁，其他线程必须等待锁被释放。

* 读写锁（Read-Write Lock）：
  * 读写锁允许多个线程同时读取，**但写操作是排他的**，即在写操作进行时，其他读线程或写线程都要等待。

* 递归锁（Recursive Lock）：
  * 允许同一线程多次加锁，而不会导致死锁。
  * 递归锁对某些场景很有用，比如在递归函数中使用锁。

* 自旋锁（Spin Lock）：
  * 自旋锁是轻量级锁，**如果锁被占用，线程不会立即挂起，而是会不断尝试获取锁。**
  * 自旋等待会持续占用 CPU，并可能受到抢占与优先级反转影响；只有在底层、临界区极短且能证明收益的场景才可能合适。业务代码通常优先使用系统提供的互斥、`os_unfair_lock`、串行队列或更高层同步原语。

## <span id="jobs-toc-heading-19" data-jobs-toc="v2">八、Objective-C 中的有序去重集合 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [**Java**](https://dev.java/) 的 **LinkedHashSet** 按插入顺序遍历去重后的元素。在 Objective-C 中，可以按是否需要修改集合来选择对应类型。
- **NSOrderedSet** 是不可变有序集合，按索引访问，重复元素只保留一份。
- **NSMutableOrderedSet** 支持追加、按位置插入和移动元素。只在末尾追加新元素时，遍历顺序就是首次插入的顺序。

## <span id="jobs-toc-heading-20" data-jobs-toc="v2">九、属性、访问器与动态实现 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>@dynamic</font> 告诉编译器不要自动合成访问器，访问器会由运行时或其它机制提供；Core Data 的动态属性是典型场景。它不是“属性没有 getter / setter”，而是 getter / setter 的实现不由当前编译单元静态生成。
* Category 可以声明属性，但不会自动合成实例变量和访问器。使用关联对象保存值时，仍必须显式实现 getter / setter，或由其它动态机制提供实现。

## <span id="jobs-toc-heading-21" data-jobs-toc="v2">十、Objective-C 的 <font color=red>copy</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* Foundation 可变容器执行 <font color=red>copy</font> 时通常得到不可变容器；执行 `mutableCopy` 才得到新的可变容器。自定义类型的结果仍以其 `NSCopying` / `NSMutableCopying` 实现为准。

* 暴露的属性是 `NSString`、`NSArray`、`NSDictionary` 这些不可变类型；

* **`NSString` 属性选 <font color=red>copy</font> 还是 <font color=red>strong</font>？**

  * 对于 `NSString` 这样的不可变对象，通常建议使用 <font color=red>copy</font> 修饰符。

  * 不可变字符串执行 <font color=red>copy</font> 可以安全地返回自身，可变字符串会生成不可变快照。

  * 即使属性声明成 `NSString *`，<font color=red>strong</font> 也会保留传入的 `NSMutableString`。外部仍能修改它。

* 对外提供不可变快照时，使用 <font color=red>copy</font> 隔离传入的 `NSMutableString`、`NSMutableArray` 或 `NSMutableDictionary`。如果属性需要继续修改，保留可变对象或显式调用 `mutableCopy`。

  <pre><code class="language-objective-c"><font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>copy</font>) NSString *name; // 防止别人传 NSMutableString
  <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>copy</font>) NSMutableArray *list; // ❌ 不要这么写，会变 NSArray！</code></pre>

* `NSString *` 对象属性不应使用 <font color=red>assign</font>。<font color=red>assign</font> 不拥有对象，对象释放后会留下悬垂指针；字符串属性通常使用 <font color=red>copy</font>，同时获得生命周期所有权与可变字符串隔离。

  * <font color=red>copy</font> 本身不让多步业务访问自动线程安全；共享状态仍需单独同步。
  * 如果传入 `NSMutableString`，<font color=red>copy</font> 会保存不可变快照，外部后续修改不会影响属性值。

    <details>
    <summary><b>用字符串属性保存不可变快照</b> · Objective-C</summary>
    <pre><code class="language-objective-c"><font color=red>@interface</font> MyClass : NSObject&#10;
    <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>copy</font>) NSString *name;  // 推荐使用copy修饰符&#10;
    <font color=red>@end</font>&#10;
    <font color=red>@implementation</font> MyClass&#10;
    - (<font color=red>instancetype</font>)init {
        <font color=red>if</font> (<font color=red>self</font> = [<font color=red>super</font> init]) {
            NSString *mutableName = [NSMutableString stringWithString:@"Hello"];
            <font color=red>self</font>.name = mutableName;  // 使用copy修饰符后，name会保存一个不可变的NSString副本
        };<font color=red>return</font> <font color=red>self</font>;
    }&#10;
    <font color=red>@end</font></code></pre>
    </details>

* 可变数组作为关联值时，应使用 `OBJC_ASSOCIATION_RETAIN_NONATOMIC` 保持可变对象身份。使用 `OBJC_ASSOCIATION_COPY_NONATOMIC` 会按 Foundation 复制语义得到不可变 `NSArray`，后续可变操作会失败。

  <details>
  <summary><b>用关联对象保留可变数组</b> · Objective-C</summary>
  <pre><code class="language-objective-c">- (NSMutableArray *)btns {
      NSMutableArray *Btns = objc_getAssociatedObject(<font color=red>self</font>, _cmd);
      <font color=red>if</font> (!Btns) {
          Btns = NSMutableArray.array;&#10;
          objc_setAssociatedObject(<font color=red>self</font>,
                                   <font color=red>@selector</font>(btns),
                                   Btns,
                                   OBJC_ASSOCIATION_RETAIN_NONATOMIC);
      };<font color=red>return</font> Btns;
  }</code></pre>
  </details>

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十一、Objective-C 关联对象（Associated Objects） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 关联对象是 Objective-C Runtime 能力。**纯 Swift 类型没有对应的原生关联对象机制**；继承自 `NSObject` 并参与 Objective-C Runtime 的 Swift 对象，可以在满足互操作边界时调用这些 C API。

* 关联对象可以给现有对象附加额外状态，但 Category 声明的属性仍需显式实现访问器；

* 依赖于 Objective-C 运行时机制；

* 可以动态地将一个对象与一个 key 关联起来，然后在运行时根据这个 key 获取或设置关联值。key 的身份按指针值比较，通常使用静态变量地址、静态常量地址或 getter 的 `_cmd`，避免与其它关联项碰撞；

* 基本数据类型，需要包装成**NSNumber**进行存储

* 关联对象**不改变类的继承关系和实例变量布局**。Runtime 在对象之外管理附加状态，具体的关联表结构属于实现细节。
  * 导入 `<objc/runtime.h>` 头文件；
  * 创建一个 key，作为关联对象的唯一标识符。这个 key 是一个静态变量，通常是一个唯一的地址，你可以使用 <font color=red>static</font> 关键字来定义；
  * 使用 `objc_setAssociatedObject` 函数将对象与 key 关联起来，并设置关联的策略（如 `OBJC_ASSOCIATION_RETAIN` 或 `OBJC_ASSOCIATION_ASSIGN`）以及要关联的对象；
  * 使用 `objc_getAssociatedObject` 函数根据 key 获取关联的对象；
  * 清理单个关联值时，优先对同一个 key 传入 `nil`。`objc_removeAssociatedObjects` 会移除该对象的**全部**关联值，公共库或 Category 不应随意调用，以免清掉其它模块的数据；
  * `OBJC_ASSOCIATION_RETAIN_NONATOMIC` / `COPY_NONATOMIC` 中的 `NONATOMIC` 不提供跨多步业务操作的同步保证。

* **Block** 使用 `OBJC_ASSOCIATION_COPY_NONATOMIC`。

  <details>
  <summary><b>在分类中复制并保存通知回调</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;
  <font color=red>#import</font> &lt;objc/runtime.h&gt;&#10;
  <font color=red>@interface</font> NSNotificationCenter (NotificationCallback)
  <font color=red>@property</font>(<font color=red>nonatomic</font>,<font color=red>copy</font>)<font color=red>void</font> (^notificationCallback)(NSNotification *notification);
  <font color=red>@end</font>&#10;
  <font color=red>@implementation</font> NSNotificationCenter (NotificationCallback)&#10;
  <font color=red>static</font> <font color=red>void</font> *NotificationCallbackKey = &amp;NotificationCallbackKey;&#10;
  -(<font color=red>void</font> (^)(NSNotification *))notificationCallback {
      <font color=red>return</font> objc_getAssociatedObject(<font color=red>self</font>, NotificationCallbackKey);
  }&#10;
  -(<font color=red>void</font>)setNotificationCallback:(<font color=red>void</font> (^)(NSNotification *))notificationCallback {
      objc_setAssociatedObject(<font color=red>self</font>,
                               NotificationCallbackKey,
                               notificationCallback,
                               OBJC_ASSOCIATION_COPY_NONATOMIC);
  }&#10;
  <font color=red>@end</font></code></pre>
  </details>

* **对 Selector**：关联对象的 value 参数必须是 Objective-C 对象，因此可用 `NSStringFromSelector` 转成字符串保存，读取时再用 `NSSelectorFromString` 还原。<font color=red>存取策略：`OBJC_ASSOCIATION_COPY_NONATOMIC`</font>

  <details>
  <summary><b>把选择子转成字符串存取</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>#import</font> &lt;UIKit/UIKit.h&gt;
  <font color=red>#import</font> &lt;objc/runtime.h&gt;&#10;
  <font color=red>@interface</font> UIViewController (BaseVC)
  <font color=red>@property</font>(<font color=red>nonatomic</font>,<font color=red>assign</font>)SEL selector;
  <font color=red>@end</font>&#10;
  <font color=red>@implementation</font> UIViewController (BaseVC)&#10;
  <font color=red>static</font> <font color=red>void</font> *UIViewController_BaseVC_selector = &amp;UIViewController_BaseVC_selector;&#10;
  - (SEL)selector {
      NSString *selectorName = objc_getAssociatedObject(<font color=red>self</font>, UIViewController_BaseVC_selector);
      <font color=red>return</font> selectorName.length &gt; 0 ? NSSelectorFromString(selectorName) : NULL;
  }&#10;
  - (<font color=red>void</font>)setSelector:(SEL)selector {
      NSString *selectorName = selector ? NSStringFromSelector(selector) : nil;
      objc_setAssociatedObject(<font color=red>self</font>,
                               UIViewController_BaseVC_selector,
                               selectorName,
                               OBJC_ASSOCIATION_COPY_NONATOMIC);
  }&#10;
  <font color=red>@end</font></code></pre>
  </details>

* **标量**通过 **NSNumber** 装箱，使用 `OBJC_ASSOCIATION_RETAIN_NONATOMIC`。

  <details>
  <summary><b>存取布尔属性</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>#import</font> &lt;UIKit/UIKit.h&gt;
  <font color=red>#import</font> &lt;objc/runtime.h&gt;&#10;
  <font color=red>@interface</font> UIViewController (BaseVC)
  <font color=red>@property</font>(<font color=red>nonatomic</font>,<font color=red>assign</font>)BOOL setupNavigationBarHidden;
  <font color=red>@end</font>&#10;
  <font color=red>@implementation</font> UIViewController (BaseVC)&#10;
  <font color=red>static</font> <font color=red>char</font> UIViewController_BaseVC_setupNavigationBarHiddenKey;
  <font color=red>@dynamic</font> setupNavigationBarHidden;
  <font color=red>#pragma</font> mark —— <font color=red>@property</font>(<font color=red>nonatomic</font>,<font color=red>assign</font>)BOOL setupNavigationBarHidden;
  -(BOOL)setupNavigationBarHidden{
      BOOL SetupNavigationBarHidden = [objc_getAssociatedObject(<font color=red>self</font>, &amp;UIViewController_BaseVC_setupNavigationBarHiddenKey) boolValue];
      <font color=red>return</font> SetupNavigationBarHidden;
  }&#10;
  -(<font color=red>void</font>)setSetupNavigationBarHidden:(BOOL)setupNavigationBarHidden{
      objc_setAssociatedObject(<font color=red>self</font>,
                                 &amp;UIViewController_BaseVC_setupNavigationBarHiddenKey,
                               [NSNumber numberWithBool:setupNavigationBarHidden],
                               OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  }&#10;
  <font color=red>@end</font></code></pre>
  </details>

* **结构体**通过 **NSValue** 装箱，使用 `OBJC_ASSOCIATION_RETAIN_NONATOMIC`。

  <details>
  <summary><b>存取 CGRect 和 CGPoint</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>#import</font> &lt;UIKit/UIKit.h&gt;
  <font color=red>#import</font> &lt;objc/runtime.h&gt;&#10;
  <font color=red>@interface</font> UIViewController (BaseVC)
  <font color=red>@property</font>(<font color=red>nonatomic</font>,<font color=red>assign</font>)CGRect rect;
  <font color=red>@property</font>(<font color=red>nonatomic</font>,<font color=red>assign</font>)CGPoint point;
  <font color=red>@end</font>&#10;
  <font color=red>@implementation</font> UIViewController (BaseVC)&#10;
  <font color=red>static</font> <font color=red>char</font> UIViewController_BaseVC_rectKey;
  <font color=red>static</font> <font color=red>char</font> UIViewController_BaseVC_pointKey;&#10;
  - (CGRect)rect {
      NSValue *value = objc_getAssociatedObject(<font color=red>self</font>, &amp;UIViewController_BaseVC_rectKey);
      <font color=red>return</font> [value CGRectValue];
  }&#10;
  - (<font color=red>void</font>)setRect:(CGRect)rect {
      NSValue *value = [NSValue valueWithCGRect:rect];
      objc_setAssociatedObject(<font color=red>self</font>, &amp;UIViewController_BaseVC_rectKey, value, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  }&#10;
  - (CGPoint)point {
      NSValue *value = objc_getAssociatedObject(<font color=red>self</font>, &amp;UIViewController_BaseVC_pointKey);
      <font color=red>return</font> [value CGPointValue];
  }&#10;
  - (<font color=red>void</font>)setPoint:(CGPoint)point {
      NSValue *value = [NSValue valueWithCGPoint:point];
      objc_setAssociatedObject(<font color=red>self</font>, &amp;UIViewController_BaseVC_pointKey, value, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  }&#10;
  <font color=red>@end</font></code></pre>
  </details>

* **普通对象**需要保留原对象时，使用 `OBJC_ASSOCIATION_RETAIN_NONATOMIC`。

  <details>
  <summary><b>懒加载关联的导航按钮</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>#import</font> &lt;UIKit/UIKit.h&gt;
  <font color=red>#import</font> &lt;objc/runtime.h&gt;&#10;
  <font color=red>@interface</font> UIViewController (BaseVC)
  <font color=red>@property</font>(<font color=red>nonatomic</font>,<font color=red>strong</font>)UIBarButtonItem *backBtnCategoryItem;
  <font color=red>@end</font>&#10;
  <font color=red>@implementation</font> UIViewController (BaseVC)&#10;
  <font color=red>static</font> <font color=red>char</font> BaseVC_BackBtn_backBtnCategoryItemKey;
  <font color=red>@dynamic</font> backBtnCategoryItem;
  <font color=red>#pragma</font> mark —— <font color=red>@property</font>(<font color=red>nonatomic</font>,<font color=red>strong</font>)UIBarButtonItem *backBtnCategoryItem;
  -(UIBarButtonItem *)backBtnCategoryItem{
      UIBarButtonItem *BackBtnCategoryItem = objc_getAssociatedObject(<font color=red>self</font>, &amp;BaseVC_BackBtn_backBtnCategoryItemKey);
      <font color=red>if</font> (!BackBtnCategoryItem) {
          BackBtnCategoryItem = [[UIBarButtonItem alloc] initWithTitle:@"返回"
                                                                    style:UIBarButtonItemStylePlain
                                                                   target:nil
                                                                   action:NULL];
          [<font color=red>self</font> setBackBtnCategoryItem:BackBtnCategoryItem];
      };<font color=red>return</font> BackBtnCategoryItem;
  }&#10;
  -(<font color=red>void</font>)setBackBtnCategoryItem:(UIBarButtonItem *)backBtnCategoryItem{
      objc_setAssociatedObject(<font color=red>self</font>,
                                 &amp;BaseVC_BackBtn_backBtnCategoryItemKey,
                               backBtnCategoryItem,
                               OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  }&#10;
  <font color=red>@end</font></code></pre>
  </details>

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十二、`UIViewController` 视图生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 这不是固定“11 步、只执行一次”的线性流程。初始化路径取决于代码、Storyboard / Nib 和状态恢复；约束与布局回调可以在一次展示期间重复多次。

* 创建与加载：

  - `initWithNibName:bundle:`：常见的代码 / Nib 初始化入口。
  - `initWithCoder:`：通过 Storyboard、Nib 或归档解码创建时调用。
  - `awakeFromNib`：对象图从 Nib / Storyboard 解码完成后收到，不适用于所有代码创建路径。
  - `loadView`：控制器首次需要 `view` 且尚未加载时创建根视图；自定义实现时不能再访问 <code><font color=red>self</font>.view</code> 造成递归。
  - `viewDidLoad`：根视图加载完成后调用，适合一次性视图配置；视图被卸载后重新加载时仍可能再次调用。

* 展示与消失的典型顺序：

  - `viewWillAppear:` → `viewIsAppearing:` → `viewDidAppear:`
  - `viewWillDisappear:` → `viewDidDisappear:`

* 约束与布局：

  - `updateViewConstraints`、`viewWillLayoutSubviews`、`viewDidLayoutSubviews` 属于布局更新周期，可能因尺寸、约束、内容或安全区变化反复调用。
  - 不应假设它们只夹在某一次 `viewWillAppear:` 与 `viewDidAppear:` 之间，也不要在重复回调中不断叠加同一组约束。

## <span id="jobs-toc-heading-24" data-jobs-toc="v2">十三、序列化 VS 反序列化 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 序列化：将对象（如数组、字典、模型等）**转换为字节流（如 JSON、二进制、XML）**，用于持久化（保存到文件、磁盘）或传输（如网络）。
* 反序列化：将字节流（JSON、XML、二进制等）**还原成原始对象（如数组、字典、模型）**。

## <span id="jobs-toc-heading-25" data-jobs-toc="v2">十四、Objective-C 泛型与 KVC / KVO <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 轻量级泛型提供编译期类型检查。KVC 通过键名访问属性，KVO 观察属性变化，两者都要留意键路径是否合规。

### <span id="jobs-toc-heading-26" data-jobs-toc="v2">14.1、轻量级泛型的协变与逆变 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> Objective-C 轻量级泛型默认**不变**。即使 `NSString` 继承自 `NSObject`，两种类型对应的泛型实例也不能随意互换。定义泛型类时，可以按数据的流向声明协变或逆变。

| 关键字                                 | 中文含义 | 作用                           | 示例含义                                                   |
| -------------------------------------- | -------- | ------------------------------ | ---------------------------------------------------------- |
| <font color=red>__covariant</font>     | 协变     | 读取子类实例时可按父类接收     | `NSArray<NSString *> *` 可赋给 `NSArray<NSObject *> *`     |
| <font color=red>__contravariant</font> | 逆变     | 能处理父类的处理器也能接收子类 | `MyHandler<NSObject *> *` 可赋给 `MyHandler<NSString *> *` |

* 协变（<font color=red>__covariant</font>）—— 常用于只读容器，如 `NSArray`

  <details>
  <summary><b>将字符串容器作为对象容器读取</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>@interface</font> MyArray&lt;<font color=red>__covariant</font> ObjectType&gt; : NSObject
  <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>, <font color=red>readonly</font>) ObjectType object;
  <font color=red>@end</font>&#10;
  <font color=red>static</font> <font color=red>void</font> readArray(MyArray&lt;NSString *&gt; *strings) {
      MyArray&lt;NSObject *&gt; *objects = strings;
      NSLog(@"%@", objects.object);
  }</code></pre>
  </details>

* 逆变（<font color=red>__contravariant</font>）—— 常用于处理器/回调类，表示只写行为

  <details>
  <summary><b>把通用处理器用于字符串</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>@interface</font> MyHandler&lt;<font color=red>__contravariant</font> ObjectType&gt; : NSObject
  - (<font color=red>void</font>)handle:(ObjectType)obj;
  <font color=red>@end</font>&#10;
  <font color=red>static</font> <font color=red>void</font> handleString(MyHandler&lt;NSObject *&gt; *objects) {
      MyHandler&lt;NSString *&gt; *strings = objects;
      [strings handle:@"Hello"];
  }</code></pre>
  </details>

### <span id="jobs-toc-heading-27" data-jobs-toc="v2">14.2、KVC（Key-Value Coding）与键值访问 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* KVC 是通过字符串 key / key path **间接访问对象属性**的机制，不是“绕过 getter / setter 直接读写”：

  - `valueForKey:` 会先按 `get<Key>`、`<key>`、`is<Key>`、`_<key>` 等访问器模式查找。
  - `setValue:forKey:` 会先查找 `set<Key>:`、`_set<Key>:`。
  - 未找到访问器且 `+accessInstanceVariablesDirectly` 返回 `YES` 时，才按规定顺序查找实例变量；并非查找一个名为“属性 key”的独立运行时实体。
  - 最终仍未找到时，分别调用 `valueForUndefinedKey:` 或 `setValue:forUndefinedKey:`；默认实现抛出 `NSUndefinedKeyException`。

* key path 是由点分隔的一串 key，例如 `owner.address.street`。路径中的每一级对象都必须对对应 key 保持 KVC 合规。
* 标量和常见结构体可通过 KVC 访问，Foundation 会使用 `NSNumber` / `NSValue` 装箱或拆箱；给非对象标量设置 `nil` 时会进入 `setNilValueForKey:`。
* KVC 常用于 Cocoa Bindings、Core Data、KVO 和动态映射，但字符串 key 缺少普通属性访问的编译期检查，应集中管理并避免拼写错误。

### <span id="jobs-toc-heading-28" data-jobs-toc="v2">14.3、KVO（Key-Value Observing）与属性观察 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* KVO 是一种**观察者模式**的实现，它允许观察者监听另一个对象的 KVO 合规属性；
* KVO 不只由 `setValue:forKey:` 触发
  * 使用合规 setter（包括点语法）或 KVC setter 时，`NSObject` 默认提供自动变更通知；
  * 也可以通过 `willChangeValueForKey:` / `didChangeValueForKey:` 手动发送通知；
* <font color=red>**不是所有的类都支持KVO**</font>
  * 传统 Objective-C KVO 由 `NSObject` 提供基础实现；自定义对象通常通过继承 `NSObject` 并保持属性 KVC / KVO 合规来使用；
  * 一个常见的反例是 Core Graphics（Quartz）框架中的许多类型，如 CGPoint、CGSize、CGRect 等。这些类型是 C 语言结构体，而不是 OC 对象，因此它们不继承自 NSObject，并且不支持 KVO；
  * KVO 支持 KVC 支持的对象、标量和常见结构体类型，变化字典中的非对象值会被装箱；
  * 自动 KVO 依赖合规访问器。直接写实例变量通常绕过自动通知，除非调用方显式发送手动通知；
  * Apple 框架对象的某个属性是否支持 KVO，应以该属性文档明确说明为准，不能仅凭它继承自 `NSObject` 推断；
* 当被监听对象的某个属性发生变化时，注册了观察者的对象会收到通知，从而可以采取相应的操作；
* KVO的使用步骤：
  * 先注册观察者
  * 实现相应的观察方法
  * 当被观察的属性值变化时，观察者对象的观察方法会被调用
* 对于自定义类，按 Cocoa 命名约定声明并合成的普通属性通常自动 KVO 合规；依赖属性还需注册 dependent keys。

### <span id="jobs-toc-heading-29" data-jobs-toc="v2">14.4、KVO 观察回调与取消注册 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **`observeValueForKeyPath:ofObject:change:context:`**

- 使用传统 `addObserver:forKeyPath:options:context:` 注册观察时，观察者通过该方法接收变更；使用基于 Block 的观察 API 时不需要实现它；
- 当被观察对象的属性值发生变化时，系统会调用这个方法，并传递一些参数，包括被观察的属性的键路径、被观察的对象、属性的改变信息以及上下文信息；
- 根据[**Apple 的 KVO 注册与移除说明**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/KeyValueObserving/Articles/KVOBasics.html)，使用独立的 `context` 区分不同来源的通知。只移除已注册的观察关系，未知的上下文转交 <font color=red>super</font>。
- 本例由观察对象的持有者负责注册和移除。给属性赋值时同步触发回调，无需额外等待 Run Loop。

<details>
<summary><b>注册、响应并移除名称观察</b> · Objective-C</summary>
<pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
<font color=red>static</font> <font color=red>char</font> NameContext;&#10;
<font color=red>@interface</font> MyObject : NSObject
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>copy</font>) NSString *name;
<font color=red>@end</font>&#10;
<font color=red>@implementation</font> MyObject
<font color=red>@end</font>&#10;
<font color=red>@interface</font> Observer : NSObject
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) MyObject *obj;
<font color=red>@end</font>&#10;
<font color=red>@implementation</font> Observer&#10;
- (<font color=red>instancetype</font>)init {
    <font color=red>if</font> (<font color=red>self</font> = [<font color=red>super</font> init]) {
        <font color=red>self</font>.obj = [MyObject new];
        // 添加观察者
        [<font color=red>self</font>.obj addObserver:<font color=red>self</font>
                   forKeyPath:@"name"
                      options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld
                      context:&amp;NameContext];
        // 触发观察
        <font color=red>self</font>.obj.name = @"New Name";
    };<font color=red>return</font> <font color=red>self</font>;
}
// KVO 回调方法
- (<font color=red>void</font>)observeValueForKeyPath:(NSString *)keyPath
                      ofObject:(<font color=red>id</font>)object
                        change:(NSDictionary&lt;NSKeyValueChangeKey,<font color=red>id</font>&gt; *)change
                       context:(<font color=red>void</font> *)context {
    <font color=red>if</font> (context == &amp;NameContext) {
        NSLog(@"🔍 属性 name 发生变化: %@ → %@",
              change[NSKeyValueChangeOldKey],
              change[NSKeyValueChangeNewKey]);
    } <font color=red>else</font> {
        [<font color=red>super</font> observeValueForKeyPath:keyPath ofObject:object change:change context:context];
    }
}
// 记得移除观察者（dealloc 中）
- (<font color=red>void</font>)dealloc {
    [<font color=red>self</font>.obj removeObserver:<font color=red>self</font> forKeyPath:@"name" context:&amp;NameContext];
    NSLog(@"✅ 已移除观察者");
}&#10;
<font color=red>@end</font>
// 测试主函数
<font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
    <font color=red>@autoreleasepool</font> {
        Observer *observer = [[Observer alloc] init];
        (<font color=red>void</font>)observer;&#10;
    };<font color=red>return</font> 0;
}</code></pre>
</details>

### <span id="jobs-toc-heading-30" data-jobs-toc="v2">14.5、KVC 与 KVO 的协作关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-31" data-jobs-toc="v2">14.5.1、使用 KVC 会触发 KVO 吗？ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **可能触发，取决于该 key 是否启用自动通知。** `setValue:forKey:` 对 KVO 合规属性赋值时，默认会发出自动 KVO 通知；普通 setter / 点语法也同样可以触发。
* 直接写实例变量通常不会触发自动 KVO；关闭 `+automaticallyNotifiesObserversForKey:` 后，也必须由实现方手动配对调用 `willChangeValueForKey:` / `didChangeValueForKey:`。
* 读取操作 `valueForKey:` 本身不会产生“值已变化”的通知。

#### <span id="jobs-toc-heading-32" data-jobs-toc="v2">14.5.2、使用 KVO 必须主动调用 KVC 吗？ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **不需要。** KVO 要求被观察属性保持 KVC 合规，并使用 key path 标识属性，但调用方可以通过普通 setter 改值，观察者也可以直接使用回调 `change` 字典中的新旧值。
* KVC 是间接访问机制，KVO 是变更通知机制；二者共享 key / key path 约定并能协作，但不是“使用一个就必须显式调用另一个”。

  <details>
  <summary><b>用普通属性赋值触发观察通知</b> · Objective-C</summary>
  <pre><code class="language-objective-c">[object addObserver:<font color=red>self</font>
           forKeyPath:@"propertyName"
              options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld
              context:PropertyNameContext];&#10;
  object.propertyName = @"Alice"; // 合规 setter 默认触发 KVO，无需调用 setValue:forKey:</code></pre>
  </details>

## 十五、<span id="rac">RAC（ReactiveObjC）</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[**ReactiveObjC**](https://github.com/ReactiveCocoa/ReactiveObjC) 用 `RACSignal` 表示事件流。订阅者可以收到零个或多个 `next` 值，随后可能收到 `completed` 或 `error` 之一。订阅返回的 `RACDisposable` 用来取消这次订阅。下面的示例假设已导入 `<ReactiveObjC/ReactiveObjC.h>`。

**判断冷、热信号，先问两次订阅会启动几次上游工作，再问晚到的订阅者能否收到旧值。** 共享和回放是两个独立的问题。

| 情况                       | A 先订阅，B 较晚加入时会看到什么                                | 常见用法                      |
| :------------------------- | :-------------------------------------------------------------- | :---------------------------- |
| **冷信号**                 | A、B 各启动一次独立的序列。若每次都从 1 开始，两人各收到 1、2。 | 每个订阅独立发起请求          |
| **热信号，无回放**         | 在 1 和 2 之间加入 B，A 收到 1、2，B 只收到 2。                 | `RACSubject` 分发实时事件     |
| **热信号，回放最近一个值** | 在 1 和 2 之间加入 B，B 先收到缓存的 1，再和 A 一起收到 2。     | `RACReplaySubject` 容量设为 1 |

### <span id="jobs-toc-heading-34" data-jobs-toc="v2">15.1、冷信号与独立订阅 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`createSignal:` 的订阅 Block 在每次订阅时执行。把创建请求的代码放进这个 Block，订阅两次就会创建两次请求。若只是把已有任务接进来，任务本身仍可能共享。

<details>
<summary><b>订阅两次，观察两次启动日志</b> · Objective-C</summary>
<pre><code class="language-objective-c">RACSignal *numbers = [RACSignal createSignal:^RACDisposable *(<font color=red>id</font>&lt;RACSubscriber&gt; subscriber) {
    NSLog(@"启动序列");
    [subscriber sendNext:@1];
    [subscriber sendNext:@2];
    [subscriber sendCompleted];
    <font color=red>return</font> nil;
}];&#10;
[numbers subscribeNext:^(NSNumber *value) {
    NSLog(@"A %@", value);
}];
[numbers subscribeNext:^(NSNumber *value) {
    NSLog(@"B %@", value);
}];</code></pre>
</details>

### <span id="jobs-toc-heading-35" data-jobs-toc="v2">15.2、热信号与事件回放 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

普通 `RACSubject` 只把新值交给当时的订阅者。将下面的 `[RACSubject subject]` 换成 `[RACReplaySubject replaySubjectWithCapacity:1]`，就能观察到 B 收到最近一次缓存值的区别。

<details>
<summary><b>在两次发送之间加入订阅者 B</b> · Objective-C</summary>
<pre><code class="language-objective-c">RACSubject *events = [RACSubject subject];
[events subscribeNext:^(NSNumber *value) {
    NSLog(@"A %@", value);
}];
[events sendNext:@1];&#10;
[events subscribeNext:^(NSNumber *value) {
    NSLog(@"B %@", value);
}];
[events sendNext:@2];
[events sendCompleted];</code></pre>
</details>

### <span id="jobs-toc-heading-36" data-jobs-toc="v2">15.3、共享上游与取消订阅 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- **只做一次工作。** `publish` 或 `multicast:` 会创建 [**RACMulticastConnection**](https://github.com/ReactiveCocoa/ReactiveObjC/blob/master/ReactiveObjC/RACMulticastConnection.h)。让 A、B 先订阅 `connection.signal`，再调用 `connect`，两人就能共享一次上游订阅。对同步信号尤其要注意连接顺序。
- **按需回放。** `replayLast` 适合缓存最近状态。`replay` 会保留历史值，对持续产生事件的长寿命信号要注意内存开销。
- **区分事件源和观察关系。** 输入框的 `rac_textSignal`、KVO、通知和按钮事件都可以来自同一对象。每次订阅是否各自安装观察者，要看具体实现。
- **结束订阅。** 页面或复用对象不再需要结果时，调用 `dispose` 或用 `takeUntil:` 限定订阅寿命。若上游启动了异步任务，应在订阅 Block 返回的清理逻辑中取消任务。取消某一个下游订阅不一定会停止共享的上游。

## <span id="jobs-toc-heading-37" data-jobs-toc="v2">十六、MVP <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* MVP（**Model-View-Presenter**）模式是一种软件架构模式，用于设计和组织用户界面（UI）代码；
* 它是**基于MVC**（**Model-View-Controller**）模式的变种，**旨在解决 MVC 模式中 Controller 过于臃肿和难以测试的问题**；
* 在 MVP 模式中，UI 层被分为三个主要组件：
  * **Model（模型）**：Model 表示应用程序的数据和业务逻辑。它独立于 UI 和 Presenter，并**负责处理数据的获取、存储和处理**；
  * **View（视图）**：View 是用户界面的可视化部分，负责呈现数据给用户并接收用户的输入操作。View 应该尽量减少业务逻辑，并且**只负责 UI 的展示**；
  * **Presenter（呈现者）**：Presenter 充当了**View 和 Model 之间的中介**，负责协调用户界面和数据之间的交互。它接收来自 View 的用户输入，并根据需要更新 Model。同时，它也监听 Model 的变化，并相应地更新 View。**Presenter 通常包含了大部分业务逻辑**；
* MVP 模式的主要思想是**将 UI 逻辑从 View 中抽离出来，并将其交给 Presenter 处理**；
  * 这样可以使得 UI 更加简洁；
  * 可测试性更强；
  * 同时也降低了代码的耦合度，使得代码更易于维护和扩展；
* MVP 缺点：
  * **视图和 Presenter 之间的绑定**：视图和 Presenter 之间的交互通常需要通过接口或回调来实现，这会增加一些额外的代码和复杂性；
  * **繁琐**：相比于 MVVM，MVP 中需要手动进行数据绑定，因此可能会显得更加繁琐；

```text
UserModel.h/.m         // 模型（Model）
UserView.h/.m          // 视图（View）
UserPresenter.h/.m     // 主持人（Presenter）
ViewController.m       // 控制器，组合 View 和 Presenter
```

**<font color=red>M</font>odel（模型层）**

<details>
<summary><b>定义数据模型 UserModel</b> · Objective-C</summary>
<pre><code class="language-objective-c">// UserModel.h
<font color=red>@interface</font> UserModel : NSObject
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>copy</font>) NSString *name;
<font color=red>@end</font>&#10;
// UserModel.m
<font color=red>@implementation</font> UserModel
<font color=red>@end</font></code></pre>
</details>

**<font color=red>V</font>iew（视图层）**

<details>
<summary><b>构建用户视图 UserView</b> · Objective-C</summary>
<pre><code class="language-objective-c">// UserView.h
<font color=red>@class</font> UserView;
<font color=red>@protocol</font> UserViewDelegate &lt;NSObject&gt;
- (<font color=red>void</font>)userViewDidTapChangeName:(UserView *)view;
<font color=red>@end</font>&#10;
<font color=red>@interface</font> UserView : UIView
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>weak</font>) <font color=red>id</font>&lt;UserViewDelegate&gt; delegate;
- (<font color=red>void</font>)updateWithUserName:(NSString *)name;
<font color=red>@end</font>&#10;
// UserView.m
<font color=red>@interface</font> UserView ()
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) UILabel *nameLabel;
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) UIButton *changeButton;
<font color=red>@end</font>&#10;
<font color=red>@implementation</font> UserView&#10;
- (<font color=red>instancetype</font>)initWithFrame:(CGRect)frame {
    <font color=red>if</font> (<font color=red>self</font> = [<font color=red>super</font> initWithFrame:frame]) {
        _nameLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 100, 200, 30)];
        [<font color=red>self</font> addSubview:_nameLabel];&#10;
        _changeButton = [UIButton buttonWithType:UIButtonTypeSystem];
        _changeButton.frame = CGRectMake(20, 150, 100, 40);
        [_changeButton setTitle:@"改名" forState:UIControlStateNormal];
        [_changeButton addTarget:<font color=red>self</font> action:<font color=red>@selector</font>(changeNameTapped) forControlEvents:UIControlEventTouchUpInside];
        [<font color=red>self</font> addSubview:_changeButton];
    };<font color=red>return</font> <font color=red>self</font>;
}&#10;
- (<font color=red>void</font>)updateWithUserName:(NSString *)name {
    <font color=red>self</font>.nameLabel.text = [NSString stringWithFormat:@"用户名：%@", name];
}&#10;
- (<font color=red>void</font>)changeNameTapped {
    <font color=red>if</font> ([<font color=red>self</font>.delegate respondsToSelector:<font color=red>@selector</font>(userViewDidTapChangeName:)]) {
        [<font color=red>self</font>.delegate userViewDidTapChangeName:<font color=red>self</font>];
    }
}&#10;
<font color=red>@end</font></code></pre>
</details>

**<font color=red>P</font>resenter（业务逻辑层）**

<details>
<summary><b>由 UserPresenter 协调视图与模型</b> · Objective-C</summary>
<pre><code class="language-objective-c">// UserPresenter.h
<font color=red>#import</font> "UserView.h"
<font color=red>#import</font> "UserModel.h"&#10;
<font color=red>@interface</font> UserPresenter : NSObject &lt;UserViewDelegate&gt;
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) UserModel *model;
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>weak</font>) UserView *view;
- (<font color=red>instancetype</font>)initWithView:(UserView *)view;
- (<font color=red>void</font>)loadUser;
<font color=red>@end</font>&#10;
// UserPresenter.m
<font color=red>@implementation</font> UserPresenter&#10;
- (<font color=red>instancetype</font>)initWithView:(UserView *)view {
    <font color=red>if</font> (<font color=red>self</font> = [<font color=red>super</font> init]) {
        <font color=red>self</font>.view = view;
        <font color=red>self</font>.view.delegate = <font color=red>self</font>;
        <font color=red>self</font>.model = [UserModel new];
    };<font color=red>return</font> <font color=red>self</font>;
}&#10;
- (<font color=red>void</font>)loadUser {
    <font color=red>self</font>.model.name = @"Tom";
    [<font color=red>self</font>.view updateWithUserName:<font color=red>self</font>.model.name];
}&#10;
- (<font color=red>void</font>)userViewDidTapChangeName:(UserView *)view {
    <font color=red>self</font>.model.name = @"Jerry";
    [<font color=red>self</font>.view updateWithUserName:<font color=red>self</font>.model.name];
}&#10;
<font color=red>@end</font></code></pre>
</details>

**组合：ViewController**

<details>
<summary><b>在控制器中组装 MVP</b> · Objective-C</summary>
<pre><code class="language-objective-c">// ViewController.m
<font color=red>#import</font> "UserPresenter.h"
<font color=red>#import</font> "UserView.h"&#10;
<font color=red>@interface</font> ViewController ()
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) UserView *userView;
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) UserPresenter *presenter;
<font color=red>@end</font>&#10;
<font color=red>@implementation</font> ViewController&#10;
- (<font color=red>void</font>)viewDidLoad {
    [<font color=red>super</font> viewDidLoad];&#10;
    <font color=red>self</font>.userView = [[UserView alloc] initWithFrame:<font color=red>self</font>.view.bounds];
    [<font color=red>self</font>.view addSubview:<font color=red>self</font>.userView];&#10;
    <font color=red>self</font>.presenter = [[UserPresenter alloc] initWithView:<font color=red>self</font>.userView];
    [<font color=red>self</font>.presenter loadUser];
}&#10;
<font color=red>@end</font></code></pre>
</details>

## <span id="jobs-toc-heading-38" data-jobs-toc="v2">十七、Objective-C 非正式协议 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 非正式协议是早期 Objective-C 的历史做法：通常在 `NSObject` Category 中集中声明一组可选方法，但没有 <font color=red>@protocol</font> 带来的编译期类型检查和运行时协议对象。现代代码通常优先使用带 <font color=red>@optional</font> 方法的正式协议。

**非正式协议的特点包括**👇🏻

* 没有明确的接口：与正式协议不同，非正式协议没有明确定义的接口或者协议声明。它仅仅是一组方法的约定。

* 通过 Category 声明方法集合：非正式协议通常只声明约定，不提供对应 Category 实现；真正采用约定的类自行实现这些方法。

* 提供功能性约定：非正式协议提供了一种方式，允许多个类共享相同的方法集合，以实现类似的功能，而无需继承自同一个基类或者实现同一个正式协议。

* 灵活性和简洁性：非正式协议具有很高的灵活性，可以根据需要随时添加新的方法。它们通常用于描述一组相关的行为，而不是完整的类接口。

* `UITableViewDelegate` 与 `UITableViewDataSource` 都是用 <font color=red>@protocol</font> 声明的**正式协议**，不能作为非正式协议示例。

  <details>
  <summary><b>用分类声明可选数据源方法</b> · Objective-C</summary>
  <pre><code class="language-objective-c">/// 历史式非正式协议：只有 Category 方法声明，没有 @protocol 类型。
  <font color=red>@interface</font> NSObject (LegacyDataSource)&#10;
  - (NSInteger)legacy_numberOfItems;
  - (<font color=red>id</font>)legacy_itemAtIndex:(NSInteger)index;&#10;
  <font color=red>@end</font></code></pre>
  </details>

* 新代码优先改成正式协议，获得 <code><font color=red>id</font>&lt;ProtocolName&gt;</code> 类型约束、`conformsToProtocol:` 检查以及 <font color=red>@required</font> / <font color=red>@optional</font> 语义。

## <span id="jobs-toc-heading-39" data-jobs-toc="v2">十八、Objective-C 与 JavaScript 交互 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `WKWebView` 消息体可以是可桥接的 JSON 值（字符串、数字、数组、字典等），不只限于字符串。跨边界数据应保持可序列化，并对来源、结构和长度做校验。

* [**JavaScriptCore**](https://developer.apple.com/documentation/javascriptcore) 在 Objective-C 或 Swift 进程中执行 JavaScript。**JSContext** 提供执行环境，**JSValue** 在两端传递值。

  <details>
  <summary><b>在 JSContext 中计算两数之和</b> · Objective-C</summary>
  <pre><code class="language-objective-c">// 引入 JavaScriptCore 框架
  <font color=red>#import</font> &lt;JavaScriptCore/JavaScriptCore.h&gt;
  // 创建一个 JavaScriptContext 对象
  JSContext *context = JSContext.new;
  // 定义 JavaScript 函数
  NSString *jsCode = @"function add(x, y) { return x + y; }";
  [context evaluateScript:jsCode];
  // 调用 JavaScript 函数
  JSValue *addFunction = context[@"add"];
  JSValue *result = [addFunction callWithArguments:@[@10, @20]];
  // 获取结果
  NSInteger sum = [result toInt32];
  NSLog(@"Sum: %ld", (<font color=red>long</font>)sum); // 输出: Sum: 30</code></pre>
  </details>

* [**WKWebView**](https://developer.apple.com/documentation/webkit/wkwebview) 通过 `evaluateJavaScript:completionHandler:` 调用网页函数，通过 `WKScriptMessageHandler` 接收网页消息。示例加载应用内的 `index.html`，页面离开时移除消息处理器，解除强引用。

  <details>
  <summary><b>在 WKWebView 中收发消息</b> · Objective-C</summary>
  <pre><code class="language-objective-c">// ViewController.m&#10;
  <font color=red>#import</font> "ViewController.h"
  <font color=red>#import</font> &lt;WebKit/WebKit.h&gt;&#10;
  <font color=red>@interface</font> ViewController () &lt;WKNavigationDelegate,WKUIDelegate,WKScriptMessageHandler&gt;
  <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) WKWebView *webView;
  <font color=red>@end</font>&#10;
  <font color=red>@implementation</font> ViewController&#10;
  - (<font color=red>void</font>)viewDidLoad {
      [<font color=red>super</font> viewDidLoad];
      // 创建 WKWebView
      WKWebViewConfiguration *configuration = WKWebViewConfiguration.new;&#10;
      <font color=red>self</font>.webView = [WKWebView.alloc initWithFrame:<font color=red>self</font>.view.bounds configuration:configuration];
      <font color=red>self</font>.webView.navigationDelegate = <font color=red>self</font>;
      <font color=red>self</font>.webView.UIDelegate = <font color=red>self</font>;
      [<font color=red>self</font>.view addSubview:<font color=red>self</font>.webView];&#10;
      NSString *htmlPath = [NSBundle.mainBundle pathForResource:@"index" ofType:@"html"];
      NSString *htmlString = [NSString stringWithContentsOfFile:htmlPath
                                                       encoding:NSUTF8StringEncoding
                                                          error:nil];
      [<font color=red>self</font>.webView loadHTMLString:htmlString baseURL:nil];
  }&#10;
  - (<font color=red>void</font>)viewWillAppear:(BOOL)animated {
      [<font color=red>super</font> viewWillAppear:animated];
      [<font color=red>self</font>.webView.configuration.userContentController
          removeScriptMessageHandlerForName:@"myHandler"];
      [<font color=red>self</font>.webView.configuration.userContentController
          addScriptMessageHandler:<font color=red>self</font> name:@"myHandler"];
  }&#10;
  - (<font color=red>void</font>)viewWillDisappear:(BOOL)animated {
      [<font color=red>super</font> viewWillDisappear:animated];
      // WKUserContentController 会强持有 message handler，离开页面前解除注册。
      [<font color=red>self</font>.webView.configuration.userContentController
          removeScriptMessageHandlerForName:@"myHandler"];
  }&#10;
  - (<font color=red>void</font>)webView:(WKWebView *)webView
  didFinishNavigation:(WKNavigation *)navigation {
      // 页面加载完成后再调用页面中已经定义的 JavaScript。
      [<font color=red>self</font>.webView evaluateJavaScript:@"add(10, 20)"
                     completionHandler:^(<font color=red>id</font> result, NSError *error) {
          NSLog(@"result = %@, error = %@", result, error);
      }];
  }&#10;
  - (<font color=red>void</font>)dealloc {
      // 防御性清理；真正打破强引用环依赖上面的消失回调或弱代理。
      [<font color=red>self</font>.webView.configuration.userContentController
          removeScriptMessageHandlerForName:@"myHandler"];
  }&#10;
  // JS 调用 OC
  - (<font color=red>void</font>)userContentController:(WKUserContentController *)userContentController
        didReceiveScriptMessage:(WKScriptMessage *)message{
      <font color=red>id</font> messageBody = message.body;
      NSLog(@"Received message from JavaScript: %@", messageBody);
  }&#10;
  <font color=red>@end</font></code></pre>
  </details>

  <details>
  <summary><b>网页端调用原生消息处理器</b> · HTML</summary>
  <pre><code class="language-html">&lt;!-- index.html --&gt;&#10;
  &lt;!DOCTYPE html&gt;
  &lt;html lang="en"&gt;
  &lt;head&gt;
      &lt;meta charset="UTF-8"&gt;
      &lt;meta name="viewport" content="width=device-width, initial-scale=1.0"&gt;
      &lt;title&gt;JavaScript Objective-C Interactions&lt;/title&gt;
  &lt;/head&gt;
  &lt;body&gt;
      &lt;h1&gt;JavaScript Objective-C Interactions&lt;/h1&gt;&#10;
      &lt;button onclick="sendMessageToObjC()"&gt;Send Message to Objective-C&lt;/button&gt;&#10;
      &lt;script&gt;
          function add(x, y) {
              return x + y;
          }&#10;
          function sendMessageToObjC() {
              var message = "Hello from JavaScript!";
              window.webkit.messageHandlers.myHandler.postMessage(message); // 向 Objective-C 发送消息
          }
      &lt;/script&gt;
  &lt;/body&gt;
  &lt;/html&gt;</code></pre>
  </details>

## <span id="jobs-toc-heading-40" data-jobs-toc="v2">十九、Objective-C 依赖注入 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>**Objective-C 语言和 Cocoa 本身没有内置依赖注入容器，但可以通过构造器、属性或方法参数直接实现依赖注入；第三方容器只是可选的装配工具。**</font>

  > <span style="color:Blue; font-weight:bold;">**在这个示例中，`UserService` 类在构造函数中接受一个 `Logger` 对象作为参数，然后将其存储在实例变量中。这样，调用 `UserService` 的代码可以提供自己的 `Logger` 实例，从而实现了依赖注入。**</span>

  * **Logger.h：**

    <details>
    <summary><b>声明 Logger 日志接口</b> · Objective-C</summary>
    <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
    <font color=red>@interface</font> Logger : NSObject
    - (<font color=red>void</font>)log:(NSString *)message;
    <font color=red>@end</font></code></pre>
    </details>

  * **Logger.m：**

    <details>
    <summary><b>实现 Logger 日志输出</b> · Objective-C</summary>
    <pre><code class="language-objective-c"><font color=red>#import</font> "Logger.h"&#10;
    <font color=red>@implementation</font> Logger
    - (<font color=red>void</font>)log:(NSString *)message {
        NSLog(@"%@", message);
    }
    <font color=red>@end</font></code></pre>
    </details>

  * **UserService.h：**

    <details>
    <summary><b>声明 UserService 的注入入口</b> · Objective-C</summary>
    <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;
    <font color=red>#import</font> "Logger.h"&#10;
    <font color=red>@interface</font> UserService : NSObject&#10;
    <font color=red>@property</font>(<font color=red>nonatomic</font>, <font color=red>strong</font>) Logger *logger;
    - (<font color=red>instancetype</font>)initWithLogger:(Logger *)logger;
    - (<font color=red>void</font>)doSomething;&#10;
    <font color=red>@end</font></code></pre>
    </details>

  * **UserService.m：**

    <details>
    <summary><b>在初始化时传入 Logger</b> · Objective-C</summary>
    <pre><code class="language-objective-c"><font color=red>#import</font> "UserService.h"&#10;
    <font color=red>@implementation</font> UserService
    - (<font color=red>instancetype</font>)initWithLogger:(Logger *)logger {
        <font color=red>if</font> (<font color=red>self</font> = [<font color=red>super</font> init]) {
            <font color=red>self</font>.logger = logger;
        };<font color=red>return</font> <font color=red>self</font>;
    }&#10;
    - (<font color=red>void</font>)doSomething {
        // 使用依赖注入的 Logger 对象记录日志
        [<font color=red>self</font>.logger log:@"Something is done in UserService"];
    }&#10;
    <font color=red>@end</font></code></pre>
    </details>

## <span id="jobs-toc-heading-41" data-jobs-toc="v2">二十、函数（方法）签名 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

“签名”在不同语言里的含义并不完全相同，不能统一理解成“名称 + 参数名 + 返回值”：

- **C 函数类型**：由返回类型与有序参数类型列表共同决定；函数名和形参变量名不属于函数类型；
- **Objective-C 方法**：运行时派发身份是 `SEL`，也就是完整 Selector（包含每一段名称和冒号）。返回类型、参数类型和形参变量名都不属于 Selector；
- **Swift 函数 / 方法**：重载解析会综合基名、实参标签以及按顺序排列的参数类型。返回类型在部分上下文中也能参与解析，但不应只靠返回类型制造难以阅读的重载。

<pre><code class="language-objective-c">- (<font color=red>void</font>)updateUserWithName:(NSString *)name age:(NSInteger)age;</code></pre>

上例的 Selector 是 `updateUserWithName:age:`。把 `name`、`age` 这两个局部形参改名，不会改变 Selector；调整 Selector 片段、冒号数量或顺序，则会得到另一个方法。

## <span id="jobs-toc-heading-42" data-jobs-toc="v2">二十一、函数重载与 Objective-C Selector <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 方法重载（Overloading）通常是指：在同一作用域中声明多个同名方法，由编译器根据有序参数列表等信息选择具体实现。

- **Swift 支持重载**：实参标签、参数数量和按顺序排列的参数类型都可能区分重载。若两个参数类型完全相同且都省略实参标签，只交换局部形参名并不能形成新重载；

  <details>
  <summary><b>按参数类型与标签区分重载</b> · Swift</summary>
  <pre><code class="language-swift">class MathFunctions {
      // 方法重载：参数为两个整数
      func add(_ a: Int, _ b: Int) -&gt; Int {
          return a + b
      }&#10;
      // 方法重载：参数为三个整数
      func add(_ a: Int, _ b: Int, _ c: Int) -&gt; Int {
          return a + b + c
      }&#10;
      // 方法重载：参数为两个浮点数
      func add(_ a: Double, _ b: Double) -&gt; Double {
          return a + b
      }
  }&#10;
  let math = MathFunctions()&#10;
  // 调用不同的重载方法
  print("Sum of 2 and 3 is: \(math.add(2, 3))")
  print("Sum of 2, 3 and 4 is: \(math.add(2, 3, 4))")
  print("Sum of 2.5 and 3.5 is: \(math.add(2.5, 3.5))")</code></pre>
  </details>
- **Objective-C 不支持按参数类型或返回类型重载同一个 Selector**：可以通过设计不同的 Selector 片段表达不同语义，例如 `insertObject:atIndex:` 与 `insertObjects:atIndexes:`；
- **Dart 没有传统的同名参数重载**：通常使用可选参数、命名参数或不同方法名表达不同调用方式；
- **Java 支持重载**：按参数数量和有序参数类型列表区分；形参名和返回类型不能单独区分重载。只有交换后类型顺序真的发生变化时，才会形成不同签名，例如 `(String, int)` 与 `(int, String)`。

  <details>
  <summary><b>按有序参数类型区分重载</b> · Java</summary>
  <pre><code class="language-java">public class OverloadExample {
      // 方法重载：参数为两个整数
      public int add(int a, int b) {
          return a + b;
      }&#10;
      // 方法重载：参数为三个整数
      public int add(int a, int b, int c) {
          return a + b + c;
      }&#10;
      // 方法重载：参数为两个浮点数
      public double add(double a, double b) {
          return a + b;
      }&#10;
      public static void main(String[] args) {
          OverloadExample example = new OverloadExample();&#10;
          // 调用不同的重载方法
          System.out.println("Sum of 2 and 3 is: " + example.add(2, 3));
          System.out.println("Sum of 2, 3 and 4 is: " + example.add(2, 3, 4));
          System.out.println("Sum of 2.5 and 3.5 is: " + example.add(2.5, 3.5));
      }
  }</code></pre>
  </details>

## 二十二、<span id="system-timers">Objective-C 系统计时机制</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**先确定由谁调度回调，再选择计时 API。** 普通界面更新看 Run Loop，队列任务看 GCD，逐帧绘制看屏幕刷新。四种接口都无法保证硬实时执行，也不会让应用在挂起后继续运行。

### <span id="jobs-toc-heading-44" data-jobs-toc="v2">22.1、系统计时接口对比 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 接口                                                                                             | 调度方式                                 | 适用场景                   | 停止方式                   |
| :----------------------------------------------------------------------------------------------- | :--------------------------------------- | :------------------------- | :------------------------- |
| [**NSTimer**](https://developer.apple.com/documentation/foundation/timer)                        | 注册线程的 Run Loop 和指定模式           | 低频刷新、倒计时显示、轮播 | `invalidate`               |
| [**GCD Timer**](https://developer.apple.com/documentation/dispatch/dispatchsourcetimer)          | 向指定队列投递事件，不依赖 Run Loop      | 心跳、轮询、缓存维护       | `dispatch_source_cancel`   |
| [**CADisplayLink**](https://developer.apple.com/documentation/quartzcore/cadisplaylink)          | 配合显示刷新节奏，在注册的 Run Loop 回调 | 逐帧动画、绘制、交互插值   | `invalidate`               |
| [**CFRunLoopTimerRef**](https://developer.apple.com/documentation/corefoundation/cfrunlooptimer) | Core Foundation 的 Run Loop 和指定模式   | C 接口、上下文和底层互操作 | `CFRunLoopTimerInvalidate` |

### <span id="jobs-toc-heading-45" data-jobs-toc="v2">22.2、回调时机与生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-46" data-jobs-toc="v2">22.2.1、NSTimer <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 定时器只有在所属线程的 [**Run Loop**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/Multithreading/RunLoopManagement/RunLoopManagement.html) 运行且模式匹配时才会得到处理。默认模式下，滚动可能暂停刷新。需要在多种常用模式下继续处理时，可注册到 `NSRunLoopCommonModes`。
- 重复定时器按计划时间排期。错过多个周期时只触发一次，随后继续按原节奏排期。`tolerance` 允许系统在计划时间后延迟唤醒，线程阻塞还可能带来额外延迟。
- Run Loop 会持有定时器。定时器会持有 target 或复制回调 Block。弱捕获能避免持有页面，停止时仍应在注册线程调用 `invalidate`，再清空引用。

#### <span id="jobs-toc-heading-47" data-jobs-toc="v2">22.2.2、GCD Timer <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `dispatch_time` 基于系统运行时间，适合间隔调度。`dispatch_walltime` 适合指定日历时刻，系统时间调整会影响它的行为。
- `leeway` 给系统合并唤醒的余地。实际处理时间还取决于目标队列是否繁忙，不宜把容差当成最大误差。详见 [**Dispatch Source 接口说明**](https://github.com/apple-oss-distributions/libdispatch/blob/main/dispatch/source.h)。
- 新建的 Dispatch Source 配置好后激活一次。额外的挂起与恢复操作要配对。取消后不能再次激活，已在执行的回调也不会被强行中断。

#### <span id="jobs-toc-heading-48" data-jobs-toc="v2">22.2.3、CADisplayLink <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `timestamp` 对应上一帧的显示时间，`targetTimestamp` 预测下一帧的显示时间。动画按实际时间差计算进度，避免掉帧或刷新率变化时速度漂移。
- 首选帧率只是请求。实际帧率还受设备刷新率、系统功耗和温度等因素影响。回调中只做轻量更新，临时暂停可设置 `paused`，结束时调用 `invalidate`。

#### <span id="jobs-toc-heading-49" data-jobs-toc="v2">22.2.4、CFRunLoopTimerRef <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 它与 `NSTimer` 可以无缝桥接，共享 Run Loop 的调度约束。使用 C 接口可以直接指定模式、回调上下文和下次触发时间。
- 使用 `CFRunLoopTimerCreate` 创建时，要管理上下文及其保留、释放回调。失效和释放创建者持有的引用是两件事。

### <span id="jobs-toc-heading-50" data-jobs-toc="v2">22.3、一次性延迟与后台任务 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 需求                     | 接口                                                                                             | 限制                                           |
| :----------------------- | :----------------------------------------------------------------------------------------------- | :--------------------------------------------- |
| 延迟提交一次工作         | `dispatch_after`                                                                                 | 到期后向队列提交，队列忙时仍需等待。           |
| 延迟发送一次消息         | `performSelector:withObject:afterDelay:`                                                         | 依赖当前线程的 Run Loop 和匹配的模式。         |
| 应用挂起后择机刷新或维护 | [**BGTaskScheduler**](https://developer.apple.com/documentation/backgroundtasks/bgtaskscheduler) | 由系统决定是否以及何时调度，无法保证秒级准点。 |

**后台队列和应用后台执行是两回事。** 切换到工作队列只改变执行位置。应用被挂起时，普通定时器无法唤醒应用。

### <span id="jobs-toc-heading-51" data-jobs-toc="v2">22.4、倒计时与周期任务示例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

**倒计时要依据截止时间重算剩余秒数。** 对有固定到期时刻的验证码，每次刷新都用截止时间减去当前时间，回到前台时立即重算。若每次回调只把计数减一，主线程卡顿或应用挂起后就会显示错误的剩余时间。

下面两个示例均在 ARC 下使用，分别由示例中的对象持有计时器。启动和停止方法在主线程调用。倒计时示例用 `ceil` 向上取整，剩余不足一秒时仍显示一秒。

<details>
<summary><b>NSTimer 按截止时间刷新，结束时停止</b> · Objective-C</summary>
<pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;
<font color=red>#import</font> &lt;math.h&gt;&#10;
<font color=red>@interface</font> Countdown : NSObject&#10;
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) NSTimer *timer;
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>copy</font>) NSDate *deadline;&#10;
<font color=red>@end</font>&#10;
<font color=red>@implementation</font> Countdown&#10;
- (<font color=red>void</font>)stop {
    [<font color=red>self</font>.timer invalidate];
    <font color=red>self</font>.timer = nil;
}&#10;
- (<font color=red>void</font>)refresh {
    NSTimeInterval remaining = MAX(0, <font color=red>self</font>.deadline.timeIntervalSinceNow);
    NSLog(@"剩余 %.0f 秒", ceil(remaining));
    <font color=red>if</font> (remaining &lt;= 0) {
        [<font color=red>self</font> stop];
    }
}&#10;
- (<font color=red>void</font>)startUntil:(NSDate *)deadline {
    [<font color=red>self</font> stop];
    <font color=red>self</font>.deadline = deadline;
    <font color=red>__weak</font> Countdown *weakSelf = <font color=red>self</font>;
    <font color=red>self</font>.timer = [NSTimer timerWithTimeInterval:1.0
                                       repeats:YES
                                         block:^(NSTimer *timer) {
        Countdown *owner = weakSelf;
        <font color=red>if</font> (owner) {
            [owner refresh];
        } <font color=red>else</font> {
            [timer invalidate];
        }
    }];
    <font color=red>self</font>.timer.tolerance = 0.1;
    [[NSRunLoop mainRunLoop] addTimer:<font color=red>self</font>.timer forMode:NSRunLoopCommonModes];
    [<font color=red>self</font> refresh];
}&#10;
<font color=red>@end</font></code></pre>
</details>

<details>
<summary><b>GCD Timer 在串行队列上定期执行任务</b> · Objective-C</summary>
<pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
<font color=red>@interface</font> Poller : NSObject&#10;
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) dispatch_source_t source;&#10;
<font color=red>@end</font>&#10;
<font color=red>@implementation</font> Poller&#10;
- (<font color=red>void</font>)stop {
    <font color=red>if</font> (<font color=red>self</font>.source) {
        dispatch_source_cancel(<font color=red>self</font>.source);
        <font color=red>self</font>.source = nil;
    }
}&#10;
- (<font color=red>void</font>)start {
    [<font color=red>self</font> stop];
    dispatch_queue_t queue = dispatch_queue_create("example.poller", DISPATCH_QUEUE_SERIAL);
    dispatch_source_t source = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
    <font color=red>if</font> (!source) {
        <font color=red>return</font>;
    }
    dispatch_source_set_timer(source,
                              dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC),
                              NSEC_PER_SEC,
                              100 * NSEC_PER_MSEC);
    dispatch_source_set_event_handler(source, ^{
        NSLog(@"执行一次轮询");
    });
    <font color=red>self</font>.source = source;
    dispatch_activate(source);
}&#10;
- (<font color=red>void</font>)dealloc {
    <font color=red>if</font> (_source) {
        dispatch_source_cancel(_source);
    }
}&#10;
<font color=red>@end</font></code></pre>
</details>

## <span id="jobs-toc-heading-52" data-jobs-toc="v2">二十三、Objective-C 多线程 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-53" data-jobs-toc="v2">23.1、pthread <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **pthread（POSIX Threads）** 是跨平台的 C 语言线程 API，需要显式管理线程的生命周期、同步和互斥，避免死锁与数据竞争。
>
> * **线程创建和管理**： pthread 库允许程序员创建、销毁、等待和控制线程的执行。通过调用 pthread_create 函数，程序可以创建新的线程并指定线程执行的函数。程序还可以使用 pthread_join 函数等待线程的结束，并使用 pthread_exit 函数退出当前线程；
> * **线程同步**： pthread 提供了一系列的同步机制，如互斥锁（Mutex）、条件变量（Condition Variable）、信号量（Semaphore）等，可以用于多线程之间的同步和互斥操作。这些同步机制可以帮助程序员避免多个线程同时访问共享资源导致的竞态条件和数据不一致性问题；
> * **线程调度和优先级**： pthread 允许程序员设置线程的调度策略和优先级，以及控制线程的调度行为。程序员可以通过设置线程的属性来指定线程的调度策略和优先级，以及其他相关的属性；
> * **线程取消和退出**： pthread 允许程序员取消线程的执行，并在需要时优雅地退出线程。程序员可以使用 pthread_cancel 函数取消指定线程的执行，并使用 pthread_exit 函数主动退出当前线程；
> * **线程局部存储**： pthread 提供了线程局部存储（Thread-Specific Data，TSD）的机制，允许程序员为每个线程分配独立的存储空间。这些存储空间对于每个线程是私有的，可以用于存储线程特定的数据；

<details>
<summary><b>创建线程并等待线程结束</b> · C</summary>
<pre><code class="language-c">/// main.c
<font color=red>#include</font> &lt;stdio.h&gt;
<font color=red>#include</font> &lt;stdlib.h&gt;
<font color=red>#include</font> &lt;pthread.h&gt;
<font color=red>#include</font> &lt;string.h&gt;   // strerror
<font color=red>#include</font> &lt;unistd.h&gt;&#10;
<font color=red>static</font> <font color=red>void</font> *print_message(<font color=red>void</font> *arg) {
    <font color=red>const</font> <font color=red>char</font> *message = (<font color=red>const</font> <font color=red>char</font> *)arg;  // 传入的是字符串字面量，静态存储期，安全
    printf("子线程：%s\n", message);
    <font color=red>return</font> NULL;
}&#10;
<font color=red>int</font> main(<font color=red>void</font>) {
    pthread_t thread1, thread2;&#10;
    <font color=red>const</font> <font color=red>char</font> *msg1 = "线程1正在运行...";
    <font color=red>const</font> <font color=red>char</font> *msg2 = "线程2正在运行...";&#10;
    <font color=red>int</font> rc;&#10;
    rc = pthread_create(&amp;thread1, NULL, print_message, (<font color=red>void</font> *)msg1);
    <font color=red>if</font> (rc != 0) {
        fprintf(stderr, "创建线程1失败: %s\n", strerror(rc)); // pthread_* 返回错误码，不一定设置 errno
        exit(EXIT_FAILURE);
    }&#10;
    rc = pthread_create(&amp;thread2, NULL, print_message, (<font color=red>void</font> *)msg2);
    <font color=red>if</font> (rc != 0) {
        fprintf(stderr, "创建线程2失败: %s\n", strerror(rc));
        exit(EXIT_FAILURE);
    }&#10;
    pthread_join(thread1, NULL);
    pthread_join(thread2, NULL);&#10;
    puts("主线程：所有子线程执行完毕。");
    <font color=red>return</font> 0;
}</code></pre>
</details>

```bash
gcc main.c -pthread -o demo
```

### <span id="jobs-toc-heading-54" data-jobs-toc="v2">23.2、NSThread <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **NSThread** 提供面向对象的线程接口，适合需要直接控制线程生命周期的场景。
>
> * **线程创建和管理**： 使用 `NSThread` 类，您可以创建新的线程，并通过调用 `start` 方法来启动线程的执行。您可以在创建线程时指定线程执行的方法，并传递参数给该方法。通过 `isExecuting` 和 `isFinished` 等属性，您可以查询线程的执行状态；
> * **线程调度和优先级**： 可以通过 `qualityOfService` 表达任务意图；优先级最终仍由系统调度，不能用来保证执行顺序。`sleepForTimeInterval:` 只会让当前线程休眠；
> * **线程同步**： `NSThread` 并**没有提供专门的同步机制**，但您可以使用其他的同步机制，如互斥锁（`NSLock`）、条件变量（`NSCondition`）等，来确保多个线程之间的同步和互斥操作。您可以在不同的线程中使用这些同步机制来避免竞态条件和数据不一致性问题；
> * **线程退出**： 线程入口方法自然返回后即可结束。`+[NSThread exit]` 能终止当前线程，但会绕过常规调用栈返回路径，通常优先设计可协作退出的任务；
> * **线程局部存储**： 每个 `NSThread` 对象都提供 `threadDictionary`，可存放当前线程专属的数据。

<details>
<summary><b>创建并启动 NSThread</b> · Objective-C</summary>
<pre><code class="language-objective-c"><font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
    <font color=red>@autoreleasepool</font> {
        MyThreadTask *task = [[MyThreadTask alloc] init];
        // 创建并启动线程
        NSThread *thread = [[NSThread alloc] initWithTarget:task selector:<font color=red>@selector</font>(runTask:) object:@"Hello from thread!"];
        [thread start];
        // 主线程日志
        NSLog(@"🌍 主线程：%@", [NSThread currentThread]);
        // 仅为命令行演示保留进程；sleep 不是可靠的线程 join。
        [NSThread sleepForTimeInterval:1.0];
    };<font color=red>return</font> 0;
}&#10;
- (<font color=red>void</font>)runTask:(NSString *)message {
    NSLog(@"👤 子线程：%@，线程：%@", message, [NSThread currentThread]);
}</code></pre>
</details>

### <span id="jobs-toc-heading-55" data-jobs-toc="v2">23.3、GCD <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **GCD（Grand Central Dispatch）** 管理队列和执行任务的线程。限制并发数或表达任务依赖时，需要另外安排同步机制。
  * **队列（Dispatch Queues）**： GCD 使用队列来管理任务的执行。队列可以是串行队列（Serial Queue）或并发队列（Concurrent Queue）。串行队列中的任务按照 FIFO（先进先出）的顺序依次执行，而并发队列中的任务可以同时执行；
  * **任务（Blocks）**： 在 GCD 中，任务以块（Blocks）的形式表示。块是一段代码，可以在队列中异步或同步执行。您可以使用 GCD 提供的函数来创建并提交任务到队列中执行；
  * **同步和异步执行（Sync vs Async）**： 同步提交会等待任务完成；异步提交会尽快返回。异步只描述提交行为，任务最终在哪个线程执行取决于目标队列，提交到主队列的任务仍在主线程执行；
  * **主队列和全局队列（Main and Global Queues）**： 主队列是运行于主线程的串行队列；系统全局队列是并发队列，现代代码应通过 QoS 表达任务的重要性与响应需求；
  * **信号量（Dispatch Semaphores）**： GCD 提供了**信号量机制**，可以控制并发任务的数量。通过信号量，您可以限制同时执行的任务数量，避免过多的并发导致资源竞争或性能问题；
  * **调度组（Dispatch Groups）**： 调度组是一种用于管理多个任务的机制，它可以让您监视一组任务的完成状态。您可以使用调度组来等待一组任务全部完成后再执行其他操作，或者在一组任务完成时执行特定的处理；

* 线程组：`dispatch_group_t`
  * 允许等待一组任务完成后再执行其他操作；

  * 可以向线程组添加任务，并使用`dispatch_group_notify`方法来设置一个回调，该回调将在所有任务完成后被调用；

    <details>
    <summary><b>等待调度组内的任务全部完成</b> · Objective-C</summary>
    <pre><code class="language-objective-c">// 导入必要的头文件
    <font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
    <font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
        <font color=red>@autoreleasepool</font> {
            // 创建一个串行队列
            dispatch_queue_t queue = dispatch_queue_create("com.example.queue", DISPATCH_QUEUE_SERIAL);
            // 创建一个线程组
            dispatch_group_t group = dispatch_group_create();
            // 向线程组中添加任务
            dispatch_group_async(group, queue, ^{
                // 第一个异步任务
                NSLog(@"Task 1 started");
                sleep(2); // 模拟耗时操作
                NSLog(@"Task 1 completed");
            });
            dispatch_group_async(group, queue, ^{
                // 第二个异步任务
                NSLog(@"Task 2 started");
                sleep(3); // 模拟耗时操作
                NSLog(@"Task 2 completed");
            });
            // 设置一个回调，在所有任务完成后执行
            dispatch_group_notify(group, queue, ^{
                NSLog(@"All tasks completed");
            });
            // 等待线程组中的任务完成
            dispatch_group_wait(group, DISPATCH_TIME_FOREVER);
            NSLog(@"Main thread continues after all tasks completed");
        };<font color=red>return</font> 0;
    }
    /**
    创建了一个串行队列和一个线程组。
    然后，向线程组中添加了两个异步任务，并设置了一个回调，以便在所有任务完成后执行。
    最后，调用了dispatch_group_wait函数，使当前线程等待线程组中的任务完成。
    */</code></pre>
    </details>

* GCD 定时器的调度和取消见[系统计时机制](#system-timers)。

  > 在命令行程序中每秒触发一次，约十秒后取消并退出。

  * **OC.GCD.Timer**

    <details>
    <summary><b>启动 GCD 定时器并在十秒后取消</b> · Objective-C</summary>
    <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
    <font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
        <font color=red>@autoreleasepool</font> {
            // 创建DispatchSourceTimer对象
            dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER,
                                                             0,
                                                             0, dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0));
            // 设置定时器的初始时间、间隔和调度容差
            dispatch_source_set_timer(timer,
                                      dispatch_time(DISPATCH_TIME_NOW, 0),
                                      1ull * NSEC_PER_SEC,
                                      100ull * NSEC_PER_MSEC);
            // 设定定时器的执行任务
            dispatch_source_set_event_handler(timer, ^{
                // 这里是定时器触发时执行的任务
                NSLog(@"Timer fired!");
            });
            // 启动定时器
            dispatch_resume(timer);
            // 为了让程序不立即结束，可以让主线程等待一段时间
            // 这里只是为了演示目的，实际中你可能会有其他的需要
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW,
                                         (int64_t)(10.0 * NSEC_PER_SEC)),
                           dispatch_get_main_queue(), ^{
                // 取消定时器
                dispatch_source_cancel(timer);
                NSLog(@"Timer canceled!");
                // 退出程序
                exit(EXIT_SUCCESS);
            });
            // 保持命令行进程存活，GCD 定时器本身不依赖 Run Loop
            dispatch_main();
        };<font color=red>return</font> 0;
    }</code></pre>
    </details>

  * **Swift.GCD.Timer**

    <details>
    <summary><b>按秒调度并定时取消任务</b> · Swift</summary>
    <pre><code class="language-swift">import Foundation&#10;
    let timerQueue = DispatchQueue(label: "example.demo.timer")
    let timer = DispatchSource.makeTimerSource(queue: timerQueue)
    timer.schedule(deadline: .now(),
                   repeating: .seconds(1),
                   leeway: .milliseconds(100))
    timer.setEventHandler {
        print("Timer fired!")
    }
    timer.activate()&#10;
    DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(10)) {
        timer.cancel()
        print("Timer canceled!")
        exit(EXIT_SUCCESS)
    }&#10;
    // 仅供命令行 Demo 保持进程存活；App 中不要手动运行主 Run Loop。
    RunLoop.main.run()</code></pre>
    </details>

### <span id="jobs-toc-heading-56" data-jobs-toc="v2">23.4、[**NSOperation**](https://developer.apple.com/documentation/foundation/nsoperation) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> `NSOperation`（Swift 中为 `Operation`）把工作单元建模为对象，支持依赖、取消、优先级和状态观察；`NSOperationQueue` 负责调度这些工作。实现细节可能使用线程或系统并发设施，不应简单等同为“GCD 的面向对象封装”。
>
> `NSOperation` 是抽象基类。简单任务通常使用 `NSBlockOperation`，只有需要自定义执行、异步状态或取消逻辑时才子类化。
>
>   * **任务管理**： **NSOperation** 封装了一个执行任务的对象，可以用于执行各种类型的任务。您可以通过子类化 **NSOperation** 类，实现自定义的任务逻辑，并在其中执行所需的操作。
>   * **任务依赖**： **NSOperation** 提供了任务依赖的机制，允许您指定任务之间的依赖关系。这样，您可以确保某个任务在其依赖的所有任务完成后才开始执行。通过 `addDependency:` 方法，您可以为一个操作添加一个或多个依赖。
>   * **任务队列**： **NSOperationQueue** 负责调度和执行操作。`maxConcurrentOperationCount = 1` 可以限制同一时间只执行一个操作，但任务依赖仍应显式表达；
>   * **取消和暂停**： `cancel` 只设置取消状态，操作必须主动检查 `isCancelled` 并尽快结束；暂停队列只阻止尚未开始的操作继续调度，不会暂停已经运行的操作；
>   * **状态观察**： `isReady`、`isExecuting`、`isFinished` 和 `isCancelled` 等状态符合 KVO。自定义并发操作时必须正确维护这些状态。

* 使用 `NSBlockOperation`

  <details>
  <summary><b>创建并启动 NSBlockOperation</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
  <font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
      <font color=red>@autoreleasepool</font> {
          NSBlockOperation *operation = [NSBlockOperation blockOperationWithBlock:^{
              NSLog(@"🧵 执行任务，线程：%@", [NSThread currentThread]);
          }];
          // 也可以添加多个 block（并发执行）
          [operation addExecutionBlock:^{
              NSLog(@"📌 附加任务1，线程：%@", [NSThread currentThread]);
          }];
          [operation addExecutionBlock:^{
              NSLog(@"📌 附加任务2，线程：%@", [NSThread currentThread]);
          }];
          [operation start]; // 调用方会同步等待操作完成；不要假定所有 execution block 都固定在当前线程。
      };<font color=red>return</font> 0;
  }</code></pre>
  </details>

* 配合 `NSOperationQueue` 异步执行

  <details>
  <summary><b>把任务加入操作队列</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>#import</font> &lt;Foundation/Foundation.h&gt;&#10;
  <font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
      <font color=red>@autoreleasepool</font> {
          NSOperationQueue *queue = [[NSOperationQueue alloc] init];
          NSBlockOperation *op1 = [NSBlockOperation blockOperationWithBlock:^{
              NSLog(@"任务1 - %@", [NSThread currentThread]);
          }];
          NSBlockOperation *op2 = [NSBlockOperation blockOperationWithBlock:^{
              NSLog(@"任务2 - %@", [NSThread currentThread]);
          }];
          [queue addOperation:op1];
          [queue addOperation:op2];
          // 主线程等待一会以观察子线程输出
          [NSThread sleepForTimeInterval:1.0];
      };<font color=red>return</font> 0;
  }</code></pre>
  </details>

* 添加任务依赖关系

  <details>
  <summary><b>用依赖关系控制任务顺序</b> · Objective-C</summary>
  <pre><code class="language-objective-c">NSBlockOperation *downloadOp = [NSBlockOperation blockOperationWithBlock:^{
      NSLog(@"📥 下载完成");
  }];&#10;
  NSBlockOperation *processOp = [NSBlockOperation blockOperationWithBlock:^{
      NSLog(@"📦 处理完成");
  }];&#10;
  [processOp addDependency:downloadOp];&#10;
  NSOperationQueue *queue = [[NSOperationQueue alloc] init];
  [queue addOperations:@[downloadOp, processOp] waitUntilFinished:NO];</code></pre>
  </details>

* 自定义 NSOperation 子类（用于复杂任务）

  <details>
  <summary><b>实现自定义操作</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>@interface</font> MyOperation : NSOperation
  <font color=red>@end</font>&#10;
  <font color=red>@implementation</font> MyOperation&#10;
  - (<font color=red>void</font>)main {
      <font color=red>if</font> (<font color=red>self</font>.isCancelled) <font color=red>return</font>;
      NSLog(@"🔧 自定义任务运行中：%@", [NSThread currentThread]);
  }&#10;
  <font color=red>@end</font></code></pre>
  </details>

## <span id="jobs-toc-heading-57" data-jobs-toc="v2">二十四、Objective-C Runtime 消息转发机制 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> Objective-C 中的消息转发机制是一种在**运行时动态处理未知消息**的机制：<font color=red>**当一个对象接收到一个它无法识别的消息时，Objective-C 运行时系统会通过一系列的步骤来处理这个未知消息，并尝试找到合适的接收者来处理该消息**</font>。

消息转发机制一般分为三个阶段：

1. **动态方法解析（Dynamic Method Resolution）**：
   在这个阶段，Objective-C 运行时会调用类方法 `+resolveInstanceMethod:` 或 `+resolveClassMethod:`。通过这些方法，类有机会动态添加方法实现，从而使得接收到的消息可以被处理。如果方法解析成功，消息将被重发，重新执行；
2. **备用接收者（Fallback Recipients）**：
   如果动态方法解析失败，Objective-C 运行时会调用 `-forwardingTargetForSelector:` 方法，以寻找备用接收者来处理消息。在这个方法中，对象有机会返回另一个对象来处理该消息。如果返回了一个非空的对象，则消息将被转发到这个对象，而不再继续后续的步骤；
3. **完整消息转发（Complete Message Forwarding）**：
   如果备用接收者也无法处理消息，运行时会先通过 `-methodSignatureForSelector:` 获取方法签名。只有返回了有效签名，才会创建 `NSInvocation` 并调用 `-forwardInvocation:`。对象可以转发调用或自行处理；没有提供签名或最终没有处理消息时，通常会走到 `doesNotRecognizeSelector:` 并抛出异常。
   通过这三个阶段，Objective-C 运行时可以实现动态消息处理的能力，使得对象能够在运行时动态地处理未知消息，从而增强了语言的灵活性和动态性；

## <span id="jobs-toc-heading-58" data-jobs-toc="v2">二十五、`+load` 和 `+initialize` 的区别 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 对比项   | `+load`                                                                      | `+initialize`                                                                                                                                             |
| :------- | :--------------------------------------------------------------------------- | :-------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 触发时机 | 包含该类或分类的镜像被 Runtime 装载时                                        | 类第一次接收消息前按需触发                                                                                                                                |
| 调用对象 | 只自动调用直接实现 `+load` 的类或分类                                        | 类可以继承 `+initialize` 的实现，因此父类实现可能以不同子类作为 <font color=red>self</font> 被调用                                                        |
| 顺序保证 | 父类早于子类；分类在其所属类之后。不要依赖多个同级类或多个分类之间的私有顺序 | 先保证父类完成初始化，再初始化当前类                                                                                                                      |
| 调用特性 | Runtime 直接调用已登记的实现，不走常规继承查找                               | 通过消息机制触发，并由 Runtime 做线程同步                                                                                                                 |
| 使用建议 | 只做必须且极轻量的装载期工作，避免 I/O、锁等待和复杂依赖                     | 用 <code><font color=red>if</font> (<font color=red>self</font> == SomeClass.class)</code> 限定当前类的一次性初始化；现代业务单例通常优先 `dispatch_once` |

系统自动调用 `+load` 与业务代码主动发送 `load` 消息不是同一件事。也不要通过 Runtime 私有源码函数名或分类编译顺序建立业务约束，这些并非稳定 API。

## <span id="jobs-toc-heading-59" data-jobs-toc="v2">二十六、`objc_msgSend` 方法调用流程 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Objective-C 消息表达式由编译器按目标架构 ABI 生成调用序列。普通消息的核心入口可以理解为 `objc_msgSend(receiver, selector, ...)`；
- <font color=red>super</font> 保留当前接收者，指示编译器从当前方法所属类的父类开始查找实现。
- 结构体返回是否需要专用 `stret` 入口取决于架构和 ABI。现代代码应由编译器选择，不能写成“所有结构体返回都调用 `objc_msgSend_stret`”，更不应在业务代码里直接硬调这些底层入口；
- 快速路径会根据对象的类、Selector 与方法缓存查找 IMP；找不到时才进入较慢的方法查找、动态解析和消息转发流程；
- 直接把 `objc_msgSend` 当函数指针使用时，必须严格匹配真实方法 ABI；除 Runtime 工具代码外，优先使用正常 Objective-C 消息语法。

## <span id="jobs-toc-heading-60" data-jobs-toc="v2">二十七、Objective-C 数据持久化 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-61" data-jobs-toc="v2">27.1、[**SQLite**](https://sqlite.org/) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> - 零配置、嵌入式的关系型数据库引擎；
> - 提供 C API，跨平台，适用于移动端、本地缓存与中小型业务；
> - 数据量本身不是唯一瓶颈。索引、SQL、事务批处理、页大小和并发模型都会直接影响性能。

* **需要在Xcode项目中添加`libsqlite3.tbd`库**

  <details>
  <summary><b>打开 SQLite 数据库并执行 SQL</b> · Objective-C</summary>
  <pre><code class="language-objective-c"><font color=red>#import</font> &lt;sqlite3.h&gt;
  // 打开数据库连接
  sqlite3 *database;
  NSString *databasePath;&#10;
  NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
  NSString *documentsDirectory = [paths objectAtIndex:0];
  databasePath = [documentsDirectory stringByAppendingPathComponent:@"test.db"];&#10;
  <font color=red>if</font> (sqlite3_open([databasePath UTF8String], &amp;database) == SQLITE_OK) {
      NSLog(@"数据库打开成功！");
      // 创建表格
      <font color=red>const</font> <font color=red>char</font> *sqlStatement = "CREATE TABLE IF NOT EXISTS contacts (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, age INTEGER)";
      <font color=red>char</font> *errorMessage = NULL;
      <font color=red>if</font> (sqlite3_exec(database, sqlStatement, NULL, NULL, &amp;errorMessage) != SQLITE_OK) {
          NSLog(@"创建表格失败: %s", errorMessage);
          sqlite3_free(errorMessage);
      }
      // 插入数据
      <font color=red>const</font> <font color=red>char</font> *insertStatement = "INSERT INTO contacts (name, age) VALUES (?, ?)";
      sqlite3_stmt *compiledStatement = NULL;
      <font color=red>if</font> (sqlite3_prepare_v2(database, insertStatement, -1, &amp;compiledStatement, NULL) == SQLITE_OK) {
          sqlite3_bind_text(compiledStatement, 1, [@"John Doe" UTF8String], -1, SQLITE_TRANSIENT);
          sqlite3_bind_int(compiledStatement, 2, 30);&#10;
          <font color=red>if</font> (sqlite3_step(compiledStatement) != SQLITE_DONE) {
              NSLog(@"插入数据失败！");
          }
      }
      sqlite3_finalize(compiledStatement);
      compiledStatement = NULL;
      // 查询数据
      <font color=red>const</font> <font color=red>char</font> *selectStatement = "SELECT * FROM contacts";
      <font color=red>if</font> (sqlite3_prepare_v2(database, selectStatement, -1, &amp;compiledStatement, NULL) == SQLITE_OK) {
          <font color=red>while</font> (sqlite3_step(compiledStatement) == SQLITE_ROW) {
              <font color=red>int</font> contactID = sqlite3_column_int(compiledStatement, 0);
              NSString *name = [NSString stringWithUTF8String:(<font color=red>char</font> *)sqlite3_column_text(compiledStatement, 1)];
              <font color=red>int</font> age = sqlite3_column_int(compiledStatement, 2);
              NSLog(@"ID: %d, Name: %@, Age: %d", contactID, name, age);
          }
      }
      sqlite3_finalize(compiledStatement);
      // 关闭数据库连接
      sqlite3_close(database);
  } <font color=red>else</font> {
      NSLog(@"数据库打开失败！");
  }</code></pre>
  </details>

### <span id="jobs-toc-heading-62" data-jobs-toc="v2">27.2、[**FMDB**](https://github.com/ccgus/fmdb) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> - FMDB 是 SQLite 的 Objective-C 封装，仍然需要理解 SQL、事务和索引；
> - FMDB 不负责云端实时同步；同步协议、冲突处理和离线策略需要由业务或其他服务实现；
> - 不要跨线程随意共享同一个 `FMDatabase`。需要串行化数据库访问时使用 `FMDatabaseQueue`，并在队列内执行操作。

<details>
<summary><b>通过 FMDB 读写数据库</b> · Objective-C</summary>
<pre><code class="language-objective-c">// ViewController.m
<font color=red>#import</font> "ViewController.h"
<font color=red>#import</font> "FMDB.h"&#10;
<font color=red>@interface</font> ViewController ()
<font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) FMDatabase *database;
<font color=red>@end</font>&#10;
<font color=red>@implementation</font> ViewController&#10;
- (<font color=red>void</font>)viewDidLoad {
    [<font color=red>super</font> viewDidLoad];
    // 获取沙盒中数据库文件路径
    NSString *docsDir = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) objectAtIndex:0];
    NSString *databasePath = [docsDir stringByAppendingPathComponent:@"test.db"];
    // 初始化数据库
    <font color=red>self</font>.database = [FMDatabase databaseWithPath:databasePath];
    <font color=red>if</font> (!<font color=red>self</font>.database.open) {
        NSLog(@"Could not open database.");
        <font color=red>return</font>;
    }
    // 创建表格
    BOOL success = [<font color=red>self</font>.database executeUpdate:@"CREATE TABLE IF NOT EXISTS contacts (id INTEGER PRIMARY KEY, name TEXT, age INTEGER)"];
    <font color=red>if</font> (!success) {
        NSLog(@"Error creating table: %@", <font color=red>self</font>.database.lastErrorMessage);
    }
    // 插入数据
    success = [<font color=red>self</font>.database executeUpdate:@"INSERT INTO contacts (name, age) VALUES (?, ?)", @"John Doe", @(30)];
    <font color=red>if</font> (!success) {
        NSLog(@"Error inserting data: %@", <font color=red>self</font>.database.lastErrorMessage);
    }
    // 查询数据
    FMResultSet *resultSet = [<font color=red>self</font>.database executeQuery:@"SELECT * FROM contacts"];
    <font color=red>while</font> (resultSet.next) {
        NSString *name = [resultSet stringForColumn:@"name"];
        NSInteger age = [resultSet intForColumn:@"age"];
        NSLog(@"Name: %@, Age: %ld", name, (<font color=red>long</font>)age);
    }
    [resultSet close];
    // 更新数据
    success = [<font color=red>self</font>.database executeUpdate:@"UPDATE contacts SET age = ? WHERE name = ?", @(35), @"John Doe"];
    <font color=red>if</font> (!success) {
        NSLog(@"Error updating data: %@", <font color=red>self</font>.database.lastErrorMessage);
    }
    // 删除数据
    success = [<font color=red>self</font>.database executeUpdate:@"DELETE FROM contacts WHERE name = ?", @"John Doe"];
    <font color=red>if</font> (!success) {
        NSLog(@"Error deleting data: %@", <font color=red>self</font>.database.lastErrorMessage);
    }&#10;
    [<font color=red>self</font>.database close];
}&#10;
<font color=red>@end</font></code></pre>
</details>

### <span id="jobs-toc-heading-63" data-jobs-toc="v2">27.3、[**Realm**](https://github.com/realm) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> - Realm 是对象数据库，常规 CRUD 不直接使用 SQL，但仍需理解数据建模、迁移、线程隔离和事务；
> - Realm SDK 可用于本地持久化。原 [**Atlas Device Sync / App Services**](https://www.mongodb.com/docs/atlas/app-services/sync/configure/enable-sync/) 能力已进入停止服务流程，不能再把“内置实时同步”作为新项目选型结论；
> - 数据库选型应结合维护状态、团队经验、迁移成本、数据规模和查询模型评估，不宜写成无条件“强烈推荐”。

<details>
<summary><b>用 Realm 定义模型并读写对象</b> · Objective-C</summary>
<pre><code class="language-objective-c"><font color=red>#import</font> &lt;Realm/Realm.h&gt;&#10;
// 定义数据模型
<font color=red>@interface</font> Person : RLMObject
<font color=red>@property</font> NSString *name;
<font color=red>@property</font> NSInteger age;
<font color=red>@end</font>&#10;
<font color=red>@implementation</font> Person
<font color=red>@end</font>&#10;
<font color=red>int</font> main(<font color=red>int</font> argc, <font color=red>const</font> <font color=red>char</font> * argv[]) {
    <font color=red>@autoreleasepool</font> {
        // 创建 Realm 数据库实例
        RLMRealm *realm = [RLMRealm defaultRealm];&#10;
        // 执行数据库操作
        [realm transactionWithBlock:^{
            // 增加数据
            Person *person = Person.new;
            person.name = @"John";
            person.age = 30;
            [realm addObject:person];
            // 查询数据
            RLMResults&lt;Person *&gt; *persons = Person.allObjects;
            NSLog(@"Number of persons: %lu", (<font color=red>unsigned</font> <font color=red>long</font>)persons.count);
            <font color=red>for</font> (Person *person in persons) {
                NSLog(@"Name: %@, Age: %ld", person.name, (<font color=red>long</font>)person.age);
            }
            // 修改数据
            Person *firstPerson = persons.firstObject;
            <font color=red>if</font> (firstPerson) {
                firstPerson.age = 31;
                [realm deleteObject:firstPerson];
            }
        }];
    };<font color=red>return</font> 0;
}</code></pre>
</details>

## <span id="jobs-toc-heading-64" data-jobs-toc="v2">二十八、FAQ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>**如何用`UITableView`来处理大数据灌入的业务场景**</font>

  * 懒加载 + 分页机制

  * 复用`UITableViewCell`

  * 高度策略按复杂度选择：简单 Cell 可使用 self-sizing；复杂内容可缓存测量结果。不要把“全部提前计算高度”当成通用优化，先用 Instruments 确认瓶颈；

  * 分页 + 服务端下发数据摘要（点击进入详情页时，再请求完整数据）

      > **数据摘要**是一种让列表页展示内容**更快、更轻、更流畅**的后端策略。只返回必要信息，延迟加载重内容，是大数据 App 的核心优化技巧。

    | 模式       | 说明                                                         |
    | ---------- | ------------------------------------------------------------ |
    | ✅ 数据摘要 | 服务端只返回 ID、标题、缩略图、时间等基础字段，列表中快速展示 |
    | ❌ 数据全量 | 服务端返回完整详情（大图、多段文本、评论等），浪费带宽和内存 |

    | 客户端功能         | 后端返回字段设计建议               |
    | ------------------ | ---------------------------------- |
    | 快速显示缩略图     | 提供压缩图 URL（如 `thumbUrl`）    |
    | 快速显示摘要文本   | `summary` 字段提前拼接好           |
    | 页面优化滚动       | 每页数据量和字段长度限制在合理范围 |
    | 支持下拉刷新和续载 | 后端支持分页参数 `page`, `size`    |

  * 避免频繁 **`reloadData`**

    * 不要每次数据变动都 **`reloadData`**，优先使用：

      <pre><code class="language-objective-c">[tableView insertRowsAtIndexPaths:@[newIndexPath] withRowAnimation:UITableViewRowAnimationNone];</code></pre>

    * 数据源与 UI 更新应在主线程保持一致；切到主线程只保证线程正确，并不会降低 `reloadData` 本身的计算与布局成本；

  * 使用轻量 Model，避免大对象

    * 数据模型应只包含展示所需字段，避免将图片、富文本、数据库连接等塞入模型

  * 异步处理耗时任务

  * 预加载（可选）

    <details>
    <summary><b>滚动到列表末尾前加载下一页</b> · Objective-C</summary>
    <pre><code class="language-objective-c">- (<font color=red>void</font>)scrollViewDidScroll:(UIScrollView *)scrollView {
        NSIndexPath *lastVisibleIndexPath = [[<font color=red>self</font>.tableView indexPathsForVisibleRows] lastObject];
        <font color=red>if</font> (lastVisibleIndexPath.row &gt; <font color=red>self</font>.dataSource.count - 10) {
            [<font color=red>self</font> loadMoreData];
        }
    }</code></pre>
    </details>

  * 💥考虑使用 Diffable DataSource（iOS 13+）

    * iOS 13+ 可使用 `UITableViewDiffableDataSource` 统一快照与增量更新。它主要改善状态一致性和更新表达，实际性能仍取决于 diff 规模、Cell 成本和更新频率；

  * 💥替代方案（极大数据）如果数据量达到几万条甚至几十万条，可以考虑：

    * `UICollectionView` + `UICollectionViewCompositionalLayout`（适合多 Section、混合布局；数据分页仍由业务实现）

      > * 在 `UICollectionView` 中，**UICollectionViewCompositionalLayout** 是 Apple 从 **iOS 13** 引入的一种 **全新的布局系统**，全名是：**UICollectionViewCompositionalLayout**
      >
      > * **UICollectionViewCompositionalLayout**是一种模块化构建**UICollectionView**布局的`积木式`方式，让你用少量代码实现复杂结构，性能更好，灵活性极高。
      >
      > * ```text
      >   UICollectionViewCompositionalLayout
      >    └── Section（NSCollectionLayoutSection）
      >         └── Group（NSCollectionLayoutGroup）
      >              └── Item（NSCollectionLayoutItem）
      >   ```
      >
      > * <details>
      >   <summary><b>创建组合布局中的分组与区段</b> · Objective-C</summary>
      >   <pre><code class="language-objective-c">/// 必须使用 UICollectionViewCompositionalLayout 初始化
      >   /// 建议使用 UICollectionViewDiffableDataSource 配合使用（管理数据更方便）
      >   UICollectionViewCompositionalLayout *layout =
      >       [[UICollectionViewCompositionalLayout alloc] initWithSectionProvider:^NSCollectionLayoutSection *(NSInteger sectionIndex, <font color=red>id</font>&lt;NSCollectionLayoutEnvironment&gt; layoutEnvironment) {
      >       // 1. 定义每个 item 大小（宽占满，高为 44）
      >       NSCollectionLayoutSize *itemSize = [NSCollectionLayoutSize sizeWithWidthDimension:[NSCollectionLayoutDimension fractionalWidthDimension:1.0]
      >                                                                          heightDimension:[NSCollectionLayoutDimension absoluteDimension:44]];
      >       NSCollectionLayoutItem *item = [NSCollectionLayoutItem itemWithLayoutSize:itemSize];
      >       // 2. 定义 group（一行一个 item）
      >       NSCollectionLayoutSize *groupSize = [NSCollectionLayoutSize sizeWithWidthDimension:[NSCollectionLayoutDimension fractionalWidthDimension:1.0]
      >                                                                           heightDimension:[NSCollectionLayoutDimension absoluteDimension:44]];
      >       NSCollectionLayoutGroup *group = [NSCollectionLayoutGroup horizontalGroupWithLayoutSize:groupSize subitems:@[item]];
      >       // 3. 定义 section（一个 group 组成一个 section）
      >       NSCollectionLayoutSection *section = [NSCollectionLayoutSection sectionWithGroup:group];
      >       <font color=red>return</font> section;
      >   }];</code></pre>
      >   </details>
      >
      > * | 优点     | 说明                                   |
      >   | -------- | -------------------------------------- |
      >   | 灵活     | 横向滚动、瀑布流、嵌套布局都能轻松实现 |
      >   | 性能     | 系统原生布局方案；实际性能取决于层级、估算与 Cell 成本 |
      >   | 模块化   | Section 可以单独配置，多个样式共存     |
      >   | 简洁     | 少量代码即可定义复杂布局               |
      >   | iOS 原生 | 不需要三方库                           |

  * <font color=red>**Facebook**.`AsyncDisplayKit`（后改名为[**Texture**](https://github.com/TextureGroup/Texture)框架、开源、**高性能 iOS.UI 框架**）</font>

      > * 核心目标是把可并行的测量与绘制工作移出主线程，降低复杂列表的主线程压力；它不能保证所有场景都不掉帧。
      >
      > * [**Texture**](https://github.com/TextureGroup/Texture)和 **UIKit** 可以互相嵌套、协同使用。你可以把 **Node** 嵌入 **UIKit** 视图中，也可以把 **UIView** 添加进 **Node** 树中。
      >
      >   <details>
      >   <summary><b>把 Texture 节点嵌入 UIKit</b> · Objective-C</summary>
      >   <pre><code class="language-objective-c">/// Node 嵌入 UIKit（常用）&#10;
      >   /// node.view 是延迟生成的 UIView，只有访问时才真正创建。
      >   ASDisplayNode *node = [[ASDisplayNode alloc] init];
      >   node.frame = CGRectMake(10, 100, 200, 50);
      >   node.backgroundColor = UIColor.redColor;&#10;
      >   [<font color=red>self</font>.view addSubview:node.view]; // ✅ node.view 就是实际的 UIView</code></pre>
      >   </details>
      >
      >   <details>
      >   <summary><b>在节点中承载 UIKit 视图</b> · Objective-C</summary>
      >   <pre><code class="language-objective-c">/// UIView 嵌入 Node（不推荐。如需）&#10;
      >   UILabel *label = [[UILabel alloc] init];
      >   label.text = @"传统 UILabel";
      >   /// initWithViewBlock: 的机制允许将任何 UIKit 控件包装成一个 Node
      >   ASDisplayNode *node = [[ASDisplayNode alloc] initWithViewBlock:^UIView * <font color=red>_Nonnull</font>{
      >       <font color=red>return</font> label;
      >   }];</code></pre>
      >   </details>
      >
      >   <details>
      >   <summary><b>嵌套节点控制器和视图控制器</b> · Objective-C</summary>
      >   <pre><code class="language-objective-c">/// 控制器级别互相嵌套
      >   /// ASViewController 是 UIViewController 的子类，可以当成普通 VC 使用
      >   ASViewController *vc = [[ASViewController alloc] initWithNode:rootNode];
      >   [<font color=red>self</font>.navigationController pushViewController:vc animated:YES];</code></pre>
      >   </details>
      >
      > * Texture 以 **Node** 作为主要抽象，并提供常见 UIKit 控件的对应节点；不是所有 UIKit 类型都存在一一等价替代。
      >
      >   | UIKit 类             | Texture 对应类（Node）                        | 说明                                |
      >   | -------------------- | --------------------------------------------- | ----------------------------------- |
      >   | `UIView`             | `ASDisplayNode`                               | 所有 Node 的基类，代表可渲染视图    |
      >   | `UILabel`            | `ASTextNode`                                  | 异步文本节点，支持富文本，异步绘制  |
      >   | `UITextView`         | `ASTextNode` + `userInteractionEnabled = YES` | 支持文本交互                        |
      >   | `UIButton`           | `ASButtonNode`                                | 支持异步文本、图片的按钮            |
      >   | `UIImageView`        | `ASImageNode`                                 | 异步图片节点，支持本地和网络图片    |
      >   | `UITableView`        | `ASTableNode`                                 | 异步表格列表，内部是 UITableView    |
      >   | `UICollectionView`   | `ASCollectionNode`                            | 异步瀑布流，内部是 UICollectionView |
      >   | `UIScrollView`       | `ASScrollNode`                                | 异步滚动容器，可横纵方向配置        |
      >   | `UITextField`        | `ASEditableTextNode`                          | 可编辑文本输入节点                  |
      >   | `UIStackView`        | `ASStackLayoutSpec`                           | 异步布局容器（Flexbox 风格）        |
      >   | `UILayoutConstraint` | `ASLayoutSpec` 系列（Inset、Ratio 等）        | 替代 AutoLayout 的布局工具          |
      >   | `UIViewController`   | `ASViewController`                            | 与 Node 配合使用的控制器            |
      >
      > * 生命周期与 UIKit 差异点
      >
      >   | 点                | 说明                                                         |
      >   | ----------------- | ------------------------------------------------------------ |
      >   | View 不立即生成   | 所有 Node 默认 **不会立刻生成 UIView/CALayer**，直到真正需要展示 |
      >   | 不推荐 addSubview | 推荐使用 `layoutSpecThatFits:` 来描述布局，而不是直接 add    |
      >   | 支持异步构建 UI   | 可以在 `ASCellNode` 的 `init` 中构建复杂 UI，无需触发主线程  |
      >
      > * 图片加载与解码
      >
      >   > - `ASNetworkImageNode` 的网络加载与缓存能力依赖配置的数据源、下载器和缓存实现，不能笼统写成框架无条件自动缓存
      >   >
      >   > - 支持网络图片和本地图片
      >
      > * **布局系统灵活**
      >
      >   > - 内建 Flexbox（类似 CSS）
      >   >
      >   > - 支持自动布局、手动布局
      >   >
      >   > - 不依赖 AutoLayout，性能更高
      >
      > * | 特性        | 传统 UIKit                       | AsyncDisplayKit（Texture）                                   |
      >   | ----------- | -------------------------------- | ------------------------------------------------------------ |
      >   | 绘制线程    | UIKit 视图更新必须在主线程       | 支持把部分测量与显示任务放到后台                             |
      >   | UI 更新方式 | 主线程操作 View 层级             | 后台准备可并行内容，最终视图提交仍遵守主线程规则             |
      >   | 滚动性能    | 取决于布局、绘制和数据处理成本   | 可降低复杂列表的主线程负担，但不保证固定 60 FPS              |
      >   | 卡顿原因    | 主线程工作超出帧预算会掉帧       | 仍需控制图片、数据、节点层级和主线程提交成本                 |
      >   | 渲染机制    | `UIView.drawRect:`               | `ASDisplayNode.display`                                      |
      >   | 节点模型    | UIKit 中的 `UIView`/`UILabel` 等 | 使用 `ASDisplayNode` 统一管理显示内容                        |
      >   | 是否懒加载  | UIKit 本身不统一保证             | Node 的 View / Layer 可延迟创建；数据源是否全量创建取决于实现 |
      >   | 线程规则    | UIKit 视图操作在主线程           | 仅明确标注可并行的 Node 工作可离开主线程                     |
      >   | 使用复杂度  | 简单直接                         | 相对复杂，但性能优越                                         |
      >   | 适合场景    | 小量静态 UI                      | **大量数据、高性能滚动列表**（如朋友圈、Feed）               |
      >
      > * Demo：实现一个支持异步加载的 `ASTableView`，每个 cell 展示：一张图片（网络异步加载）+ 一段标题文字（ASTextNode）
      >
      >   <details>
      >   <summary><b>配置 Texture 依赖</b> · Ruby</summary>
      >   <pre><code class="language-ruby">platform :ios, '11.0'
      >   use_frameworks!&#10;
      >   target 'AsyncTableDemo' do
      >     pod 'Texture'
      >   end</code></pre>
      >   </details>
      >
      >   <details>
      >   <summary><b>声明图文单元格 MyCellNode</b> · Objective-C</summary>
      >   <pre><code class="language-objective-c"><font color=red>#import</font> &lt;AsyncDisplayKit/AsyncDisplayKit.h&gt;&#10;
      >   <font color=red>@interface</font> MyCellNode : ASCellNode&#10;
      >   - (<font color=red>instancetype</font>)initWithTitle:(NSString *)title imageURL:(NSURL *)url;&#10;
      >   <font color=red>@end</font></code></pre>
      >   </details>
      >
      >   <details>
      >   <summary><b>异步加载图片并布局标题</b> · Objective-C</summary>
      >   <pre><code class="language-objective-c"><font color=red>#import</font> "MyCellNode.h"&#10;
      >   <font color=red>@interface</font> MyCellNode ()
      >   <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) ASTextNode *titleNode;
      >   <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) ASNetworkImageNode *imageNode;
      >   <font color=red>@end</font>&#10;
      >   <font color=red>@implementation</font> MyCellNode&#10;
      >   - (<font color=red>instancetype</font>)initWithTitle:(NSString *)title imageURL:(NSURL *)url {
      >       <font color=red>self</font> = [<font color=red>super</font> init];
      >       <font color=red>if</font> (<font color=red>self</font>) {
      >           <font color=red>self</font>.automaticallyManagesSubnodes = YES;&#10;
      >           _titleNode = [[ASTextNode alloc] init];
      >           _titleNode.attributedText = [[NSAttributedString alloc] initWithString:title
      >                                                                        attributes:@{
      >               NSFontAttributeName: [UIFont boldSystemFontOfSize:16],
      >               NSForegroundColorAttributeName: UIColor.darkTextColor
      >           }];&#10;
      >           _imageNode = [[ASNetworkImageNode alloc] init];
      >           _imageNode.URL = url;
      >           _imageNode.style.preferredSize = CGSizeMake(60, 60);
      >           _imageNode.cornerRadius = 8;
      >           _imageNode.clipsToBounds = YES;&#10;
      >           [<font color=red>self</font> setSelectionStyle:ASTableViewCellSelectionStyleNone];
      >       }
      >       <font color=red>return</font> <font color=red>self</font>;
      >   }&#10;
      >   - (ASLayoutSpec *)layoutSpecThatFits:(ASSizeRange)constrainedSize {
      >       _titleNode.style.flexShrink = 1.0;&#10;
      >       ASStackLayoutSpec *horizontalStack = [ASStackLayoutSpec
      >           stackLayoutSpecWithDirection:ASStackLayoutDirectionHorizontal
      >           spacing:10
      >           justifyContent:ASStackLayoutJustifyContentStart
      >           alignItems:ASStackLayoutAlignItemsCenter
      >           children:@[_imageNode, _titleNode]];&#10;
      >       UIEdgeInsets insets = UIEdgeInsetsMake(10, 15, 10, 15);
      >       <font color=red>return</font> [ASInsetLayoutSpec insetLayoutSpecWithInsets:insets child:horizontalStack];
      >   }&#10;
      >   <font color=red>@end</font></code></pre>
      >   </details>
      >
      >   <details>
      >   <summary><b>组装 ASTableNode 和数据源</b> · Objective-C</summary>
      >   <pre><code class="language-objective-c"><font color=red>#import</font> &lt;AsyncDisplayKit/AsyncDisplayKit.h&gt;
      >   <font color=red>#import</font> "MyCellNode.h"&#10;
      >   <font color=red>@interface</font> AsyncTableVC : ASViewController&lt;ASTableNode *&gt;&lt;ASTableDataSource, ASTableDelegate&gt;
      >   <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) ASTableNode *tableNode;
      >   <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) NSArray&lt;NSDictionary *&gt; *dataSource;
      >   <font color=red>@end</font>&#10;
      >   <font color=red>@implementation</font> AsyncTableVC&#10;
      >   - (<font color=red>instancetype</font>)init {
      >       _tableNode = [[ASTableNode alloc] initWithStyle:UITableViewStylePlain];
      >       <font color=red>self</font> = [<font color=red>super</font> initWithNode:_tableNode];
      >       <font color=red>if</font> (<font color=red>self</font>) {
      >           _tableNode.delegate = <font color=red>self</font>;
      >           _tableNode.dataSource = <font color=red>self</font>;
      >           <font color=red>self</font>.title = @"Async Table";
      >           <font color=red>self</font>.dataSource = [<font color=red>self</font> fakeData];
      >       }
      >       <font color=red>return</font> <font color=red>self</font>;
      >   }&#10;
      >   - (NSArray *)fakeData {
      >       NSMutableArray *arr = @[].mutableCopy;
      >       <font color=red>for</font> (<font color=red>int</font> i = 0; i &lt; 100; i++) {
      >           [arr addObject:@{
      >               @"title": [NSString stringWithFormat:@"第 %d 条内容：异步加载 Cell", i+1],
      >               @"image": @"https://picsum.photos/60"
      >           }];
      >       }
      >       <font color=red>return</font> arr;
      >   }&#10;
      >   <font color=red>#pragma</font> mark - ASTableDataSource&#10;
      >   - (NSInteger)tableNode:(ASTableNode *)tableNode numberOfRowsInSection:(NSInteger)section {
      >       <font color=red>return</font> <font color=red>self</font>.dataSource.count;
      >   }&#10;
      >   - (ASCellNodeBlock)tableNode:(ASTableNode *)tableNode nodeBlockForRowAtIndexPath:(NSIndexPath *)indexPath {
      >       NSDictionary *dict = <font color=red>self</font>.dataSource[indexPath.row];
      >       NSString *title = dict[@"title"];
      >       NSURL *imgURL = [NSURL URLWithString:dict[@"image"]];&#10;
      >       <font color=red>return</font> ^ASCellNode *{
      >           <font color=red>return</font> [[MyCellNode alloc] initWithTitle:title imageURL:imgURL];
      >       };
      >   }&#10;
      >   <font color=red>@end</font></code></pre>
      >   </details>
      >
      >   <details>
      >   <summary><b>在应用入口展示异步列表</b> · Objective-C</summary>
      >   <pre><code class="language-objective-c"><font color=red>#import</font> "AppDelegate.h"
      >   <font color=red>#import</font> "AsyncTableVC.h"&#10;
      >   <font color=red>@implementation</font> AppDelegate
      >   /// 设置为根控制器
      >   - (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
      >       <font color=red>self</font>.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
      >       <font color=red>self</font>.window.rootViewController = [[UINavigationController alloc] initWithRootViewController:[[AsyncTableVC alloc] init]];
      >       [<font color=red>self</font>.window makeKeyAndVisible];
      >       <font color=red>return</font> YES;
      >   }&#10;
      >   <font color=red>@end</font></code></pre>
      >   </details>
      >
      > * **注意事项**
      >
      >   1、 `ASDisplayNode.view` 不能过早访问，否则失去异步构建优势（建议在 `didLoad` 或之后访问）
      >   2、 `ASCellNode` 中不要强行访问 UIKit，否则会阻塞异步布局
      >   3、 嵌套使用时注意线程：Node 可在子线程布局，UIKit 只能在主线程操作

  * 💥**Instagram**.[**IGListKit**](https://github.com/Instagram/IGListKit)

    > * **Instagram（Meta）团队开源** 的一个高性能列表框架，专门用来解决 UIKit 中 `UICollectionView` 在处理**复杂数据结构和动态列表更新**时性能低下、代码臃肿的问题。
    >
    > * | 项目     | 内容                                                         |
    >   | -------- | ------------------------------------------------------------ |
    >   | 名称     | [**IGListKit**](https://github.com/Instagram/IGListKit)      |
    >   | 作者     | Instagram（Meta）开源                                        |
    >   | 语言     | Objective-C / Swift（桥接）                                  |
    >   | 基于     | UICollectionView                                             |
    >   | 核心概念 | Section Controller                                           |
    >   | 适用场景 | **动态 Cell 高度、多个 Cell 类型混排、数据频繁刷新等复杂场景** |
    >
    >   ✅ [**IGListKit**](https://github.com/Instagram/IGListKit) 的优势
    >
    >   | 优势             | 描述                                                         |
    >   | ---------------- | ------------------------------------------------------------ |
    >   | 🚀 差异更新       | 通过 diffing 生成增量更新，减少不必要的全量刷新；仍需控制 Cell 与数据处理成本 |
    >   | 🔄 数据驱动       | 每条数据和 UI 完全解耦，自动计算哪些 Cell 改变               |
    >   | 🔗 松耦合结构     | 数据 <-> SectionController 分离，易于维护与复用              |
    >   | 📦 支持 Cell 嵌套 | 支持嵌套列表，如：Feed + 评论结构                            |
    >   | 🧠 Diff 算法      | 使用 `IGListDiffable` 协议对比旧数据与新数据，高效更新 UI    |
    >
    > * Demo：
    >
    >   ```ruby
    >   pod 'IGListKit'
    >   ```
    >
    >   <details>
    >   <summary><b>定义支持差异比较的 FruitModel</b> · Objective-C</summary>
    >   <pre><code class="language-objective-c"><font color=red>#import</font> &lt;IGListKit/IGListDiffable.h&gt;&#10;
    >   <font color=red>@interface</font> FruitModel : NSObject &lt;IGListDiffable&gt;
    >   <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>copy</font>) NSString *name;
    >   <font color=red>@end</font>&#10;
    >   <font color=red>@implementation</font> FruitModel&#10;
    >   - (<font color=red>id</font>&lt;NSObject&gt;)diffIdentifier {
    >       <font color=red>return</font> <font color=red>self</font>.name;
    >   }&#10;
    >   - (BOOL)isEqualToDiffableObject:(<font color=red>nullable</font> <font color=red>id</font>&lt;IGListDiffable&gt;)object {
    >       <font color=red>return</font> [<font color=red>self</font>.name isEqualToString:((FruitModel *)object).name];
    >   }&#10;
    >   <font color=red>@end</font></code></pre>
    >   </details>
    >
    >   <details>
    >   <summary><b>实现水果列表的区段控制器</b> · Objective-C</summary>
    >   <pre><code class="language-objective-c"><font color=red>#import</font> &lt;IGListKit/IGListSectionController.h&gt;&#10;
    >   <font color=red>@interface</font> FruitSectionController : IGListSectionController
    >   <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) FruitModel *model;
    >   <font color=red>@end</font>&#10;
    >   <font color=red>@implementation</font> FruitSectionController&#10;
    >   - (NSInteger)numberOfItems {
    >       <font color=red>return</font> 1;
    >   }&#10;
    >   - (CGSize)sizeForItemAtIndex:(NSInteger)index {
    >       <font color=red>return</font> CGSizeMake(<font color=red>self</font>.collectionContext.containerSize.width, 44);
    >   }&#10;
    >   - (UICollectionViewCell *)cellForItemAtIndex:(NSInteger)index {
    >       UICollectionViewCell *cell = [<font color=red>self</font>.collectionContext dequeueReusableCellOfClass:UICollectionViewCell.class
    >                                                                 forSectionController:<font color=red>self</font>
    >                                                                              atIndex:index];&#10;
    >       // 清除旧内容
    >       <font color=red>for</font> (UIView *subview in cell.contentView.subviews) [subview removeFromSuperview];&#10;
    >       UILabel *label = [[UILabel alloc] initWithFrame:cell.contentView.bounds];
    >       label.text = <font color=red>self</font>.model.name;
    >       [cell.contentView addSubview:label];
    >       <font color=red>return</font> cell;
    >   }&#10;
    >   - (<font color=red>void</font>)didUpdateToObject:(<font color=red>id</font>)object {
    >       <font color=red>self</font>.model = object;
    >   }
    >   <font color=red>@end</font></code></pre>
    >   </details>
    >
    >   <details>
    >   <summary><b>连接 IGListAdapter 和集合视图</b> · Objective-C</summary>
    >   <pre><code class="language-objective-c"><font color=red>#import</font> &lt;IGListKit/IGListKit.h&gt;
    >   /// 控制器中绑定 IGListAdapter
    >   <font color=red>@interface</font> ViewController () &lt;IGListAdapterDataSource&gt;
    >   <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) IGListAdapter *adapter;
    >   <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) UICollectionView *collectionView;
    >   <font color=red>@property</font> (<font color=red>nonatomic</font>, <font color=red>strong</font>) NSArray&lt;FruitModel *&gt; *data;
    >   <font color=red>@end</font>&#10;
    >   <font color=red>@implementation</font> ViewController&#10;
    >   - (<font color=red>void</font>)viewDidLoad {
    >       [<font color=red>super</font> viewDidLoad];&#10;
    >       <font color=red>self</font>.data = @[
    >           [<font color=red>self</font> fruit:@"苹果"],
    >           [<font color=red>self</font> fruit:@"香蕉"],
    >           [<font color=red>self</font> fruit:@"橘子"]
    >       ];&#10;
    >       UICollectionViewFlowLayout *layout = [UICollectionViewFlowLayout new];
    >       <font color=red>self</font>.collectionView = [[UICollectionView alloc] initWithFrame:<font color=red>self</font>.view.bounds collectionViewLayout:layout];
    >       [<font color=red>self</font>.view addSubview:<font color=red>self</font>.collectionView];&#10;
    >       <font color=red>self</font>.adapter = [[IGListAdapter alloc] initWithUpdater:[IGListAdapterUpdater new]
    >                                              viewController:<font color=red>self</font>];
    >       <font color=red>self</font>.adapter.collectionView = <font color=red>self</font>.collectionView;
    >       <font color=red>self</font>.adapter.dataSource = <font color=red>self</font>;
    >   }&#10;
    >   - (FruitModel *)fruit:(NSString *)name {
    >       FruitModel *m = [FruitModel new];
    >       m.name = name;
    >       <font color=red>return</font> m;
    >   }&#10;
    >   // IGListAdapterDataSource
    >   - (NSArray&lt;<font color=red>id</font>&lt;IGListDiffable&gt;&gt; *)objectsForListAdapter:(IGListAdapter *)listAdapter {
    >       <font color=red>return</font> <font color=red>self</font>.data;
    >   }&#10;
    >   - (IGListSectionController *)listAdapter:(IGListAdapter *)listAdapter sectionControllerForObject:(<font color=red>id</font>)object {
    >       <font color=red>return</font> [FruitSectionController new];
    >   }&#10;
    >   - (<font color=red>nullable</font> UIView *)emptyViewForListAdapter:(IGListAdapter *)listAdapter {
    >       <font color=red>return</font> nil;
    >   }
    >   <font color=red>@end</font></code></pre>
    >   </details>
    >
    > * ⚠️ 注意
    >
    >   1、对初学者不算轻量，学习曲线略高
    >   2、不适合简单列表，适合复杂业务模块化

* **服务端可以把多种操作都放进 `POST`，为什么仍要使用 `PUT`、`PATCH`、`DELETE`？**

  * 语义明确（语义化 API）➡️ 使用不同的 HTTP 方法，能让人一眼看懂接口的**用途**，代码更清晰、逻辑更规范。

    | 方法     | 语义说明                                   |
    | -------- | ------------------------------------------ |
    | `POST`   | 让目标资源按自身语义处理请求，常用于创建或非幂等动作 |
    | `PUT`    | 更新整个资源（或者新增一个已知地址的资源） |
    | `PATCH`  | 部分更新资源                               |
    | `DELETE` | 删除资源                                   |

  * 符合 RESTful 规范

    > REST 设计理念强调：**不同操作使用不同的动词来表达意图**，这样系统更统一、可扩展性更强。

    ```http
    GET    /users/123       -> 获取用户信息
    POST   /users           -> 新建用户
    PUT    /users/123       -> 替换用户信息
    PATCH  /users/123       -> 更新部分字段
    DELETE /users/123       -> 删除用户
    ```

  * 幂等性（Idempotency）区别

    ➡️ 幂等指多次相同请求对服务器“预期最终状态”的影响与一次相同，不要求每次响应码或响应体完全一致。例如重复 `DELETE` 后资源仍保持不存在，后续响应可能从成功变为 `404`。

    | 方法     | 幂等性   | 说明                           |
    | -------- | -------- | ------------------------------ |
    | `POST`   | ❌ 通常否 | 语义不保证幂等；业务可额外设计幂等键 |
    | `PUT`    | ✅ 是     | 重复提交应得到相同的预期资源状态 |
    | `PATCH`  | ⚠️ 不一定 | 取决于实现                     |
    | `DELETE` | ✅ 是     | 重复请求后资源都处于已删除状态 |

  * ✅ **便于中间件、缓存、API 网关优化**

    > 很多 **代理服务器 / 网关 / 缓存系统** 会根据 HTTP 方法来决定是否缓存或转发请求。例如：
    >
    > - `GET`、`HEAD` 的缓存语义最常见；
    > - `POST` 响应在提供明确的新鲜度信息等条件时也可以被缓存，只是通用缓存支持较少；
    > - `PUT`、`PATCH`、`DELETE` 会影响相关缓存条目的有效性，具体行为由 HTTP 缓存规范和实现决定。

## <span id="jobs-toc-heading-65" data-jobs-toc="v2">二十九、其他 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-66" data-jobs-toc="v2">29.1、时间复杂度与空间复杂度 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

**时间复杂度**看输入规模 `n` 增大时，基本操作次数怎样增长。**空间复杂度**看所需存储空间怎样增长。讨论辅助空间时，通常不计输入本身，并单独说明输出是否计入。

<pre><code class="language-c"><font color=red>for</font> (<font color=red>int</font> i = 0; i &lt; n; ++i) {
    printf("Hello\n");
}</code></pre>

这里每次输出固定长度的字符串。循环执行 `n` 次，时间复杂度为 **O(n)**。循环变量占用的空间不随 `n` 增长，辅助空间复杂度为 **O(1)**。

### <span id="jobs-toc-heading-67" data-jobs-toc="v2">29.2、固态硬盘可以替代内存吗？ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

**SSD 可以用作交换空间的后备存储，无法直接承担 RAM 的主存职责。** 系统需要访问已换出的页面时，通常要先把它调回主存。

| 特性         | 主内存（RAM）      | 固态硬盘（SSD）                   |
| :----------- | :----------------- | :-------------------------------- |
| 常见介质     | DRAM，需周期刷新   | NAND 闪存，通常按页写入、按块擦除 |
| 断电后       | 数据丢失           | 数据可保留                        |
| 典型访问延迟 | 纳秒量级           | 微秒量级或更长                    |
| 主要用途     | 运行中的代码和数据 | 长期存储、文件和交换空间          |

虚拟内存提供地址映射与隔离。频繁换入换出才容易引入明显的存储延迟和额外写入，持续大量写入也会消耗 SSD 的写入寿命。

### <span id="jobs-toc-heading-68" data-jobs-toc="v2">29.3、雪花算法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

[**Snowflake**](https://github.com/twitter-archive/snowflake) 是 Twitter 提出的分布式 ID 生成方案。各节点可以独立生成按时间大致递增的 ID。经典布局从高位到低位如下。

| 字段     |  位数 | 用途                                                |
| :------- | ----: | :-------------------------------------------------- |
| 符号位   |     1 | 通常固定为 0，使有符号整数为非负数。                |
| 时间戳   |    41 | 相对自定义纪元的毫秒数。                            |
| 节点编号 |    10 | 最多表示 1,024 个节点，可细分为数据中心和机器编号。 |
| 序列号   |    12 | 同一节点在同一毫秒内最多分配 4,096 个序号。         |

**唯一性来自时间戳、节点编号和序列号的组合。** 节点编号必须避免冲突，时钟回拨、同毫秒序号耗尽和纪元溢出都要明确处理。不同实现可以调整位宽，跨节点生成顺序也不保证严格按时间排序。

### <span id="jobs-toc-heading-69" data-jobs-toc="v2">29.4、IPv6 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [**IPv6**](https://www.rfc-editor.org/rfc/rfc4291) 使用 128 位地址。链路本地地址 `fe80::/10`、唯一本地地址 `fc00::/7`、组播地址和文档示例地址各有使用范围，并非所有地址都能在全球路由。
- 端口由 TCP、UDP 等传输层协议定义。IPv4 和 IPv6 都可以承载 TCP 或 UDP，两者的端口字段均为 16 位。
- 把 128 位地址和 16 位端口拼在一起，理论上有 2<sup>144</sup> 种比特组合。实际可用地址、保留端口和协议各有约束，无法据此推算并发连接上限。

### <span id="jobs-toc-heading-70" data-jobs-toc="v2">29.5、一个 IP 能有多少个端口？ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

**每个 IP 地址分别有 65,536 个 TCP 端口编号和 65,536 个 UDP 端口编号。** 编号范围是 `0…65535`，两种协议各自独立。端口 0 有特殊用途，例如绑定时可让操作系统选择可用端口。

| 端口范围      |       数量 |            计算 | [IANA 分类](https://www.rfc-editor.org/rfc/rfc6335#section-6) |
| :------------ | ---------: | --------------: | :------------------------------------------------------------ |
| `0…1023`      |      1,024 |             2¹⁰ | 系统端口（知名端口）                                          |
| `1024…49151`  |     48,128 | 2¹⁵ + 2¹⁴ − 2¹⁰ | 用户端口（注册端口）                                          |
| `49152…65535` |     16,384 |             2¹⁴ | 动态或私有端口                                                |
| **总计**      | **65,536** |         **2¹⁶** | 每种协议独立计数                                              |

一个 TCP 监听端口可以服务多个客户端，已建立的连接还要结合本地地址、远端地址和远端端口区分。

### 29.6、<span id="dylib">`dylib`</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- Windows 常见动态库扩展名为 `.dll`，Linux 常见为 `.so`，Apple 平台常见为 `.dylib` 或由 Framework 承载的动态 Mach-O；
- `.dylib` 是动态库文件，`dyld` 才是 Apple 平台的动态链接加载器；不能把二者都称作“开源组件”。Apple 发布过 dyld 的开源代码，但系统中具体版本与实现仍以对应 OS 为准；
- 动态 Mach-O 通常使用 `MH_DYLIB` 文件类型，不能作为普通应用入口直接运行，需要由进程在启动或运行期间装载；
- Mach-O 的 load commands 记录依赖项和装载路径；实际装载顺序受依赖图、镜像初始化与系统实现影响，不能用 Xcode 的 `Link Binary With Libraries` 列表顺序作为稳定的运行时顺序保证；
- 系统库可能由 dyld shared cache 统一承载。缓存路径和内部布局属于系统实现细节，不应在业务代码或文档中依赖固定目录。

### <span id="jobs-toc-heading-72" data-jobs-toc="v2">29.7、开发与调试杂记 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 动态库的基本概念见[动态库一节](#dylib)；具体工程应以 Mach-O、签名、嵌入方式与 App Store 规则为准，不依赖非官方教程中的固定目录或装载顺序；

- 两个类相互引用不因为“共同继承协议”而必然编译失败。头文件中应通过 <font color=red>@class</font> 前向声明减少循环导入，并在 `.m` 中导入完整头文件；双方属性都为 <font color=red>strong</font> 时还要额外处理引用环。

* <span style="color:purple; font-weight:bold;">**OC热更新**</span>

  * App 可以下载图片、文案、配置和服务端数据，并在审核通过的既有能力范围内改变展示或开关；
  * [**App Store Review Guidelines 2.5.2**](https://developer.apple.com/app-store/review/guidelines/) 原则上禁止下载、安装或执行会引入或改变 App 功能的代码。把远程 JavaScript、JSPatch 等用于替换原生业务逻辑存在明确审核风险，不能作为通用方案推荐；
  * JavaScriptCore / WebView 可以承载应用自身已审核功能所需的脚本，但“能执行脚本”不等于“允许绕过审核动态下发新功能”；
  * 所有远程配置都应具备签名或可信传输、版本兼容、灰度、回滚、超时与安全默认值，且最终行为仍需符合 Apple 审核规则。

* <span style="color:purple; font-weight:bold;">**为什么有些文件没有后缀名，却依然可以被识别成图片并成功读取**</span>

  * 这通常是因为文件系统和操作系统依赖于文件的“魔术数字”（Magic Number）来确定文件类型，而**不仅仅是依赖于文件扩展名**；
  * 魔术数字是文件头的一部分，它是一个固定的字节序列，用于标识文件的类型；
  * 对于图像文件来说，它们的文件头通常包含特定的标识符或字节序列，这些信息告诉操作系统或应用程序这是一个图像文件，以及它的格式是什么（如JPEG、PNG、GIF等）；
  * 因此，即使一个文件没有文件扩展名，只要它的文件头包含了与某种图像格式对应的魔术数字，操作系统或应用程序就能够识别它为图像文件，并相应地进行处理。这使得即使文件名被更改或者缺失，文件仍然可以正确地被识别和处理；

    以下是几种常见图像格式的典型魔术数字：

    * **JPEG/JFIF**：JPEG 文件的典型魔术数字是 `FF D8 FF`。

    * **PNG**：PNG 文件的典型魔术数字是 `89 50 4E 47 0D 0A 1A 0A`。

    * **GIF**：GIF 文件的典型魔术数字是 `47 49 46 38`（以及后面的 `39` 或 `37`）。

    * **BMP**：BMP 文件的典型魔术数字是 `42 4D`。

    * **TIFF**：TIFF 文件的典型魔术数字有多种，常见的是 `49 49 2A 00` 或 `4D 4D 00 2A`。

    这些魔术数字通常是文件头的开头几个字节，用于识别文件的类型和格式。当操作系统或应用程序读取文件时，它们会检查这些字节序列，以确定文件的类型，并相应地进行处理。

* <span style="color:purple; font-weight:bold;">**打开 VPN 后 Charles 可能无法抓包，但不是必然失效**</span>

  VPN 可能接管系统路由、DNS 或代理设置，也可能只代理部分流量；Charles 则依赖系统代理、证书信任和 App 是否允许被代理。应依次检查系统代理是否被 VPN 覆盖、流量路由、HTTPS 证书信任、证书固定（Certificate Pinning）及目标 App 的网络栈。

* <span style="color:purple; font-weight:bold;">**Git 可以在目录中出现嵌套仓库，但外层仓库不会递归管理内层仓库内容**。</span>

  > 直接 `git add` 一个带 `.git` 元数据的内层仓库时，Git 通常会警告这是 embedded repository；外层提交记录的不是内层完整历史和文件内容。需要稳定协作时，应明确选择子模块、子树、单一仓库或相互独立的仓库。

  在你的情况下，有几个备选的解决方案：

  * **子模块（Submodule）：**
    使用 Git 的子模块是一个常见的方法，可以将一个仓库嵌套到另一个仓库中。你可以将每个子文件夹作为一个独立的子模块。子模块允许你将其他Git仓库嵌套到你的项目中，每个子模块有自己的`.git`目录。
    在你的主项目目录中运行：

    ```bash
    git submodule add <repository-url> <path-to-submodule>
    ```

  其中，`<repository-url>` 是子模块的Git仓库地址，`<path-to-submodule>` 是子模块存储的目录路径。
  * **单一仓库：**
    如果你希望这三个子文件夹共享同一个Git仓库，而不是各自有独立的仓库，那么可以将它们合并为一个单一的Git仓库。将这三个子文件夹的内容复制到主项目目录下，然后使用一次性的 `git init` 进行初始化。

    ```bash
    cd <path-to>/main/project
    git init
    git add .
    git commit -m "Initial commit"
    ```

  这样，你的整个项目都在同一个仓库中了。
  * **多个独立仓库：**
  如果你希望保持这三个子文件夹的独立性，而且不希望使用子模块，你可以维护这四个仓库（主项目和三个子项目）作为独立的Git仓库。这样，你需要在每个子文件夹中独立进行版本控制。
  选择哪种方法取决于你的具体需求，每个方法都有其优劣之处。子模块通常用于处理外部依赖，而将所有内容放在一个仓库中可能更容易管理，但这也取决于你的项目结构和开发流程。

* <span style="color:purple; font-weight:bold;">**`ping`命令不应该包含协议（如HTTP）或端口号**。</span>因为它是一个基于网络层的命令，主要用于测试主机之间的连接。正确的`ping`命令格式是：

  ```bash
  ping 192.0.2.10
  ```
  如果要测试某个 TCP 端口是否能建立连接，可使用 macOS 自带的 `nc`：

  ```bash
  nc -vz 192.0.2.10 8070
  ```

* <span style="color:purple; font-weight:bold;">**浏览器访问 IP 地址时建议明确写出 URL Scheme**</span>

  现代浏览器可能优先尝试 HTTPS，也可能根据历史记录或安全策略升级协议，不能依赖“省略后一定默认 HTTP”。另外，HTTPS 证书通常按域名签发，直接访问 IP 时必须保证该 IP 位于证书的 Subject Alternative Name 中。

  ```text
  http://192.0.2.10
  https://192.0.2.10
  ```

* <span style="color:purple; font-weight:bold;">**配置 [GitHub SSH](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent) 可以通过 SSH 认证访问 GitHub 仓库。**</span>以下是配置步骤：

  * **生成SSH密钥：**
    打开终端（在Linux或macOS上）或Git Bash（在Windows上），然后运行以下命令生成SSH密钥：

    ```bash
    ssh-keygen -t ed25519 -C "your_email@example.com"
    ```

    替换`your_email@example.com`为您在GitHub上注册的电子邮件地址。

    按照提示，您可以选择性地输入文件名和密码。

    默认文件通常为 `id_ed25519` 和 `id_ed25519.pub`。旧环境不支持 Ed25519 时，再按 GitHub 官方建议使用 RSA 4096。
  * **将 SSH 密钥添加到 ssh-agent**（适用于 Linux 和 MacOS）

    ```bash
    eval "$(ssh-agent -s)"
    ssh-add ~/.ssh/id_ed25519
    ```

    如果生成密钥时选择了不同文件名，请使用对应路径。
  * **将 SSH 公钥添加到 GitHub 账户**。复制公钥内容。

    ```bash
    cat ~/.ssh/id_ed25519.pub
    ```

    然后，将输出的公钥复制到GitHub上。
    登录GitHub，转到`Settings` > `SSH and GPG keys` > `New SSH key`，将公钥粘贴到"Key"字段中，并为密钥命名。
  * **测试 SSH 连接**

    ```bash
    ssh -T git@github.com
    ```

  如果一切设置正确，您将看到一条欢迎消息，并确认连接成功；
  这样，您就成功配置了GitHub的SSH，可以通过SSH安全地与GitHub仓库通信，**而无需每次都输入用户名和密码**；
  请记住，安全性是关键，因此请**妥善保存私钥**，并避免在不受信任的地方使用私钥。

  * 受限网络可参考 GitHub 官方文档：[**Using SSH over the HTTPS port**](https://docs.github.com/en/authentication/troubleshooting-ssh/using-ssh-over-the-https-port)。

* <span style="color:purple; font-weight:bold;">**文件可以通过 `multipart/form-data` 编码放入 HTTP 请求体**</span>

  最常见的是 `POST`，但协议层并不限定只能与 `POST` 搭配；服务端接口也可以约定 `PUT` 或 `PATCH`。客户端必须使用正确的 `Content-Type` 与 boundary，并按接口约定处理字段名、文件名和 MIME Type。

* **iOS 推送通知**可以在用户设备上显示提醒、播放声音或更新应用角标。

  * **推送通知类型**：

    - **本地通知**：**由应用程序本身发出，无需连接到远程服务器**。本地通知可以在特定时间触发或在用户进入或退出特定地理位置时触发；

      调度前必须先通过 `UNUserNotificationCenter` 请求用户授权；下面的按钮方法假设授权流程已经完成。

      <details>
      <summary><b>请求调度本地通知</b> · Objective-C</summary>
      <pre><code class="language-objective-c"><font color=red>#import</font> "ViewController.h"
      <font color=red>#import</font> &lt;UserNotifications/UserNotifications.h&gt;&#10;
      <font color=red>@implementation</font> ViewController&#10;
      - (<font color=red>void</font>)viewDidLoad {
          [<font color=red>super</font> viewDidLoad];
      }
      /**
          用户点击按钮时，将触发一个本地通知。
          本地通知的标题和正文内容已经设置，并且在 5 秒后触发。
          当用户收到通知时，设备将会播放默认提示音
      */
      - (IBAction)scheduleLocalNotification:(UIButton *)sender {
          UNMutableNotificationContent *content = UNMutableNotificationContent.new;
          content.title = @"本地通知标题";
          content.body = @"这是一个本地通知示例";
          content.sound = UNNotificationSound.defaultSound;
          // 触发时间为 5 秒后
          UNTimeIntervalNotificationTrigger *trigger = [UNTimeIntervalNotificationTrigger triggerWithTimeInterval:5 repeats:NO];
          // 创建通知请求
          UNNotificationRequest *request = [UNNotificationRequest requestWithIdentifier:@"localNotification"
                                                                                content:content
                                                                                trigger:trigger];
          // 将通知请求添加到用户通知中心
          [UNUserNotificationCenter.currentNotificationCenter addNotificationRequest:request
                                                               withCompletionHandler:^(NSError * <font color=red>_Nullable</font> error) {
                      <font color=red>if</font> (error) {
                  NSLog(@"添加本地通知请求出错：%@", error.localizedDescription);
              } <font color=red>else</font> {
                  NSLog(@"本地通知请求已添加成功");
              }
          }];
      }&#10;
      <font color=red>@end</font></code></pre>
      </details>

      <details>
      <summary><b>创建并调度本地通知</b> · Swift</summary>
      <pre><code class="language-swift">import UIKit
      import UserNotifications&#10;
      @UIApplicationMain
      class AppDelegate: UIResponder, UIApplicationDelegate, UNUserNotificationCenterDelegate {&#10;
          func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -&gt; Bool {
              // 请求通知权限
              UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { (granted, error) in
                  if granted {
                      print("用户已授权通知权限")
                  } else {
                      print("用户未授权通知权限")
                  }
              }
              // 注册远程通知
              application.registerForRemoteNotifications()
              // 设置 UNUserNotificationCenterDelegate
              UNUserNotificationCenter.current().delegate = self
              return true
          }
          // 处理远程通知注册成功
          func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
              print("远程通知注册成功，设备令牌：\(deviceToken)")
              // 将设备令牌发送给后端服务器
          }
          // 处理远程通知注册失败
          func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
              print("远程通知注册失败：\(error.localizedDescription)")
          }
          // 接收远程通知
          func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -&gt; Void) {
              print("接收到远程通知：\(notification.request.content.userInfo)")
              // 在此处理接收到的通知
              // 播放提示音
              completionHandler([.alert, .sound])
          }
          // iOS 10 及以上版本的接收远程通知的方法
          func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -&gt; Void) {
              print("接收到远程通知响应：\(response.notification.request.content.userInfo)")
              // 在此处理接收到的通知响应
              completionHandler()
          }
      }</code></pre>
      </details>

      通知授权不需要添加 `NSUserNotificationAlertStyle`，也与 `UIUserInterfaceStyle` 无关。权限请求应由代码在合适的业务时机触发，并先向用户解释用途。

      在 **AppDelegate.m** 的 `application:didFinishLaunchingWithOptions:` 方法中请求授权。

      <details>
      <summary><b>请求通知展示权限</b> · Objective-C</summary>
      <pre><code class="language-objective-c">[UNUserNotificationCenter.currentNotificationCenter requestAuthorizationWithOptions:(UNAuthorizationOptionAlert | UNAuthorizationOptionSound | UNAuthorizationOptionBadge) completionHandler:^(BOOL granted, NSError * <font color=red>_Nullable</font> error) {
          <font color=red>if</font> (granted) {
              NSLog(@"用户已授权通知权限");
          } <font color=red>else</font> {
              NSLog(@"用户未授权通知权限");
          }
      }];</code></pre>
      </details>

    - **远程通知**：**由远程服务器发出，通过苹果的 APNs 服务将通知发送到用户设备上**。远程通知允许开发者在应用程序不在前台时向用户发送消息；

  * **APNs 服务**（Apple Push Notification service）

    > * 开发者需要为对应 Bundle ID 启用 Push Notifications，并在服务端使用 APNs Token Signing Key 或证书建立认证；Token 方案可服务多个 App，证书则与具体配置和有效期相关；
    > * 通过 **APNs** 服务，开发者可以向用户设备发送远程通知，并指定通知的内容、声音、标志等参数；

    <details>
    <summary><b>查看 APNs 通知载荷</b> · JSON</summary>
    <pre><code class="language-json">{
      "aps": {
        "alert": {
          "title": "远程通知标题",
          "body": "这是一个远程通知示例"
        },
        "badge": 1,
        "sound": "default"
      }
    }</code></pre>
    </details>

    自定义声音时，把 `sound` 的值替换为 App 包内的声音文件名；同一个 JSON 对象中不能重复声明两个 `sound` 键，也不能写注释。

  * **推送通知的实现**：

    > * 在应用程序中配置推送通知的权限，并请求用户允许发送通知；
    > * 使用 Apple 提供的 **UNUserNotificationCenter** API 来请求用户的推送通知权限，并处理用户对通知的响应；
    > * 配置应用程序的通知设置，包括通知内容、声音、标志等；
    > * 在应用程序的远程服务器端生成和发送推送通知。服务器端通常使用推送通知服务商提供的 API 来与 APNs 服务器通信，如 **Firebase Cloud Messaging**（FCM）、**OneSignal** 等；
    > * 接收到推送通知后，应用程序可以在前台或后台执行一些自定义逻辑，如更新界面、处理数据等；

    <details>
    <summary><b>注册远程通知并处理回调</b> · Objective-C</summary>
    <pre><code class="language-objective-c"><font color=red>#import</font> "AppDelegate.h"
    <font color=red>#import</font> &lt;UserNotifications/UserNotifications.h&gt;&#10;
    <font color=red>@interface</font> AppDelegate () &lt;UNUserNotificationCenterDelegate&gt;&#10;
    <font color=red>@end</font>&#10;
    <font color=red>@implementation</font> AppDelegate&#10;
    - (BOOL)application:(UIApplication *)application
    didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
        // 请求通知权限
        [UNUserNotificationCenter.currentNotificationCenter requestAuthorizationWithOptions:(UNAuthorizationOptionAlert | UNAuthorizationOptionSound | UNAuthorizationOptionBadge)
         completionHandler:^(BOOL granted, NSError * <font color=red>_Nullable</font> error) {
            <font color=red>if</font> (granted) {
                NSLog(@"用户已授权通知权限");
            } <font color=red>else</font> {
                NSLog(@"用户未授权通知权限");
            }
        }];
        // 注册远程通知
        [UIApplication.sharedApplication registerForRemoteNotifications];
        // 设置 UNUserNotificationCenterDelegate
        UNUserNotificationCenter.currentNotificationCenter.delegate = <font color=red>self</font>;
        <font color=red>return</font> YES;
    }
    // 处理远程通知注册成功
    - (<font color=red>void</font>)application:(UIApplication *)application
    didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken {
        NSLog(@"远程通知注册成功，设备令牌：%@", deviceToken);
        // 将设备令牌发送给后端服务器
    }
    // 处理远程通知注册失败
    - (<font color=red>void</font>)application:(UIApplication *)application
    didFailToRegisterForRemoteNotificationsWithError:(NSError *)error {
        NSLog(@"远程通知注册失败：%@", error.localizedDescription);
    }
    // 接收远程通知
    - (<font color=red>void</font>)application:(UIApplication *)application
    didReceiveRemoteNotification:(NSDictionary *)userInfo
    fetchCompletionHandler:(<font color=red>void</font> (^)(UIBackgroundFetchResult))completionHandler {
        NSLog(@"接收到远程通知：%@", userInfo);
        // 在此处理接收到的通知
        completionHandler(UIBackgroundFetchResultNewData);
    }
    // iOS 10 及以上版本的接收远程通知的方法
    - (<font color=red>void</font>)userNotificationCenter:(UNUserNotificationCenter *)center
    didReceiveNotificationResponse:(UNNotificationResponse *)response
    withCompletionHandler:(<font color=red>void</font> (^)(<font color=red>void</font>))completionHandler {
        NSLog(@"接收到远程通知响应：%@", response.notification.request.content.userInfo);
        // 在此处理接收到的通知响应
        completionHandler();
    }&#10;
    <font color=red>@end</font></code></pre>
    </details>

  * **推送通知的处理**：
    - 当用户收到推送通知时，通知会显示在设备的通知中心，并发出声音和/或振动。用户可以点击通知来打开应用程序或执行其他操作；
    - 应用程序可以在接收到推送通知时执行自定义操作，如展示特定界面、更新数据等；
  * **注意事项**：
    - 推送通知的发送需要注意用户隐私和数据保护法规，确保用户的个人数据不被滥用；
    - 在发送推送通知时，需要考虑用户体验，避免发送过多或无关紧要的通知，以免打扰用户；

### <span id="jobs-toc-heading-73" data-jobs-toc="v2">29.8、参考资料与阅读约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

语言规则以 Apple 文档和目标 SDK 的公开声明为准。编译器、CPU 架构与优化选项会影响具体实现。

- 官方资料

  - [**Programming with Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html)
  - [**Key-Value Coding Programming Guide**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/KeyValueCoding/index.html)
  - [**Key-Value Observing Programming Guide**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/KeyValueObserving/KeyValueObserving.html)
  - [**Blocks Programming Topics**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/Blocks/Articles/00_Introduction.html)
  - [**Threading Programming Guide**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/Multithreading/Introduction/Introduction.html)
  - [**User Notifications**](https://developer.apple.com/documentation/usernotifications)

- 阅读约定

  - 内存布局、对象存储位置和消息发送 ABI 都带有平台、编译器与优化级别前提，不能只凭地址大小或单次实验下绝对结论。
  - <font color=red>atomic</font> 只保证单次合成访问器调用的原子性。多步操作和对象内部状态需要另外同步。
  - KVC、KVO、Block、Run Loop 与 GCD 各自承担不同职责，选用时要区分数据访问、通知、捕获和调度。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
