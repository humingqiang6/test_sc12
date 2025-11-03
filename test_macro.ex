defmodule TestModule do
  require MacroLogger
  MacroLogger.log_compilation_info(__MODULE__)

  def test_function do
    :ok
  end
end