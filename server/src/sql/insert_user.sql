create table if not exists users (
  id integer primary key autoincrement,
  name text not null,
  email text not null unique
);

insert or ignore into users (name, email)
values ('mgr', 'one.48th@whitehouse.gov');
