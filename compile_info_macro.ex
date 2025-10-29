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

# 示例使用
defmodule ExampleModule do
  require CompileInfoMacro
  
  # 使用宏来打印和保存编译时信息
  compile_info = CompileInfoMacro.print_compile_info(__MODULE__)
  
  def get_compile_info do
    unquote(Macro.escape(compile_info))
  end
end

# 使用宏的另一种方式
defmodule AnotherExample do
  require CompileInfoMacro
  
  CompileInfoMacro.print_compile_info()
  
  def hello do
    :world
  end
end