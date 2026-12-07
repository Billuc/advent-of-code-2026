import advent_of_code_2026/day6

pub fn day6_part1_example1_test() {
  let input =
    "
    7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
"

  let output = day6.day6_part1(input)

  assert output == 6
}

pub fn day6_part2_example1_test() {
  let input =
    "
    7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
"
  let coords_one = #(11, 20)
  let coords_two = #(10, 22)
  let coords_three = #(12, 20)

  let output = day6.day6_part2(input, coords_one, coords_two, coords_three, 7)

  assert output == #(12, 22)
}
