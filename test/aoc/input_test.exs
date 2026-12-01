defmodule AdventOfCode2026.InputTest do
  use ExUnit.Case, async: true

  test "format le numéro du jour sur deux chiffres" do
    assert AdventOfCode2026.Input.path(1) == "priv/inputs/day01.txt"
    assert AdventOfCode2026.Input.path(12) == "priv/inputs/day12.txt"
  end
end