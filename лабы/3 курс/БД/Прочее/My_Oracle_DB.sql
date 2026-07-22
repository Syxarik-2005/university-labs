alter session set "_oracle_script"=true;

create user editor identified by 1234;
grant create session to editor;
grant select, insert, update, delete on competitions to editor;

create user viewer identified by 1234;
grant create session to viewer;
grant select on competitions to viewer;
    