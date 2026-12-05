import advent_of_code_2026/day5

pub fn day5_part1_example1_test() {
  let input = "[9] [*9] [/2] [1->9] [oct] [bksp]"

  let output = day5.day5_part1(input)

  assert output == 4268
}

pub fn day5_part2_example1_test() {
  let input = "[9] [*9] [/2] [1->9] [oct] [bksp]"

  let output = day5.day5_part2(input)

  assert output == 35_332_647
}
