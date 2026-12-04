import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/set
import gleam/string

// Find the minimal number of instructions to give the printer
// From an input like o??v???y
// We have 'o' at position 1 and unknowns so on = 1 + res * n
// We have 'v' at position 4 and unknowns so vn = 4 + res * n
// We have 'y' at position 8 and unknowns so yn = 8 + res * n
// We have to find res so that oa != vb != yc
// res <= len of barcode
// res >= nb of known letters
pub fn day4_part1(input: String) {
  let barcodes =
    input
    |> string.split("\n")
    |> list.map(string.trim)
    |> list.filter(fn(s) { !string.is_empty(s) })

  use acc, barcode <- list.try_fold(barcodes, 0)

  barcode
  |> parse_barcode()
  |> find_smallest_instruction_len()
  |> result.map(fn(len) { acc + len })
}

type BarcodeData {
  BarcodeData(letters: List(String), letters_in_barcode: Int, barcode_len: Int)
}

fn parse_barcode(barcode: String) -> BarcodeData {
  let letters =
    barcode
    |> string.to_graphemes()

  let letters_in_barcode =
    letters
    |> list.fold(set.new(), set.insert)
    |> set.filter(fn(l) { l != "?" })
    |> set.size()
  let barcode_len = barcode |> string.length()

  BarcodeData(letters, letters_in_barcode, barcode_len)
}

fn find_smallest_instruction_len(data: BarcodeData) -> Result(Int, Nil) {
  case data.letters_in_barcode {
    0 -> Ok(1)
    _ -> loop_find_smallest_instruction_len(data, data.letters_in_barcode)
  }
}

fn loop_find_smallest_instruction_len(
  data: BarcodeData,
  len: Int,
) -> Result(Int, Nil) {
  case len {
    l if l == data.barcode_len -> Ok(len)
    _ ->
      case try_instruction_of_len(data.letters, len) {
        Ok(Nil) -> Ok(len)
        Error(Nil) -> loop_find_smallest_instruction_len(data, len + 1)
      }
  }
}

fn try_instruction_of_len(letters: List(String), len: Int) {
  case letters {
    [] -> Ok(Nil)
    ["?", ..rest] -> try_instruction_of_len(rest, len)
    [l, ..rest] ->
      case try_letter_every_n(letters, len, l) {
        Error(Nil) -> Error(Nil)
        Ok(Nil) -> try_instruction_of_len(rest, len)
      }
  }
}

fn try_letter_every_n(
  letters: List(String),
  step: Int,
  letter: String,
) -> Result(Nil, Nil) {
  let letter_at_offset = letters |> list.drop(step)

  case letter_at_offset {
    [] -> Ok(Nil)
    ["?", ..] -> try_letter_every_n(letter_at_offset, step, letter)
    [l, ..] if l == letter -> try_letter_every_n(letter_at_offset, step, letter)
    _ -> Error(Nil)
  }
}

pub fn day4_part2(input: String) {
  let barcode =
    input
    |> string.split("\n")
    |> list.map(string.trim)
    |> list.filter(fn(s) { !string.is_empty(s) })
    |> string.join("")

  barcode
  |> parse_barcode()
  |> find_smallest_instruction_len()
}
