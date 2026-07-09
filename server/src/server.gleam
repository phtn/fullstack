import gleam/io
import gleam/string
import sqlight
import sql/sql

pub fn main() {
  io.println("SERVER")

  use conn <- sqlight.with_connection("fullstack.sqlite3")

  sql.seed()

  sql.list_users(conn)
  |> string.inspect
  |> io.println
}
