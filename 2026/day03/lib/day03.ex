defmodule Day03 do
  def read_file(filename) do
    filename
    |> File.read!()
    |> String.split("\n", trim: true)
    |> Enum.map(&String.graphemes/1)
  end

  def count_squares(matrix) do
    rows = length(matrix)
    cols = length(hd(matrix))

    Enum.reduce(0..(rows - 2), 0, fn r1, acc ->
      Enum.reduce(0..(cols - 2), acc, fn c1, acc ->
        max_side = min(rows - r1 - 1, cols - c1 - 1)

        Enum.reduce(1..max_side, acc, fn side, acc ->
          if square?(matrix, r1, c1, side) do
            acc + 1
          else
            acc
          end
        end)
      end)
    end)
  end

  defp square?(matrix, r, c, side) do
    at(matrix, r, c) == "#" and
      at(matrix, r, c + side) == "#" and
      at(matrix, r + side, c) == "#" and
      at(matrix, r + side, c + side) == "#"
  end

  defp at(matrix, row, col) do
    Enum.at(Enum.at(matrix, row), col)
  end

  defp square?(matrix, r1, c1, side) do 
    at(matrix, r1, c1) == "#" and
    at(matrix, r1, c1 + side) == "#" and
    at(matrix, r1 + side, c1) == "#" and
    at(matrix, r1 + side, c1 + side) == "#"  
  end
      
  def solve(filename) do
    filename
    |> read_file()
    |> count_squares()
  end
end
