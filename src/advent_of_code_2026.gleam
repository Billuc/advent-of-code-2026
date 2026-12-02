import advent_of_code_2026/day1
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

pub fn main() -> Nil {
  io.println("Hello from advent_of_code_2026!")

  io.println("=== DAY 1 ===")
  let assert Ok(input) = simplifile.read("./src/advent_of_code_2026/input.txt")
  let assert Ok(ids) =
    input
    |> string.split("\n")
    |> list.map(string.trim)
    |> list.filter(fn(l) { !string.is_empty(l) })
    |> list.try_map(int.parse)
  let result = day1.day1_part1(ids)
  io.println("Part 1 : " <> result |> int.to_string)

  let result = day1.day1_part2(ids)
  io.println("Part 2 : " <> result |> int.to_string)
}
