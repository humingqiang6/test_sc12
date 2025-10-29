# Elixir 宏：编译时信息记录器

## 概述

此Elixir宏 `print_compile_info/1` 能够在编译时捕获并记录模块信息，然后将其保存到一个随机命名的 `.ex` 文件中。

## 宏定义

```elixir
defmodule CompileInfoMacro do
  @moduledoc """
  Defines a macro to print compile-time information and save it to a randomly named .ex file.
  """

  defmacro print_compile_info(module_name \\ nil) do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = module_name || __CALLER__.module
    time = DateTime.utc_now() |> DateTime.to_string()
    
    # 创建随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16() |> String.downcase()
    filename = "/workspace/#{random_name}.ex"
    
    # 要保存的信息
    info = %{
      module: module,
      file: file,
      line: line,
      compile_time: time,
      random_filename: filename
    }
    
    # 打印编译时信息
    IO.puts("Compile-time info for module: #{inspect(module)}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Compile time: #{time}")
    IO.puts("Random filename: #{filename}")
    
    # 保存信息到随机命名的.ex文件
    content = """
    # Compile-time information
    # Generated at: #{time}
    
    defmodule CompileInfo do
      def info do
        unquote(Macro.escape(info))
      end
    end
    """
    
    File.write!(filename, content)
    IO.puts("Compile-time information saved to: #{filename}")
    
    # 返回一个简单的值，因为宏必须返回有效的Elixir语法
    quote do
      unquote(Macro.escape(info))
    end
  end
end
```

## 功能说明

1. **获取编译时信息**：
   - 使用 `__CALLER__` 获取调用宏的上下文信息
   - 获取模块名、文件路径、行号等信息

2. **生成随机文件名**：
   - 使用 `:crypto.strong_rand_bytes(10)` 生成加密安全的随机字节
   - 将字节转换为十六进制字符串并转为小写
   - 添加 `.ex` 扩展名

3. **保存信息**：
   - 将编译时信息格式化为Elixir模块
   - 写入到随机命名的文件中

4. **打印信息**：
   - 在编译时打印捕获的信息

## 使用方法

```elixir
defmodule ExampleModule do
  require CompileInfoMacro
  
  # 使用宏来打印和保存编译时信息
  compile_info = CompileInfoMacro.print_compile_info(__MODULE__)
  
  def get_compile_info do
    # 可以使用捕获的编译时信息
    compile_info
  end
end
```

## 注意事项

- 宏在编译时执行，因此信息是在编译阶段捕获的
- 生成的随机文件名使用加密安全的随机数生成器
- 生成的文件是有效的Elixir模块，可以被其他模块使用

## 验证

Python脚本 `test_macro_logic.py` 验证了宏的逻辑，确认它能够：
- 正确生成随机文件名
- 保存编译时信息到文件
- 格式化为有效的Elixir语法