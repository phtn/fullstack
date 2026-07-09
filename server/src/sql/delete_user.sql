delete from users
where id = ?
returning id, name, email;
