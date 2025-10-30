defmodule GreetingModule do
  @doc \"\"\" 
  Функция приветствия, возвращает строку приветствия.
  \"\"\"
  def greet(name) do
    "Hello, #{name}!"
  end

  @doc \"\"\" 
  Функция приветствия без аргументов, возвращает общее приветствие.
  \"\"\"
  def greet do
    "Hello, World!"
  end
end