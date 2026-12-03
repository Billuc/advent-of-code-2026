import advent_of_code_2026/day3

pub fn day3_part1_example1_test() {
  let input = "#...#\n.....\n.....\n.....\n#...#"

  let output = day3.day3_part1(input)

  assert output == 1
}

pub fn day3_part1_example2_test() {
  let input = ".#..#\n.....\n.....\n.#..#\n....."

  let output = day3.day3_part1(input)

  assert output == 1
}

pub fn day3_part1_example3_test() {
  let input = ".....\n.....\n.##..\n.##..\n....."

  let output = day3.day3_part1(input)

  assert output == 1
}

pub fn day3_part1_example4_test() {
  let input = "#.###\n.##.#\n##.##\n.#.#.\n.##.#"

  let output = day3.day3_part1(input)

  assert output == 1
}

pub fn day3_part1_example5_test() {
  let input = "#..#\n.##.\n.##.\n#..#"

  let output = day3.day3_part1(input)

  assert output == 2
}

pub fn day3_part1_example6_test() {
  let input = "#...#\n.....\n..#.#\n.....\n#.#.#"

  let output = day3.day3_part1(input)

  assert output == 2
}

pub fn day3_part1_example7_test() {
  let input = "#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#"

  let output = day3.day3_part1(input)

  assert output == 2
}

pub fn day3_part1_example8_test() {
  let input = ".##..\n.##.#\n.....\n#.##.\n..##."

  let output = day3.day3_part1(input)

  assert output == 2
}

pub fn day3_part1_example9_test() {
  let input = "#.#.#\n.....\n#.#.#\n.....\n#.#.#"

  let output = day3.day3_part1(input)

  assert output == 5
}

pub fn day3_part1_example10_test() {
  let input = "#####\n#####\n#####\n#####\n#####"

  let output = day3.day3_part1(input)

  assert output == 30
}

// ------ PART 2 -------

pub fn day3_part2_example1_test() {
  let input =
    "#...#
.....
.....
.....
#...#"

  let output = day3.day3_part2(input)

  assert output == 1
}

pub fn day3_part2_example2_test() {
  let input =
    ".#...
....#
.....
#....
...#."

  let output = day3.day3_part2(input)

  assert output == 1
}

pub fn day3_part2_example3_test() {
  let input =
    "..#..
.....
#...#
.....
..#.."

  let output = day3.day3_part2(input)

  assert output == 1
}

pub fn day3_part2_example4_test() {
  let input =
    "....#..
.......
#......
.......
......#
.......
..#...."

  let output = day3.day3_part2(input)

  assert output == 1
}

pub fn day3_part2_example5_test() {
  let input =
    "#..#..#
.......
.......
#..#..#
.......
.......
#..#..#"

  let output = day3.day3_part2(input)

  assert output == 6
}

pub fn day3_part2_example6_test() {
  let input =
    "..#....
....#..
.#....#
...#...
#....#.
..#....
....#.."

  let output = day3.day3_part2(input)

  assert output == 6
}

pub fn day3_part2_example7_test() {
  let input =
    "#.###
.##.#
##.##
.#.#.
.##.#"

  let output = day3.day3_part2(input)

  assert output == 5
}

pub fn day3_part2_example8_test() {
  let input =
    "#######
#######
#######
#######
#######
#######
#######"

  let output = day3.day3_part2(input)

  assert output == 196
}
