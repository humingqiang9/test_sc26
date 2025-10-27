defmodule CompilerInfo do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save_compile_info(message) do
    # 获取当前时间戳作为随机部分的一部分
    timestamp = System.system_time(:second)
    # 生成随机数
    random_num = :rand.uniform(1000000)
    # 组合成随机文件名
    filename = "compile_info_#{timestamp}_#{random_num}.ex"
    
    # 编译时信息
    compile_info = %{
      message: unquote(message),
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      timestamp: timestamp,
      node: Node.self()
    }
    
    # 将信息转换为字符串
    info_string = 
      "# Compile-time info\n" <>
      "Message: #{inspect(compile_info.message)}\n" <>
      "File: #{compile_info.file}\n" <>
      "Line: #{compile_info.line}\n" <>
      "Module: #{inspect(compile_info.module)}\n" <>
      "Function: #{inspect(compile_info.function)}\n" <>
      "Timestamp: #{compile_info.timestamp}\n" <>
      "Node: #{inspect(compile_info.node)}\n"
    
    # 保存到随机命名的文件
    File.write(filename, info_string)
    
    # 在编译时打印信息
    IO.puts("Compile-time info saved to: #{filename}")
    IO.puts(info_string)
    
    # 返回一个简单的值（在实际使用中，这里可以返回任何需要的表达式）
    quote do
      unquote(inspect(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfo
  
  # 使用宏
  CompilerInfo.print_and_save_compile_info("This is a test message during compilation")
  
  def test_function do
    :ok
  end
end