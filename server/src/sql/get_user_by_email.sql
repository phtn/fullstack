select id, name, email
from users
where email = ?
limit 1;
