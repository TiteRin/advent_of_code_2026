defmodule AdventOfCode2026.Day01 do
  @moduledoc "Puzzle Dusty Shed de l’Advent of Code 2026"

  alias AdventOfCode2026.Input

  def parse(text) do
    text |> String.split()
  end

  def most_common(id_list) do
    id_list
    |> list_sorted_by_frequencies()
    |> Enum.take(3)
  end

  def less_common(id_list) do
    id_list
    |> list_sorted_by_frequencies()
    |> Enum.take(-3)
  end

  def multiply(id_list) do
    id_list
    |> Enum.product()
  end

  def part1() do
    Input.read(1)
    |> parse()
    |> most_common()
    |> multiply()
  end

  def part2() do
    Input.read(1)
    |> parse()
    |> less_common()
    |> multiply()
  end

  defp list_sorted_by_frequencies(id_list) do
    id_list
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> Enum.map(&elem(&1, 0))
    |> Enum.map(fn elem -> String.to_integer(elem) end)
  end
end