create user 'neha@localhost' identified by '123';
create user 'neharika@localhost' identified by '1234';

-- grant permission
grant all privileges on hr.* to 'neha@localhost';

show grants for 'neha@localhost';
grant select on hr.employees to 'neha@localhost';
grant select,delete on hr.employees to 'neha@localhost';

revoke delete on hr.employees from 'neha@localhost';

flush privileges;

