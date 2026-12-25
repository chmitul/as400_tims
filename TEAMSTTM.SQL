set schema timslib ;

create or replace table teamsttm (
TMID      integer not null
          generated always as identity
          (start with 1000 increment by 1),
TMNAME    varchar(30) not null,
TMEXPYYY  numeric(2,0) ,
TMMOBNBR  numeric(10,0) not null,
TMEMLADD  varchar(30) ,
TMCITY    varchar(30) ,
TMJOINDT  date ,
TMSTATUS  char(1) not null,
TMINSTS   timestamp not null default current_timestamp,
TMINSBY   varchar(18) default user,
TMUPDTS   timestamp,
TMUPDBY   varchar(18),
constraint teacher_pk primary key (tmid),
constraint mob_chk check(tmmobnbr > 0)
) rcdfmt tmrec;

---------------------------------------------
label on table teamsttm
is 'Teacher master table.' ;

