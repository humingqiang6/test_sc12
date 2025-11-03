defmodule MacroLogger do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro log_compilation_info(module_name) do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = Macro.expand(module_name, __CALLER__)
    
    # 创建编译时信息
    info = %{
      module: module,
      file: file,
      line: line,
      timestamp: DateTime.utc_now() |> DateTime.to_string(),
      node: Node.self(),
      pid: inspect(self())
    }
    
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
    filename = Path.join(File.cwd!(), "compilation_info_#{random_name}.ex")
    
    # 将信息保存到文件
    File.write!(filename, "Compilation Info:\n#{inspect(info, pretty: true)}")
    
    # 在编译时打印信息
    IO.puts("Compiling module: #{inspect(module)}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Saved compilation info to: #{filename}")
    
    # 返回一个简单的表达式，宏的主要作用是副作用
    quote do
      @compilation_info unquote(Macro.to_string(info))
    end
  end
end