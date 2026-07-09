update users
set
  name = ?,
  email = ?
where id = ?
returning id, name, email;
