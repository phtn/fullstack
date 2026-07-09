import gleam/io
import gleam/string
import sql/sql

pub fn main() {
  io.println("SERVER")

  sql.seed()
  let users = sql.verify()
  io.println(string.inspect(users))
}
