import advent_of_code_2026/day7

pub fn day7_part1_example1_test() {
  let input =
    "A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B"

  let output = day7.day7_part1(input)

  assert output == #(10_185, 13_797)
}
