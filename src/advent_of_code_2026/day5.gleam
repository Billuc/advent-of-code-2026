import gleam/bool
import gleam/int
import gleam/list
import gleam/result
import gleam/set
import gleam/string

pub fn day5_part1(input: String) {
  parse_operations(string.trim(input), [])
  |> result.map(get_reachable_numbers)
  |> result.map(calc_output)
  |> result.unwrap(0)
}

type Operation {
  Append(number: Int)
  Multiply(by: Int)
  Divide(by: Int)
  Replace(number: Int, by: Int)
  Octalize
  Pop
}

fn parse_operations(
  input: String,
  accumulator: List(Operation),
) -> Result(List(Operation), Nil) {
  case input {
    "" -> Ok(accumulator)
    " " <> rest -> parse_operations(rest, accumulator)
    "[" <> rest -> {
      case rest |> string.split_once("]") {
        Ok(#(op, rest)) ->
          case parse_operation(op) {
            Ok(operation) -> parse_operations(rest, [operation, ..accumulator])
            Error(_) -> Error(Nil)
          }
        Error(_) -> Error(Nil)
      }
    }
    _ -> Error(Nil)
  }
}

fn parse_operation(op_string: String) -> Result(Operation, Nil) {
  case op_string {
    "oct" -> Ok(Octalize)
    "bksp" -> Ok(Pop)
    "*" <> operand -> int.parse(operand) |> result.map(Multiply)
    "/" <> operand -> int.parse(operand) |> result.map(Divide)
    _ -> {
      case string.split_once(op_string, "->") {
        Ok(#(before, after)) ->
          case int.parse(before), int.parse(after) {
            Ok(number), Ok(by) -> Ok(Replace(number, by))
            _, _ -> Error(Nil)
          }
        Error(_) -> int.parse(op_string) |> result.map(Append)
      }
    }
  }
}

fn get_reachable_numbers(operations: List(Operation)) -> set.Set(Int) {
  let results = set.new() |> set.insert(0)

  apply_operations_and_keep_result(0, operations, results, 3)
}

fn apply_operations_and_keep_result(
  current: Int,
  operations: List(Operation),
  results: set.Set(Int),
  max: Int,
) -> set.Set(Int) {
  case max {
    0 -> results
    _ -> {
      use results, op1 <- list.fold(operations, results)
      let res = apply_operation(current, op1)
      let results = results |> set.insert(res)
      apply_operations_and_keep_result(res, operations, results, max - 1)
    }
  }
}

fn apply_operation(current: Int, operation: Operation) -> Int {
  case operation {
    Append(number:) -> current * 10 + number
    Multiply(by:) -> current * by
    Divide(by:) -> current / by
    Replace(number:, by:) -> replace_digits(current, [], number, by)
    Octalize -> octalize(current, [])
    Pop -> current / 10
  }
}

fn octalize(current: Int, accumulated: List(Int)) -> Int {
  case current {
    0 -> list.fold(accumulated, 0, fn(acc, v) { acc * 10 + v })
    _ -> {
      let next = current / 8
      let remainder = current - next * 8
      octalize(next, [remainder, ..accumulated])
    }
  }
}

fn replace_digits(
  current: Int,
  digits: List(Int),
  to_replace: Int,
  by: Int,
) -> Int {
  case current / 10 {
    0 -> {
      let last_digit = case current {
        v if v == to_replace -> by
        v -> v
      }
      list.fold([last_digit, ..digits], 0, fn(acc, v) { acc * 10 + v })
    }
    next -> {
      let digit = case current - next * 10 {
        v if v == to_replace -> by
        v -> v
      }
      replace_digits(next, [digit, ..digits], to_replace, by)
    }
  }
}

fn calc_output(result: set.Set(Int)) -> Int {
  use acc, v <- set.fold(result, 0)
  acc + v
}

pub fn day5_part2(input: String) -> Int {
  parse_operations(string.trim(input), [])
  |> result.map(get_reachable_numbers_with_limit)
  |> result.map(calc_output)
  |> result.unwrap(0)
}

fn get_reachable_numbers_with_limit(
  operations: List(Operation),
) -> set.Set(Int) {
  let results = set.new() |> set.insert(0)
  apply_operations_and_keep_result_with_limit(0, operations, results, -1)
}

fn apply_operations_and_keep_result_with_limit(
  current: Int,
  operations: List(Operation),
  results: set.Set(Int),
  max: Int,
) -> set.Set(Int) {
  case max {
    0 -> results
    _ -> {
      use results, op <- list.fold(operations, results)
      let res = apply_operation(current, op)

      use <- bool.guard(set.contains(results, res), results)
      use <- stop_at_more_than_4_digits(res, results)

      let results = results |> set.insert(res)
      apply_operations_and_keep_result_with_limit(
        res,
        operations,
        results,
        max - 1,
      )
    }
  }
}

fn stop_at_more_than_4_digits(value: Int, if_nok: a, if_ok: fn() -> a) -> a {
  case count_digits(value, 0) {
    v if v > 4 -> if_nok
    _ -> if_ok()
  }
}

fn count_digits(value: Int, digits_count: Int) {
  case value {
    v if v < 10 -> digits_count + 1
    v -> count_digits(v / 10, digits_count + 1)
  }
}
