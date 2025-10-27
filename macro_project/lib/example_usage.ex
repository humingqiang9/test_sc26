defmodule ExampleUsage do
  require CompilerInfo

  def example_function do
    IO.puts("Calling macro from example_function...")
    CompilerInfo.print_compile_info()
  end

  defmacro macro_using_compiler_info do
    quote do
      IO.puts("Macro calling CompilerInfo macro...")
      CompilerInfo.print_compile_info()
    end
  end

  def run_examples do
    # Example 1: Direct function call
    IO.puts("=== Example 1: Direct function call ===")
    example_function()

    # Example 2: Macro calling macro
    IO.puts("\n=== Example 2: Macro calling macro ===")
    macro_using_compiler_info()

    # Example 3: Direct macro call
    IO.puts("\n=== Example 3: Direct macro call ===")
    CompilerInfo.print_compile_info()
  end
end