defmodule Day03Test do
  use ExUnit.Case
  doctest Day03

  test "counter tree in grid" do
    assert Day03.solve() == 1
  end
end
