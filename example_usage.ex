# 引入宏定义
defmodule Example do
  require CompileInfoMacro

  # 使用宏打印编译时信息
  CompileInfoMacro.print_compile_info("This is a test message")

  def test_function do
    # 在函数内部使用宏
    CompileInfoMacro.print_compile_info("Inside a function", %{param: "value", type: "function_call"})
    :ok
  end

  def another_function(x) do
    CompileInfoMacro.print_compile_info("Function with parameter", %{param_value: x})
    x * 2
  end
end

# 编译模块以触发宏执行
IO.puts("Compiling Example module...")