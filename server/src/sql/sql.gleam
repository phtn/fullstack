import gleam/dynamic/decode
import gleam/io
import sql/queries
import sqlight

pub type User {
  User(id: Int, name: String, email: String)
}

const database_path = "fullstack.sqlite3"

pub fn seed() {
  use conn <- sqlight.with_connection(database_path)

  let assert Ok(seed) = sqlight.exec(queries.insert_user, conn)

  io.println("seed successful")
  seed
}

pub fn verify() {
  use conn <- sqlight.with_connection(database_path)

  let record = {
    use id <- decode.field(0, decode.int)
    use name <- decode.field(1, decode.string)
    use email <- decode.field(2, decode.string)
    decode.success(#(id, name, email))
  }

  let assert Ok(users) =
    sqlight.query(
      "select id, name, email from users where email = ?",
      on: conn,
      with: [sqlight.text("one.48th@whitehouse.gov")],
      expecting: record,
    )
  users
}
