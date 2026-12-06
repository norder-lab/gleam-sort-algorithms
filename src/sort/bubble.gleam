pub fn sorted(data: List(Int)) -> List(Int) {
  case sort_pass(data, []) {
    [a, ..b] -> [a, ..sorted(b)]
    [] -> []
  }
}

fn sort_pass(data: List(Int), acc: List(Int)) -> List(Int) {
  case data {
    [a, b, ..c] if a >= b -> sort_pass([b, ..c], [a, ..acc])
    [a, b, ..c] -> sort_pass([a, ..c], [b, ..acc])
    [last] -> [last, ..acc]
    [] -> acc
  }
}
