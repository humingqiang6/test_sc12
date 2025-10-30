defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个Elixir宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    function = __CALLER__.function

    # 生成随机文件名
    random_name = generate_random_filename()

    # 编译时信息
    info = %{
      file: file,
      line: line,
      module: module,
      function: function,
      timestamp: DateTime.utc_now() |> DateTime.to_string()
    }

    # 打印信息到控制台
    IO.puts("Compile-time information:")
    IO.puts("File: #{info.file}")
    IO.puts("Line: #{info.line}")
    IO.puts("Module: #{info.module}")
    IO.puts("Function: #{inspect(info.function)}")
    IO.puts("Timestamp: #{info.timestamp}")

    # 保存信息到随机命名的文件
    content = """
    # Compile-time Information
    # Generated at: #{info.timestamp}

    %{
      file: "#{info.file}",
      line: #{info.line},
      module: #{inspect(info.module)},
      function: #{inspect(info.function)},
      timestamp: "#{info.timestamp}"
    }
    """

    File.write!(random_name, content)
    IO.puts("Compile-time information saved to: #{random_name}")

    # 返回nil，因为宏只是用于打印和保存信息
    quote do
      nil
    end
  end

  defp generate_random_filename do
    timestamp = System.system_time(:second)
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    "compile_info_#{timestamp}_#{random_suffix}.ex"
  end
end

# 示例使用
defmodule Example do
  use CompilerInfoMacro

  def test_function do
    print_compile_info()
    :ok
  end
end