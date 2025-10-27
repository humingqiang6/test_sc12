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
    
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_suffix}.ex"
    
    # 编译时信息数据
    info = %{
      module: module,
      file: file,
      line: line,
      compile_time: time,
      random_file: filename
    }
    
    # 打印编译时信息
    IO.puts("Compile-time info for module: #{inspect(module)}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Compile time: #{time}")
    IO.puts("Random filename: #{filename}")
    
    # 将信息保存到随机命名的.ex文件中
    content = """
    # Compile-time information generated at #{time}
    # Module: #{inspect(module)}
    # Source file: #{file}
    # Line: #{line}
    
    defmodule CompileInfo do
      @compile_info unquote(Macro.escape(info))
      
      def get_info do
        @compile_info
      end
    end
    """
    
    File.write(filename, content)
    IO.puts("Compile-time information saved to: #{filename}")
    
    # 返回一个简单的表达式，因为宏必须返回有效的Elixir代码
    quote do
      @compile_info unquote(Macro.escape(info))
    end
  end
end

# 使用示例
defmodule ExampleModule do
  require CompileInfoMacro
  
  # 使用宏
  CompileInfoMacro.print_compile_info(__MODULE__)
  
  def hello do
    "Hello from #{__MODULE__}"
  end
end