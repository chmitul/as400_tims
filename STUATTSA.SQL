set schema timslib ;

create or replace table stuattsa (
SAID      integer not null
          generated always as identity
          (start with 1 increment by 1),
SASMID    integer not null,
SADATE    date not null,
SASTATUS  char(1) not null,
SAREMARK  varchar(100),
SAINSTS   timestamp not null default current_timestamp,
SAINSBY   varchar(18) default user,
SAUPDTS   timestamp,
SAUPDBY   varchar(18),
constraint attnd_pk primary key (said),
constraint attnd_stu_fk foreign key (sasmid)
          references stumstsm (smid),
constraint attnd_uq unique (sasmid, sadate),
constraint atstatus_chk check(sastatus in ('P','A'))
) rcdfmt sarec;

---------------------------------------------
label on table stuattsa
is 'Student attendance table.' ;
