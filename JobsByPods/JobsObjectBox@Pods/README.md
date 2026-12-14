# JobsObjectBox

负责 Objective-C 示例与 ObjectBox 的桥接。通过 `JobsObjectBoxDemoStore` 的公开接口执行人员记录的新建、读取、更新及删除。

`Stability` 测试入口为 `JobsObjectBox-Unit-Stability`。在工作区选择该 scheme 后运行 Test。测试在独立宿主数据目录中验证记录变更和空姓名校验。
