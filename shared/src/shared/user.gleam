import gleam/dynamic/decode
import gleam/json

pub type User {
  User(id: Int, name: String, email: String)
}

pub fn to_json(user: User) -> json.Json {
  let User(id: id, name: name, email: email) = user

  json.object([
    #("id", json.int(id)),
    #("name", json.string(name)),
    #("email", json.string(email)),
  ])
}

pub fn json_decoder() -> decode.Decoder(User) {
  use id <- decode.field("id", decode.int)
  use name <- decode.field("name", decode.string)
  use email <- decode.field("email", decode.string)

  decode.success(User(id: id, name: name, email: email))
}

pub fn row_decoder() -> decode.Decoder(User) {
  use id <- decode.field(0, decode.int)
  use name <- decode.field(1, decode.string)
  use email <- decode.field(2, decode.string)

  decode.success(User(id: id, name: name, email: email))
}
