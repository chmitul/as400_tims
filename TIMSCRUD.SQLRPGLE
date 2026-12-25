**FREE
ctl-opt nomain option(*NODEBUGIO:*SRCSTMT) ;

/copy TIMSLIB/TIMSRC,TIMSCPYBK

EXEC SQL
  Set Option DATFMT = *ISO,
    CLOSQLCSR = *ENDMOD,
    COMMIT = *NONE,
    timfmt = *iso,
    naming = *sys;

dcl-s wid int(10) ;
dcl-s wname varchar(30) ;
dcl-s wmobnbr zoned(10:0) ;
dcl-s wcity varchar(30) ;
dcl-s wemladd varchar(30) ;
dcl-s wstatus char(1) ;
dcl-s wfatname varchar(30) ;
dcl-s wdate date ;

dcl-proc getJobName;
  dcl-pi *n varchar(28);
  end-pi;

  dcl-s wjobname varchar(28) inz('') ;

  exec sql
    values qsys2.job_name into :wjobname ;

  if sqlcode <> 0 ;
    wjobname = 'UNKNOWN' ;
  endif ;

  return wjobname ;
end-proc;

dcl-proc getTeacher export;
  dcl-pi *n ;
    P_id int(10) const ;
    P_teacherds likeds(teacherds) ;
    rt_message varchar(50) ;
  end-pi;

  exec sql
      select tmid, tmname,tmmobnbr,tmemladd,tmcity,tmstatus
      into :wid,:wname, :wmobnbr, :wemladd,:wcity,:wstatus
      from timslib/teamsttm where tmid = :p_id
      fetch first 1 row only ;

  if sqlcode = 0 ;
    P_teacherds.dsid = wid;
    P_teacherds.dstname =  wname ;
    P_teacherds.dstmobnbr = wmobnbr ;
    P_teacherds.dstemladd = wemladd ;
    P_teacherds.dstcity = wcity ;
    P_teacherds.dststatus = wstatus ;
    rt_message = 'Teacher found'  ;
  else ;
    clear P_teacherds ;
    rt_message = 'Requested Teacher not found' ;
  endif ;

end-proc;

// Update teacher
dcl-proc UPDATETEACHER export;

  dcl-pi *n;
    p_id int(10) const;
    p_teacherds likeds(teacherds);
    rt_updflag ind;
    rt_message varchar(50);
  end-pi;

  wname   = p_teacherds.dstname;
  wmobnbr = p_teacherds.dstmobnbr;
  wemladd = p_teacherds.dstemladd;
  wcity   = p_teacherds.dstcity;
  wstatus = p_teacherds.dststatus;

  exec sql
  update timslib/teamsttm
     set tmname    = :wname,
         tmmobnbr  = :wmobnbr,
         tmemladd  = :wemladd,
         tmcity    = :wcity,
         tmstatus  = :wstatus
   where tmid = :p_id;

  if sqlcode = 0;

    if sqlerrd(3) > 0;
      rt_updflag = *on;
      rt_message = 'Update success';
    else;
      rt_updflag = *off;
      rt_message = 'Record not found to update';
    endif;

  else;

    rt_updflag = *off;
    rt_message = 'Update failed';

  endif;

end-proc;


// Add teacher
dcl-proc ADDTEACHER export;

  dcl-pi *n;
    p_teacherds likeds(teacherds);
    p_addflag ind;
    rt_message varchar(50);
  end-pi;

   // Move DS values to local variables
  wname   = p_teacherds.dstname;
  wmobnbr = p_teacherds.dstmobnbr;
  wemladd = p_teacherds.dstemladd;
  wcity   = p_teacherds.dstcity;
  wstatus = p_teacherds.dststatus;

  exec sql
    insert into timslib/teamsttm
      (tmname, tmmobnbr, tmemladd, tmcity, tmstatus)
    values
      (:wname, :wmobnbr, :wemladd, :wcity, :wstatus);

  if sqlcode = 0;
    p_addflag = *on;
    rt_message = 'Teacher added successfully';
  else;
    p_addflag = *off;
    rt_message = 'Some issue while adding';
  endif;

end-proc;

dcl-proc DELETETEACHER export;
  dcl-pi *n ;
    p_id int(10) const;
    rt_delflag ind ;
    rt_message varchar(50) ;
  end-pi;

  if p_id > 0 ;
    exec sql
      delete from timslib/teamsttm
      where tmid = :p_id ;

    if sqlcode = 0 ;
      rt_delflag = '1' ;
      rt_message = 'Record deleted successfully' ;
    else ;
      rt_delflag = '0' ;
      rt_message = 'Because of some reason, record is not deleted' ;
    endif ;
  else ;
    rt_delflag = '0' ;
    rt_message = 'Id cannot be equal or less than zero' ;
  endif ;

end-proc;



