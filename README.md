# Elixir 宏编译时信息记录器

本项目包含一个Elixir宏，用于在编译时记录模块信息并将其保存到随机命名的.ex文件中。

## 文件说明

1. `macro_logger.ex` - 包含定义的宏
2. `test_macro.ex` - 演示如何使用宏的示例模块

## 宏功能说明

`MacroLogger.log_compilation_info/1` 宏具有以下功能：

- 在编译时捕获模块信息（模块名、文件路径、行号等）
- 生成包含时间戳的随机文件名
- 将编译信息保存到随机命名的.ex文件中
- 在编译时输出相关信息到控制台

## 使用方法

1. 编译模块:
```bash
elixirc macro_logger.ex test_macro.ex
```

2. 运行时会看到类似输出:
```
Compiling module: TestModule
File: /workspace/test_macro.ex
Line: 3
Saved compilation info to: /workspace/compilation_info_a1b2c3d4e5f6.ex
```

## 编译信息内容

生成的文件将包含以下信息：
- 模块名
- 文件路径
- 行号
- 时间戳
- 节点信息
- 进程ID

## 注意事项

- 需要Elixir环境才能运行
- 随机文件名基于加密安全的随机数生成
- 文件保存在当前工作目录中