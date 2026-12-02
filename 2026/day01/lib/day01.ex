defmodule Day01 do
  @moduledoc """
  Documentation for `Day01`.
  """

  @doc """
  Hello world.
  """
  def solve(filename, order \\ :asc) do
    filename
    |> read_file_to_list()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, value} -> value end, order)
    |> IO.inspect()
    |> Enum.take(3)
    |> Enum.product_by(fn {key, _} -> key end )
  end

  defp read_file_to_list(filename) do
    File.read(filename)
    |> case do 
      {:ok, content} ->
        content |> String.split("\n", trim: true)
        |> Enum.map(&String.to_integer/1)
      {:error, _} = error -> error
    end
  end
end
