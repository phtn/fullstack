import gleam/io
import shared/user
import sql/queries
import sqlight

const database_path = "fullstack.sqlite3"
type U = user.User

pub fn get_user(conn: sqlight.Connection, id: Int) -> List(U) {
  let assert Ok(user) =
    sqlight.query(
      queries.get_user,
      on: conn,
      with: [sqlight.int(id)],
      expecting: user.row_decoder(),
    )
  user
}

pub fn list_users(conn: sqlight.Connection) -> List(U) {
  let assert Ok(users) =
    sqlight.query(
      queries.list_users,
      on: conn,
      with: [],
      expecting: user.row_decoder(),
    )
  users
}

pub fn seed() {
  use conn <- sqlight.with_connection(database_path)

  let assert Ok(seeded) = sqlight.exec(queries.insert_user, conn)

  io.println("seed successful")
  seeded
}

pub fn verify() -> List(U) {
  use conn <- sqlight.with_connection(database_path)

  let assert Ok(row) =
    sqlight.query(
      queries.get_user_by_email,
      on: conn,
      with: [sqlight.text("one.48th@whitehouse.gov")],
      expecting: user.row_decoder(),
    )
  row
}
