defmodule AdventOfCode2026.Day02Test do
  use ExUnit.Case, async: true
  alias AdventOfCode2026.Day02

  describe "distance" do
    for {from, to, expected } <- [
      {"r", "o", 1},
      {"r", "v", 5},
      {"v", "r", 1},
      {"g", "o", 4},
      {"r", "r", 6}
    ] do
      test "de #{from} vers #{to} vaut #{expected}" do
        assert Day02.distance(unquote(from), unquote(to)) == unquote(expected)
      end
    end
  end


  describe "part1" do
    test "A robot with program roygbv would travel a total distance of 11" do
      assert Day02.travels("roygbv") == 11;
    end

    test "A robot with program vbgyor would travel a total distance of 30" do
      assert Day02.travels("vbgyor") == 30;
    end

    test "A robot with program vvvvvv would travel a total distance of 35" do
      assert Day02.travels("vvvvvv") == 35;
    end
  end

  describe "part2" do

  end
end