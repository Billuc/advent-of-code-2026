import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/result
import gleam/set
import gleam/string

type TreeGrid {
  TreeGrid(
    rows: Int,
    columns: Int,
    trees: List(Position),
    repartition: TreeRepartition,
  )
}

type Position {
  Position(row: Int, col: Int)
}

type TreeRepartition {
  TreeRepartition(
    repartition_by_row: dict.Dict(Int, set.Set(Int)),
    repartition_by_col: dict.Dict(Int, set.Set(Int)),
  )
}

pub fn day3_part1(input: String) {
  parse_map(input)
  |> result.map(count_squares)
  |> result.unwrap(0)
}

fn parse_map(input: String) -> Result(TreeGrid, Nil) {
  let lines = string.split(input, on: "\n")

  case lines {
    [] -> Error(Nil)
    [first, ..] -> {
      let columns = first |> string.length
      let rows = lines |> list.length

      use trees <- result.try(parse_lines(lines, 0, []))
      let repartitions =
        calc_repartitions(trees, TreeRepartition(dict.new(), dict.new()))

      Ok(TreeGrid(rows, columns, trees, repartitions))
    }
  }
}

fn parse_lines(
  lines: List(String),
  row: Int,
  trees: List(Position),
) -> Result(List(Position), Nil) {
  case lines {
    [] -> Ok(trees)
    [curr, ..rest] -> {
      let curr = string.trim(curr)

      case curr {
        "" -> parse_lines(rest, row, trees)
        curr -> {
          let trees = parse_line(curr, row, 0, trees)

          case trees {
            Ok(trees) -> parse_lines(rest, row + 1, trees)
            Error(_) -> Error(Nil)
          }
        }
      }
    }
  }
}

fn parse_line(
  line: String,
  row: Int,
  col: Int,
  trees: List(Position),
) -> Result(List(Position), Nil) {
  case line {
    "" -> Ok(trees)
    "#" <> rest -> parse_line(rest, row, col + 1, [Position(row, col), ..trees])
    "." <> rest -> parse_line(rest, row, col + 1, trees)
    _ -> {
      io.println(
        "Error with input at line "
        <> int.to_string(row)
        <> " and column "
        <> int.to_string(col)
        <> " : "
        <> line,
      )
      Error(Nil)
    }
  }
}

fn calc_repartitions(
  positions: List(Position),
  repartitions: TreeRepartition,
) -> TreeRepartition {
  case positions {
    [] -> repartitions
    [tree, ..rest] -> {
      let row_repartitions =
        repartitions.repartition_by_row
        |> dict.upsert(tree.row, fn(row_set) {
          row_set |> option.unwrap(set.new()) |> set.insert(tree.col)
        })
      let col_repartitions =
        repartitions.repartition_by_col
        |> dict.upsert(tree.col, fn(col_set) {
          col_set |> option.unwrap(set.new()) |> set.insert(tree.row)
        })

      calc_repartitions(
        rest,
        TreeRepartition(row_repartitions, col_repartitions),
      )
    }
  }
}

fn count_squares(grid: TreeGrid) -> Int {
  use acc, tree <- list.fold(grid.trees, 0)

  use acc, size <- int.range(
    1,
    int.min(grid.rows - tree.row, grid.columns - tree.col),
    acc,
  )

  case has_square_of_size(grid.repartition, tree, size) {
    True -> acc + 1
    False -> acc
  }
}

fn has_square_of_size(
  trees: TreeRepartition,
  first_tree: Position,
  size: Int,
) -> Bool {
  has_tree_at_pos(trees, first_tree)
  && has_tree_at_pos(trees, Position(first_tree.row + size, first_tree.col))
  && has_tree_at_pos(trees, Position(first_tree.row, first_tree.col + size))
  && has_tree_at_pos(
    trees,
    Position(first_tree.row + size, first_tree.col + size),
  )
}

fn has_tree_at_pos(trees: TreeRepartition, position: Position) -> Bool {
  case trees.repartition_by_row |> dict.get(position.row) {
    Error(_) -> False
    Ok(cols) -> cols |> set.contains(position.col)
  }
}

pub fn day3_part2(input: String) -> Int {
  parse_map(input)
  |> result.map(count_rotated_squares)
  |> result.unwrap(0)
}

fn count_rotated_squares(grid: TreeGrid) -> Int {
  use acc, tree <- list.fold(grid.trees, 0)

  use acc, dx <- int.range(1, grid.rows - tree.row, acc)
  use acc, dy <- int.range(0, grid.columns - tree.col, acc)

  case has_rotated_square_of_size(grid.repartition, tree, dx, dy) {
    True -> acc + 1
    False -> acc
  }
}

fn has_rotated_square_of_size(
  trees: TreeRepartition,
  first_tree: Position,
  dx: Int,
  dy: Int,
) -> Bool {
  has_tree_at_pos(trees, first_tree)
  && has_tree_at_pos(trees, Position(first_tree.row + dx, first_tree.col + dy))
  && has_tree_at_pos(
    trees,
    Position(first_tree.row + dx - dy, first_tree.col + dy + dx),
  )
  && has_tree_at_pos(trees, Position(first_tree.row - dy, first_tree.col + dx))
}
