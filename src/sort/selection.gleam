import gleam/int
import gleam/list

pub fn sorted(data: List(Int)) -> List(Int) {
  sort_pass(data, [])
}

fn del_value(data: List(Int), value) {
  case data {
    [first, ..rest] if first == value -> rest
    [first, ..rest] -> [first, ..del_value(rest, value)]
    [] -> []
  }
}

fn sort_pass(data: List(Int), acc: List(Int)) {
  case data {
    [first, ..rest] -> {
      let max =  list.fold(rest, first, int.max)
      sort_pass(del_value(data, max), [max, ..acc])
    }
    [] -> acc
  }
}
