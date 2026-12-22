# Objective-C 工程回归

![Jobs出品，必属精品](https://picsum.photos/1500/400)

## 🔥 <span id="前言">前言</span>

> 当前总行数：7（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

## 一、回归入口

- [WorkflowConfiguration](./WorkflowConfiguration/README.md)用 Ruby 隔离验证工作流配置、Xcode 选择及协议图生成。
- [ProjectMembership](./ProjectMembership/README.md)核对 Xcode 同步组和 Git 跟踪的真实源文件。
- [CoverageCatalog](./CoverageCatalog/README.md)验证设备巡检清单与工程源码的对应关系。
- [SimulatorRuntime](./SimulatorRuntime/selection_regression.rb)用夹具验证模拟器选择。
- [SimulatorPods](./SimulatorPods/dependency_regression.rb)检查安装后的依赖图。实际模拟器构建由[工作流](../../.github/workflows/build_simulator_app.yml)执行。
