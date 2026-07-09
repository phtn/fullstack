import gleam/list
import shared/user.{type User}

pub fn select_user_row(user: User) {
  user.User(id: user.id, name: user.name, email: user.email)
}

pub fn list_user_rows(users: List(User)) {
  list.map(users, with: select_user_row)
}
