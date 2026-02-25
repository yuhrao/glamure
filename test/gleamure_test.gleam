import gleeunit
import vars/internal

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn format_pair_test() {
  let greeting = internal.format_env_pair("Hello", "world")
  assert greeting == "Hello=world"
}
