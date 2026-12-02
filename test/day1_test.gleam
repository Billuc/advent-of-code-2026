import advent_of_code_2026/day1

pub fn day1_part1_provided_example_test() {
  let input = [
    57,
    57,
    55,
    57,
    76,
    78,
    57,
    45,
    43,
    78,
    43,
    76,
    43,
    78,
    57,
    45,
    57,
    76,
    43,
    43,
    76,
  ]

  let output = day1.day1_part1(input)

  assert output == 186_276
}

pub fn day1_part2_provided_example_test() {
  let input = [
    57,
    57,
    55,
    57,
    76,
    78,
    57,
    45,
    43,
    78,
    43,
    76,
    43,
    78,
    57,
    45,
    57,
    76,
    43,
    43,
    76,
  ]

  let output = day1.day1_part2(input)

  assert output == 193_050
}
