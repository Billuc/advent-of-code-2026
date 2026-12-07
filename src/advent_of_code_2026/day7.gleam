import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/string

pub fn day7_part1(input: String) -> #(Int, Int) {
  input
  |> parse_input()
  |> calc_position_of_point("SHOVEL")
  |> result.unwrap(#(-1, -1))
}

type Instruction {
  Absolute(coords: #(Int, Int))
  Relative(dx: Int, dy: Int, from: String)
  Halfway(point_a: String, point_b: String)
}

fn parse_input(input: String) -> dict.Dict(String, Instruction) {
  let lines =
    input
    |> string.trim()
    |> string.split("\n")
    |> list.map(string.trim)

  use res, line <- list.fold(lines, dict.new())

  case line |> string.split_once(" is ") {
    Error(_) -> res
    Ok(#(id, pos)) -> {
      case pos {
        "at " <> coords -> res |> dict.insert(id, parse_coord(coords))
        "between " <> points -> res |> dict.insert(id, parse_between(points))
        _ -> res |> dict.insert(id, parse_relative(pos))
      }
    }
  }
}

fn parse_relative(pos: String) -> Instruction {
  case pos |> string.split_once(" from ") {
    Error(_) -> Relative(0, 0, "")
    Ok(#(coords, point)) -> {
      case coords |> string.split_once(",") {
        Error(_) -> Relative(0, 0, "")
        Ok(#(before, after)) -> {
          case int.parse(before), int.parse(after) {
            Ok(dx), Ok(dy) -> Relative(dx, dy, point)
            _, _ -> Relative(0, 0, "")
          }
        }
      }
    }
  }
}

fn parse_between(points: String) -> Instruction {
  case points |> string.split_once(" and ") {
    Error(_) -> Halfway("", "")
    Ok(#(before, after)) -> Halfway(before, after)
  }
}

fn parse_coord(coords: String) -> Instruction {
  case coords |> string.split_once(",") {
    Error(_) -> Absolute(#(-1, -1))
    Ok(#(before, after)) -> {
      case int.parse(before), int.parse(after) {
        Ok(x), Ok(y) -> Absolute(#(x, y))
        _, _ -> Absolute(#(-1, -1))
      }
    }
  }
}

fn calc_position_of_point(
  instructions: dict.Dict(String, Instruction),
  current_point: String,
) -> Result(#(Int, Int), Nil) {
  case instructions |> dict.get(current_point) {
    Error(_) -> reverse_calc_position_of_point(instructions, current_point)
    Ok(Absolute(coords)) -> Ok(coords)
    Ok(Relative(dx:, dy:, from:)) -> {
      calc_position_of_point(instructions, from)
      |> result.map(fn(point) { #(point.0 + dx, point.1 + dy) })
    }
    Ok(Halfway(point_a:, point_b:)) -> {
      let a = calc_position_of_point(instructions, point_a)
      let b = calc_position_of_point(instructions, point_b)

      case a, b {
        Ok(a), Ok(b) -> {
          let assert Ok(x) = int.divide(a.0 + b.0, 2)
          let assert Ok(y) = int.divide(a.1 + b.1, 2)

          Ok(#(x, y))
        }
        _, _ -> Error(Nil)
      }
    }
  }
}

pub fn day7_part2(input: String) -> #(Int, Int) {
  input
  |> parse_input()
  |> calc_position_of_point("X")
  |> result.unwrap(#(-1, -1))
}

fn reverse_calc_position_of_point(
  instructions: dict.Dict(String, Instruction),
  point_to_find: String,
) -> Result(#(Int, Int), Nil) {
  try_reverse_calculations(
    instructions
      |> dict.to_list(),
    point_to_find,
    instructions,
  )
}

fn try_reverse_calculations(
  instructions: List(#(String, Instruction)),
  point_to_find: String,
  all_instructions: dict.Dict(String, Instruction),
) {
  case instructions {
    [] -> Error(Nil)
    [#(name, instr), ..rest] -> {
      case instr {
        Relative(dx:, dy:, from:) if from == point_to_find -> {
          calc_position_of_point(all_instructions |> dict.delete(name), name)
          |> echo
          |> result.map(fn(pos) { #(pos.0 - dx, pos.1 - dy) })
        }
        Halfway(point_a:, point_b:) if point_a == point_to_find -> {
          let b =
            calc_position_of_point(
              all_instructions |> dict.delete(name),
              point_b,
            )
          let to =
            calc_position_of_point(all_instructions |> dict.delete(name), name)

          echo b
          echo to

          case b, to {
            Ok(b), Ok(to) ->
              Ok(#(b.0 + 2 * { to.0 - b.0 }, b.1 + 2 * { to.1 - b.1 }))
            _, _ -> Error(Nil)
          }
        }
        Halfway(point_a:, point_b:) if point_b == point_to_find -> {
          let a =
            calc_position_of_point(
              all_instructions |> dict.delete(name),
              point_a,
            )
          let to =
            calc_position_of_point(all_instructions |> dict.delete(name), name)

          echo a
          echo to

          case a, to {
            Ok(a), Ok(to) ->
              Ok(#(a.0 + 2 * { to.0 - a.0 }, a.1 + 2 * { to.1 - a.1 }))
            _, _ -> Error(Nil)
          }
        }
        _ -> try_reverse_calculations(rest, point_to_find, all_instructions)
      }
    }
  }
}
