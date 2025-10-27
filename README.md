# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 宏定义

`CompilerInfo.print_and_save_compile_info/1` 宏在编译时执行以下操作：

1. 生成一个包含时间戳和随机数的随机文件名
2. 收集编译时信息：
   - 传递的消息
   - 当前文件路径
   - 当前行号
   - 当前模块
   - 当前函数
   - 时间戳
   - 节点信息
3. 将信息保存到随机命名的.ex文件中
4. 在编译时打印信息到控制台

## 使用方法

```elixir
defmodule TestModule do
  require CompilerInfo
  
  # 使用宏
  CompilerInfo.print_and_save_compile_info("This is a test message during compilation")
  
  def test_function do
    :ok
  end
end
```

## 文件说明

- `compiler_info_macro_complete.ex` - 包含宏定义和使用示例的完整文件
- `compiler_info_macro.ex` - 原始版本的宏定义

## 工作原理

Elixir的宏在编译时执行，允许在编译期间进行代码生成和元编程。这个宏利用了这个特性来：
- 收集编译时上下文信息
- 生成唯一的文件名（基于时间戳和随机数）
- 将信息写入文件
- 在编译期间输出信息

当包含此宏的代码被编译时（例如使用 `elixirc` 命令），宏将执行并创建一个随机命名的.ex文件，其中包含编译时收集的信息。