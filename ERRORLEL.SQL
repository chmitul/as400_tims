set schema timslib ;

create or replace table errorlel (
elerrid integer not null
generated always as identity
(start with 1 increment by 1),
elerrpgm varchar(10),
elerrmsg varchar(50),
eladdinf varchar(100),
elinsts timestamp not null default current_timestamp,
elinsby varchar(18) not null default user
)
rcdfmt elrec ;

-------------------------
label on table errorlel
is 'Error log table' ;
