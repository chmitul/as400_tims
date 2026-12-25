set schema timslib ;

create or replace table stumstsm (
SMID      integer not null
          generated always as identity
          (start with 1 increment by 1),
SMNAME    varchar(30) not null,
SMFATNAM  varchar(30) not null,
SMAGE     numeric(2,0) not null,
SMCLASS   varchar(10) not null,
SMTMID    integer not null,
SMDOB     date not null,
SMSTUSTS  char(1) not null,
SMINSTS   timestamp not null default current_timestamp,
SMINSBY   varchar(18) default user,
SMUPDTS   timestamp,
SMUPDBY   varchar(18),
constraint student_pk primary key (smid),
constraint age_chk check(smage > 0),
constraint stu_tm_fk foreign key (smtmid)
          references teamsttm (tmid)
) rcdfmt smrec;

---------------------------------------------
label on table stumstsm
is 'Student master table.' ;
