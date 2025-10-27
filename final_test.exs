# 定义宏的模块
defmodule CompilerInfo do
  @moduledoc """
  A module that provides a macro to print and save compile-time information.
  """

  defmacro print_compile_info do
    quote do
      # 获取编译时信息
      file = __ENV__.file
      line = __ENV__.line
      module = __MODULE__
      function = elem(__ENV__.function, 0) || "N/A"
      context = __ENV__.context
      aliases = __ENV__.aliases
      requires = __ENV__.requires
      functions = __ENV__.functions
      macros = __ENV__.macros

      # 创建编译时信息的映射
      compile_info = %{
        file: file,
        line: line,
        module: module,
        function: function,
        context: context,
        aliases: aliases,
        requires: requires,
        functions: functions,
        macros: macros,
        timestamp: DateTime.utc_now()
      }

      # 打印信息到控制台
      IO.puts("=== Compile-time Information ===")
      IO.puts("File: #{inspect(file)}")
      IO.puts("Line: #{inspect(line)}")
      IO.puts("Module: #{inspect(module)}")
      IO.puts("Function: #{inspect(function)}")
      IO.puts("Context: #{inspect(context)}")
      IO.puts("Timestamp: #{inspect(compile_info.timestamp)}")
      IO.puts("==============================")

      # 生成随机文件名
      random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
      filename = Path.join(System.tmp_dir!(), "#{random_name}.ex")

      # 将信息保存到文件
      File.write!(filename, "Compile-time Information:\n#{inspect(compile_info, pretty: true)}")

      IO.puts("Compile-time information saved to: #{filename}")
      
      # 返回:ok作为表达式的值
      :ok
    end
  end
end

# 在另一个模块中使用宏
defmodule TestModule do
  require CompilerInfo

  def example_function do
    CompilerInfo.print_compile_info()
    :completed
  end

  defmacro macro_that_uses_compiler_info do
    quote do
      CompilerInfo.print_compile_info()
    end
  end
end

# 测试使用宏
IO.puts("Testing macro usage:")
TestModule.example_function()

IO.puts("\nTesting macro called from another macro:")
TestModule.macro_that_uses_compiler_info()

IO.puts("\nTesting direct macro call (require needed):")
require CompilerInfo
CompilerInfo.print_compile_info()