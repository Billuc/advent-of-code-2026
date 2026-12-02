import gleam/dict
import gleam/list
import gleam/result
import gleam/string

const alphabet: String = "roygbv"

pub fn day2_part1(input: String) -> Int {
  calc_total_distance("r", 0, input) |> result.unwrap(0)
}

fn calc_total_distance(
  current_pos: String,
  current_distance: Int,
  next_positions: String,
) -> Result(Int, Nil) {
  case next_positions |> string.pop_grapheme() {
    Error(_) -> Ok(current_distance)
    Ok(#(next, rest)) -> {
      let next_step = calc_distance(current_pos, next)
      case next_step {
        Error(Nil) -> Error(Nil)
        Ok(step) -> calc_total_distance(next, current_distance + step, rest)
      }
    }
  }
}

fn calc_distance(from: String, to: String) -> Result(Int, Nil) {
  let sequence = positions()
  let sequence_size = sequence |> dict.size

  use current_pos_in_sequence <- result.try(sequence |> dict.get(from))
  use next_pos_in_sequence <- result.try(sequence |> dict.get(to))

  case current_pos_in_sequence, next_pos_in_sequence {
    c, n if c == n -> sequence_size
    c, n if c > n -> sequence_size - c + n
    c, n -> n - c
  }
  |> Ok
}

fn positions() -> dict.Dict(String, Int) {
  dict.from_list([
    #("r", 0),
    #("o", 1),
    #("y", 2),
    #("g", 3),
    #("b", 4),
    #("v", 5),
  ])
}

pub fn day2_part2(input: String) -> #(String, Int) {
  rearrange_input("r", 0, "", input)
  |> result.unwrap(#("", 0))
}

fn rearrange_input(
  current_pos: String,
  current_distance: Int,
  rearranged_input: String,
  input: String,
) -> Result(#(String, Int), Nil) {
  case next_furthest_letter(current_pos, input) {
    Error(Nil) -> Ok(#(rearranged_input, current_distance))
    Ok(#(next_pos, next_input)) -> {
      case calc_distance(current_pos, next_pos) {
        Error(Nil) -> Error(Nil)
        Ok(distance) ->
          rearrange_input(
            next_pos,
            current_distance + distance,
            rearranged_input <> next_pos,
            next_input,
          )
      }
    }
  }
}

fn next_furthest_letter(
  current: String,
  input: String,
) -> Result(#(String, String), Nil) {
  let letters_to_test =
    { alphabet <> alphabet }
    |> string.reverse
    |> string.crop(current)
    |> string.to_graphemes()
    |> list.take(6)

  use letter <- list.find_map(letters_to_test)

  case string.split_once(input, letter) {
    Error(Nil) -> Error(Nil)
    Ok(#(before, after)) -> Ok(#(letter, before <> after))
  }
}
