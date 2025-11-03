# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时收集和保存信息到随机命名的.ex文件中。

## 文件说明

- `compile_info_macro.ex` - 定义了 `CompileInfoMacro` 模块，包含主要的宏定义
- `example_usage.ex` - 演示如何使用宏的示例文件
- 随机命名的 `.ex` 文件 - 由宏生成，包含编译时信息

## 宏功能

`CompileInfoMacro` 提供了两个宏函数：

1. `print_compile_info(message)` - 基本版本，只接受消息参数
2. `print_compile_info(message, extra_info)` - 增强版本，可以额外传递信息

宏在编译时执行，收集以下信息：
- 文件名
- 模块名
- 函数名（如果在函数内部调用）
- 行号
- 传递的消息
- 时间戳
- 额外信息（如果提供）

## 使用方法

1. 编译宏模块: `elixirc compile_info_macro.ex`
2. 在其他文件中使用宏: `require CompileInfoMacro`
3. 调用宏: `CompileInfoMacro.print_compile_info("Your message")`

## 运行示例

```bash
elixirc compile_info_macro.ex
elixir example_usage.ex
```

这将生成随机命名的.ex文件，文件名格式为 `compile_info_{timestamp}_{random_number}.ex`。