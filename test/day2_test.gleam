import advent_of_code_2026/day2

pub fn day2_part1_example1_test() {
  let input = "obbvb"

  let output = day2.day2_part1(input)

  assert output == 16
}

pub fn day2_part1_example2_test() {
  let input = "roygbv"

  let output = day2.day2_part1(input)

  assert output == 11
}

pub fn day2_part1_example3_test() {
  let input = "vbgyor"

  let output = day2.day2_part1(input)

  assert output == 30
}

pub fn day2_part1_example4_test() {
  let input = "vvvvvv"

  let output = day2.day2_part1(input)

  assert output == 35
}

pub fn day2_part2_example1_test() {
  let input = "rybryb"

  let output = day2.day2_part2(input)

  assert output == #("rrbbyy", 32)
}

pub fn day2_part2_example2_test() {
  let input = "vrvbvg"

  let output = day2.day2_part2(input)

  assert output == #("rvvvbg", 33)
}

pub fn day2_part2_example3_test() {
  let input = "groovyyoyo"

  let output = day2.day2_part2(input)

  assert output.1 == 55
}

pub fn day2_part2_example4_test() {
  let input = "roygbvroygbvroygbv"

  let output = day2.day2_part2(input)

  assert output.1 == 103
}
