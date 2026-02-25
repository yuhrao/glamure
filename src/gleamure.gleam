import argv
import envoy
import gleam/io
import gleam/result

pub fn format_env_pair(env_name: String, env_value: String) -> String {
  env_name <> "=" <> env_value
}

pub fn get_env(env_name: String) -> Nil {
  let value = envoy.get(env_name) |> result.unwrap("")
  io.println(format_env_pair(env_name, value))
}

pub fn main() -> Nil {
  case argv.load().arguments {
    ["get", name] -> get_env(name)
    _ -> io.println("Usage: vars get <name>")
  }
}
