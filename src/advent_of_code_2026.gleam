import advent_of_code_2026/day1
import advent_of_code_2026/day2
import advent_of_code_2026/day3
import advent_of_code_2026/day4
import advent_of_code_2026/day5
import advent_of_code_2026/day6
import advent_of_code_2026/day7
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

pub fn main() -> Nil {
  io.println("Hello from advent_of_code_2026!")

  io.println("=== DAY 1 ===")
  let assert Ok(input) =
    simplifile.read("./src/advent_of_code_2026/input_day1.txt")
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

  io.println("\n=== DAY 2 ===")
  let assert Ok(input) =
    simplifile.read("./src/advent_of_code_2026/input_day2.txt")
  let result = day2.day2_part1(input)
  io.println("Part 1 : " <> result |> int.to_string)

  let result = day2.day2_part2(input)
  io.println("Part 2 : " <> result.0 <> " = " <> result.1 |> int.to_string)

  io.println("\n=== DAY 3 ===")
  let assert Ok(input) =
    simplifile.read("./src/advent_of_code_2026/input_day3.txt")
  let result = day3.day3_part1(input)
  io.println("Part 1 : " <> result |> int.to_string)

  //let result = day3.day3_part2(input)
  //io.println("Part 2 : " <> result |> int.to_string)

  io.println("\n=== DAY 4 ===")
  let assert Ok(input) =
    simplifile.read("./src/advent_of_code_2026/input_day4.txt")
  let assert Ok(result) = day4.day4_part1(input)
  io.println("Part 1 : " <> result |> int.to_string)

  let assert Ok(result) = day4.day4_part2(input)
  io.println("Part 2 : " <> result |> int.to_string)

  io.println("\n=== DAY 5 ===")
  let assert Ok(input) =
    simplifile.read("./src/advent_of_code_2026/input_day5.txt")
  let result = day5.day5_part1(input)
  io.println("Part 1 : " <> result |> int.to_string)

  let result = day5.day5_part2(input)
  io.println("Part 2 : " <> result |> int.to_string)

  io.println("\n=== DAY 6 ===")
  let assert Ok(input) =
    simplifile.read("./src/advent_of_code_2026/input_day6.txt")
  let result = day6.day6_part1(input)
  io.println("Part 1 : " <> result |> int.to_string)

  let result = day6.day6_part2(input, #(47, 30), #(29, 59), #(56, 35), 2026)
  io.println(
    "Part 2 : " <> int.to_string(result.0) <> "," <> int.to_string(result.1),
  )

  io.println("\n=== DAY 7 ===")
  let assert Ok(input) =
    simplifile.read("./src/advent_of_code_2026/input_day7.txt")
  let result = day7.day7_part1(input)
  io.println(
    "Part 1 : " <> int.to_string(result.0) <> "," <> int.to_string(result.1),
  )

  let result = day7.day7_part2(input)
  io.println(
    "Part 2 : " <> int.to_string(result.0) <> "," <> int.to_string(result.1),
  )
}
