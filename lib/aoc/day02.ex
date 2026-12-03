defmodule AdventOfCode2026.Day02 do
  @moduledoc "Puzzle Fulminating Farmland de l’Advent of Code 2026"

  alias AdventOfCode2026.Input

  @colors ["r", "o", "y", "g", "b", "v"]

  def distance(from, to) do
    fromPos = Enum.find_index(@colors, fn letter -> letter == from end)
    toPos = Enum.find_index(@colors, fn letter -> letter == to end)

    if fromPos == toPos, do: 6, else: Integer.mod(toPos - fromPos, 6)
  end


  def travels(program) do
    program
    |> String.graphemes()
    |> Enum.reduce({"r", 0}, fn waypoint, { currentPos, totalDistance } ->
      {
        waypoint,
        totalDistance + distance(currentPos, waypoint)
      }
    end)
    |> elem(1)
  end

  def part1() do
    Input.read(2)
    |> travels
  end

end