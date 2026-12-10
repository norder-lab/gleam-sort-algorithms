import gleam/time/duration
import gleam/time/timestamp

import gleam/int

import sort/bubble
import sort/selection

// # sort menu
//
// 1. bubble
// 2. selection
// 3. comming soon
//
// # call
//
// sort(data list, sort function)

pub fn main() {
  let data: List(Int) = gen_random_data(20)
  sort(data, selection.sorted)
}

fn sort(data: List(Int), sorted) {
  let start = timestamp.system_time()
  let sorted_data: List(Int) = sorted(data)
  let elapsed = timestamp.difference(start, timestamp.system_time())

  echo data
  echo sorted_data
  echo duration.to_seconds(elapsed)
  // sec
}

fn gen_random_data(len: Int) -> List(Int) {
  use acc, _ <- int.range(0, len, [])
  [int.random(100), ..acc]
}
