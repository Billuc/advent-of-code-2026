import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/order

pub fn day1_part1(ids: List(Int)) -> Int {
  let #(a, b, c) = find_three_most_common(ids)
  a * b * c
}

pub fn day1_part2(ids: List(Int)) -> Int {
  let #(a, b, c) = find_three_least_common(ids)
  a * b * c
}

fn find_three_most_common(ids: List(Int)) -> #(Int, Int, Int) {
  let frequencies = count_most_common(ids, dict.new())
  let frequencies_list =
    dict.to_list(frequencies)
    |> list.sort(fn(a, b) {
      // We negate the order to get from most frequent to least frequent
      a.1 |> int.compare(b.1) |> order.negate()
    })

  case frequencies_list {
    [#(a, _), #(b, _), #(c, _), ..] -> #(a, b, c)
    [#(a, _), #(b, _)] -> #(a, b, 0)
    [#(a, _)] -> #(a, 0, 0)
    [] -> #(0, 0, 0)
  }
}

fn find_three_least_common(ids: List(Int)) -> #(Int, Int, Int) {
  let frequencies = count_most_common(ids, dict.new())
  let frequencies_list =
    dict.to_list(frequencies)
    |> list.sort(fn(a, b) {
      // We order from least frequent to most frequent
      a.1 |> int.compare(b.1)
    })

  case frequencies_list {
    [#(a, _), #(b, _), #(c, _), ..] -> #(a, b, c)
    [#(a, _), #(b, _)] -> #(a, b, 0)
    [#(a, _)] -> #(a, 0, 0)
    [] -> #(0, 0, 0)
  }
}

fn count_most_common(
  ids: List(Int),
  frequencies: dict.Dict(Int, Int),
) -> dict.Dict(Int, Int) {
  case ids {
    [] -> frequencies
    [el, ..rest] -> {
      let new_freqs =
        frequencies
        |> dict.upsert(el, fn(prev) {
          case prev {
            option.None -> 1
            option.Some(prev_val) -> prev_val + 1
          }
        })
      count_most_common(rest, new_freqs)
    }
  }
}
