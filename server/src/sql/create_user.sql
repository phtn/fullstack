insert into users (name, email)
values (?, ?)
returning id, name, email;
