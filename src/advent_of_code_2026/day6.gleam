import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/result
import gleam/set
import gleam/string

pub fn day6_part1(input: String) -> Int {
  input
  |> parse_input()
  |> find_center()
}

type Connections {
  Connections(reachable_from_node: dict.Dict(Int, set.Set(Int)))
}

fn parse_input(input: String) -> Connections {
  let lines =
    input
    |> string.trim()
    |> string.split("\n")
    |> list.map(string.trim)

  let connections_dict = list.fold(lines, dict.new(), parse_line)

  Connections(connections_dict)
}

fn parse_line(
  connections: dict.Dict(Int, set.Set(Int)),
  line: String,
) -> dict.Dict(Int, set.Set(Int)) {
  case string.split_once(line, "-") {
    Error(_) -> connections
    Ok(#(from, tos)) -> {
      let tos = tos |> string.split(",") |> list.try_map(int.parse)

      case int.parse(from), tos {
        Ok(from), Ok(tos) -> {
          use res, to <- list.fold(tos, connections)
          res
          |> dict.upsert(from, add_or_create_set(_, to))
          |> dict.upsert(to, add_or_create_set(_, from))
        }
        _, _ -> connections
      }
    }
  }
}

fn add_or_create_set(value: option.Option(set.Set(Int)), to_add: Int) {
  value |> option.unwrap(set.new()) |> set.insert(to_add)
}

fn find_center(connections: Connections) {
  case connections.reachable_from_node |> dict.keys() {
    [] -> -1
    [k] -> k
    _ -> remove_outer_layer(connections) |> find_center()
  }
}

fn remove_outer_layer(connections: Connections) {
  let outer_layer =
    dict.filter(connections.reachable_from_node, fn(_k, v) { set.size(v) < 4 })
    |> dict.to_list()
    |> list.map(fn(v) { v.0 })

  let new_dict =
    connections.reachable_from_node
    |> dict.drop(outer_layer)
    |> dict.map_values(fn(_, v) { v |> set.drop(outer_layer) })

  Connections(new_dict)
}

pub fn day6_part2(
  input: String,
  coords_one: #(Int, Int),
  coords_two: #(Int, Int),
  coords_three: #(Int, Int),
  objective: Int,
) -> #(Int, Int) {
  let connections = parse_input(input)

  let possible_from_one_two_three =
    find_coords_candidates_from_one_two_three(
      connections,
      objective,
      coords_one,
      coords_two,
      coords_three,
    )

  case set.to_list(possible_from_one_two_three) {
    [res] -> res
    other -> {
      echo other
      #(-1, -1)
    }
  }
}

fn find_coords_candidates_from_one_two_three(
  connections: Connections,
  objective: Int,
  coords_one: #(Int, Int),
  coords_two: #(Int, Int),
  coords_three: #(Int, Int),
) -> set.Set(#(Int, Int)) {
  let el_from_one =
    get_triangulation_element(connections, 1, objective, coords_one)
  let el_from_two =
    get_triangulation_element(connections, 2, objective, coords_two)
  let el_from_three =
    get_triangulation_element(connections, 3, objective, coords_three)

  triangulate([el_from_one, el_from_two, el_from_three])
}

fn get_triangulation_element(
  connections: Connections,
  from: Int,
  to: Int,
  coord_from: #(Int, Int),
) -> TriangulationElement {
  let distance =
    find_distance_between_points(
      connections,
      set.from_list([from]),
      set.from_list([from]),
      to,
      0,
    )

  TriangulationElement(coord_from, distance)
}

fn find_distance_between_points(
  connections: Connections,
  reached: set.Set(Int),
  from: set.Set(Int),
  to: Int,
  distance: Int,
) -> Int {
  case from |> set.is_empty() {
    True -> -1
    False -> {
      let reachables =
        from
        |> set.to_list()
        |> list.try_map(dict.get(connections.reachable_from_node, _))
        |> result.unwrap([])
        |> list.map(set.to_list)
        |> list.flatten()
        |> set.from_list()
        |> set.difference(reached)

      case reachables |> set.contains(to) {
        True -> distance + 1
        False ->
          find_distance_between_points(
            connections,
            reached |> set.union(reachables),
            reachables,
            to,
            distance + 1,
          )
      }
    }
  }
}

type TriangulationElement {
  TriangulationElement(coords: #(Int, Int), distance: Int)
}

fn triangulate(elements: List(TriangulationElement)) {
  use possible, element <- list.fold(elements, set.new())

  let possible_for_element = calc_possible_points_at_distance(element)

  case possible |> set.is_empty {
    True -> possible_for_element
    False -> possible |> set.intersection(possible_for_element)
  }
}

fn calc_possible_points_at_distance(
  element: TriangulationElement,
) -> set.Set(#(Int, Int)) {
  use acc, dx <- int.range(0, element.distance + 1, set.new())

  let dy = element.distance - dx
  acc
  |> set.insert(#(element.coords.0 + dx, element.coords.1 + dy))
  |> set.insert(#(element.coords.0 + dx, element.coords.1 - dy))
  |> set.insert(#(element.coords.0 - dx, element.coords.1 + dy))
  |> set.insert(#(element.coords.0 - dx, element.coords.1 - dy))
}
