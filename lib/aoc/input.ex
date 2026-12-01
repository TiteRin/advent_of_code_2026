defmodule AdventOfCode2026.Input do
  @moduledoc "Lecture des inputs du puzzle depuis priv/inputs/."

  def path(day), do: "priv/inputs/day#{format(day)}.txt"

  def read(day) do
    day
    |> path()
    |> File.read!()
  end

  defp format(day) do
    day
    |> to_string()
    |> String.pad_leading(2, "0")
  end
end