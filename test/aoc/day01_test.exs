defmodule AdventOfCode2026.Day01Test do
  use ExUnit.Case, async: true
  alias AdventOfCode2026.Day01

  @example_input """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
"""

  @example_list [
    "57",
    "57",
    "55",
    "57",
    "76",
    "78",
    "57",
    "45",
    "43",
    "78",
    "43",
    "76",
    "43",
    "78",
    "57",
    "45",
    "57",
    "76",
    "43",
    "43",
    "76"
  ]

  @example_list_most_common [43, 57, 76]
  @example_list_less_common [45, 55, 78]
  @example_solution 186_276


  describe("part1") do

    test "une liste d’identifiants est parsée en tableau" do
      assert Day01.parse(@example_input) == @example_list
    end

    test "les trois id les plus communs de l’exemple sont 76, 57 et 43" do
      assert Day01.most_common(@example_list) |> Enum.sort() == @example_list_most_common
    end

    test "le résultat du puzzle est 186 276" do
      assert Day01.multiply(@example_list_most_common) == @example_solution
    end
  end

  describe("part 2") do
    test "les trois id les moins communs de l’exemple sont 45, 78, et 55" do
      assert Day01.less_common(@example_list) |> Enum.sort() == @example_list_less_common
    end
  end
end