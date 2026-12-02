defmodule Day02 do
  @waypoints ~w(r o y g b v)

  @waypoint_indexes @waypoints
                    |> Enum.with_index()
                    |> Map.new()

  @matrix (for current <- 0..5 do
    for target <- 0..5 do
      rem(target - current + 5, 6) + 1
    end
  end)

  def part_one do
    with {:ok, program} <- read_file("input.txt") do
      program
      |> String.graphemes()
      |> Enum.reduce({0, 0}, fn instruction, {position, distance} ->
        target = @waypoint_indexes[instruction]

        steps = @matrix
                |> Enum.at(position)
                |> Enum.at(target)

        {target, distance + steps}
      end)
      |> elem(1)
    end
  end

  def part_two do
    with {:ok, program} <- read_file("input.txt") do
      instructions =
        program
        |> String.graphemes()
        |> Enum.frequencies()

      program
      |> String.graphemes()
      |> Enum.reduce({0, 0, instructions}, fn _, {position, distance, remaining} ->
        {instruction, count} =
          Enum.max_by(remaining, fn {instruction, _count} ->
            target = @waypoint_indexes[instruction]

            @matrix
            |> Enum.at(position)
            |> Enum.at(target)
          end)

        target = @waypoint_indexes[instruction]

        steps =
          @matrix
          |> Enum.at(position)
          |> Enum.at(target)

        remaining =
          if count == 1 do
            Map.delete(remaining, instruction)
          else
            Map.put(remaining, instruction, count - 1)
          end

        {target, distance + steps, remaining}
      end)
      |> elem(1)
    end
  end

  def read_file(filename) do
    case File.read(filename) do
      {:ok, content} -> {:ok, String.trim(content)}
      {:error, _} = error -> error
    end
  end
end

