# Elixir宏模拟实现

## 项目说明

本项目实现了在没有Elixir环境的情况下模拟Elixir宏的功能，展示如何定义一个宏来打印编译时信息并保存到随机命名的.ex文件中。

## 文件说明

1. `compiler_info_macro_simulator.py` - Python脚本，模拟Elixir宏行为
2. `elixir_macro_example.ex` - 实际的Elixir宏代码（语法正确，但需要Elixir环境运行）
3. `ExampleModule_*.ex` - 由模拟器生成的随机命名.ex文件示例
4. `compiler_info_macro.ex` - 初始的Elixir宏代码

## Elixir宏概念解释

Elixir宏是一种元编程工具，允许在编译时生成和操作代码。宏在编译期间执行，可以访问编译时信息，如：
- `__CALLER__.module` - 调用宏的模块
- `__CALLER__.file` - 调用宏的文件路径
- `__CALLER__.line` - 调用宏的行号

## 模拟器功能

Python模拟器实现了以下功能：
1. 模拟宏在编译时收集信息的行为
2. 生成包含时间戳和随机数的随机文件名
3. 将编译时信息保存到.ex文件中
4. 文件内容格式化为Elixir模块语法

## 运行结果

运行模拟器后，会生成一个随机命名的.ex文件，文件名格式为：`ModuleName_timestamp_randomNumber.ex`，内容包含编译时收集的各种信息。

## 实际Elixir环境中的使用

如果在Elixir环境中，可以使用如下命令编译和运行：

```elixir
# 编译宏模块
elixirc compiler_info_macro.ex

# 或者在iex中测试
iex> c "compiler_info_macro.ex"
iex> defmodule TestModule do
...>   require CompilerInfoMacro
...>   CompilerInfoMacro.print_compile_time_info(:TestModule)
...> end
```