# Elixir 宏：编译时信息打印器

## 概述

此Elixir模块定义了一个宏 `print_compile_info`，它可以在编译时收集并打印信息，然后将这些信息保存到一个随机命名的 `.ex` 文件中。

## 功能

- 收集编译时信息（文件名、行号、模块名、函数名）
- 在控制台打印这些信息
- 将信息保存到随机命名的 `.ex` 文件中
- 文件名格式为：`compile_info_{timestamp}_{random_suffix}.ex`

## 代码结构

### `print_compile_info` 宏

这个宏使用 `__CALLER__` 特殊形式来获取编译时上下文信息：

- `__CALLER__.file` - 当前文件名
- `__CALLER__.line` - 当前行号
- `__CALLER__.module` - 当前模块名
- `__CALLER__.function` - 当前函数名

### `generate_random_filename` 函数

生成随机文件名，使用：
- 当前时间戳（秒）
- 8字节随机数据的十六进制表示

## 使用方法

```elixir
defmodule Example do
  use CompilerInfoMacro

  def test_function do
    print_compile_info()
    :ok
  end
end
```

当编译包含此宏调用的代码时，它将打印编译时信息并将信息保存到随机命名的文件中。

## 注意

要运行此代码，您需要在系统上安装Elixir和Erlang。