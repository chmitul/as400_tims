        //
        /if defined(TIMSCPYBK)
        /eof
        /endif
        /define TIMSCPYBK

        //define constants
        dcl-c SUCCESS 1;
        dcl-c FAIL 0 ;
        dcl-c ERROR -1 ;
        dcl-c ACTIVE 'A';
        dcl-c INACTIVE 'I' ;

        dcl-ds teacherds qualified template ;
          dsid int(10) ;
          dstname varchar(30);
          dstmobnbr zoned(10:0) ;
          dstemladd varchar(30);
          dstcity varchar(30) ;
          dststatus char(1) ;
        end-ds ;

        dcl-ds studentds qualified template ;
          dssid int(10) ;
          dssname varchar(30) ;
          dssfatnam varchar(30) ;
          dssage packed(2:0) ;
          dssstatus char(1) ;
        end-ds ;

        dcl-ds attendds qualified template ;
          dsasmid int(10) ;
          dsaadate date ;
          dsastatus char(1) ;
        end-ds;

        // Operations related to Teacher.
        //***************************************

        dcl-pr getTeacher extproc('GETTEACHER');
          P_id int(10) const;
          p_teacherds likeds(teacherds) ;
          rt_message varchar(50) ;
        end-pr;

        dcl-pr updateTeacher extproc('UPDATETEACHER');
          p_id int(10) const ;
          p_teacherds likeds(teacherds) ;
          rt_updflag ind ;
          rt_message varchar(50) ;
        end-pr;

        dcl-pr deleteTeacher extproc('DELTEACHER') ;
          p_id int(10) const;
          rt_delflag ind ;
          rt_message varchar(50) ;
        end-pr ;

        dcl-pr addTeacher extproc('ADDTEACHER') ;
          p_teacherds likeds(teacherds) ;
          p_addflag ind ;
          rt_message varchar(50) ;
        end-pr ;

        // CRUD Operations related to Student
        //***************************************

        dcl-pr getStudent extproc('GETSTUDENT');
          P_id int(10) const;
          p_studentds likeds(studentds) const;
          rt_message varchar(50) ;
        end-pr;

        dcl-pr updateStudent extproc('UPDSTUDENT');
          p_id int(10) ;
          p_studentds likeds(studentds) ;
          rt_updflag ind ;
          rt_message varchar(50) ;
        end-pr;

        dcl-pr deleteStudent extproc('DELSTUDENT') ;
          p_id int(10) ;
          rt_delflag ind ;
          rt_message varchar(50) ;
        end-pr ;

        dcl-pr addStudent extproc('ADDSTUDENT') ;
          p_studentds likeds(studentds) ;
          p_addflag ind ;
          rt_message varchar(50) ;
        end-pr ;

        //CRU operations for student attendence.
        //attendence can either be added/updated/read but not deleted

        dcl-pr getattendence extproc('GETATTEND');
          P_id int(10) const;
          P_attendds likeds(attendds) ;
          rt_message varchar(50) ;
        end-pr;

        dcl-pr updateAttendence extproc('UPDATTEND');
          p_id int(10) const;
          p_attendds likeds(attendds) ;
          rt_updflag ind ;
          rt_message varchar(50) ;
        end-pr;

        dcl-pr addAttendence extproc('ADDATTEND') ;
          P_attendds likeds(attendds) ;
          p_addflag ind ;
          rt_message varchar(50) ;
        end-pr ;

        // Log error details
        dcl-pr logError extproc('LOGERROR') ;
          p_errpgm varchar(10) const;
          p_errmsg varchar(50) const;
          p_errinfo varchar(100) const ;
        end-pr ;
