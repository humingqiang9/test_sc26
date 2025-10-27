defmodule MacroProjectTest do
  use ExUnit.Case
  doctest MacroProject

  test "greets the world" do
    assert MacroProject.hello() == :world
  end
end
