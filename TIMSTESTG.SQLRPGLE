**FREE
Ctl-Opt Main(TIMSTESTG) option(*NODEBUGIO:*SRCSTMT);

/copy timslib/timsrc,timscpybk

Dcl-Proc TIMSTESTG;
  Dcl-Pi *N;
  End-Pi;

  dcl-ds p_teacherds likeds(teacherds) ;
  dcl-s p_addflag ind ;
  dcl-s rt_updflag ind ;
  dcl-s rt_delflag ind ;
  dcl-s rt_message varchar(50) inz('') ;

  EXEC SQL
  Set Option DATFMT = *ISO,
    CLOSQLCSR = *ENDMOD,
    COMMIT = *NONE,
    timfmt = *iso,
    naming = *sys;

  clear p_teacherds ;

  p_addflag = '0' ;
  clear rt_message ;

  p_teacherds.dstname = 'Mithul' ;
  p_teacherds.dstmobnbr = 9030000000 ;
  p_teacherds.dstemladd = 'Test@test.com' ;
  p_teacherds.dstcity = 'Hyderabad' ;
  p_teacherds.dststatus = 'A' ;

  ADDTEACHER(p_teacherds:p_addflag:rt_message) ;

  getTeacher(1000:p_teacherds:rt_message) ;

  p_teacherds.dstname = 'Mithul Chawda' ;
  p_teacherds.dstmobnbr = 9030000034 ;
  p_teacherds.dstemladd = 'Test1@test1.com' ;
  p_teacherds.dstcity = 'Ahmedabad' ;
  p_teacherds.dststatus = 'I' ;

  updateTeacher(1000:p_teacherds:rt_updflag:rt_message) ;

  deleteTeacher(1000:rt_delflag:rt_message) ;

End-Proc;
