defmodule Day01Test do
  use ExUnit.Case
  doctest Day01

  test "part 1" do
    assert Day01.solve("input_test.txt", :desc) == 186_276
  end
end
