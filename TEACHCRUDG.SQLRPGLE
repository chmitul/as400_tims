**FREE
Ctl-Opt Main(TEACHCRUDG) option(*NODEBUGIO:*SRCSTMT);

dcl-f teacherd workstn sfile(TSFILE:wrrn) ;
dcl-s wrrn packed(4:0);
dcl-s wname varchar(30) ;
dcl-s wmobnbr packed(10:0) ;
dcl-s wemail varchar(30) ;
dcl-s wcity varchar(30) ;
dcl-s wstatus char(1) ;
dcl-s weofreached ind inz(*off) ;
dcl-s WOPTION char(1) ;
dcl-s wsearch varchar(15) ;

  exec sql
    declare tdata cursor for
    select tmname,tmmobnbr,tmemladd,tmcity,tmstatus
    from timslib/teamsttm where tmname like :wsearch
    order by TMID asc;

Dcl-Proc TEACHCRUDG;
  Dcl-Pi *N;
  End-Pi;

  clearsfl() ;
  loadsfl() ;
  displaysfl() ;
  exit() ;

End-Proc;

dcl-proc clearsfl;

  *in32 = *on ;
  wrrn = 0 ;
  write tsctl ;
  *in32 = *off ;

end-proc;

dcl-proc loadsfl ;

  if tvsrch = ' ' ;
    wsearch = '%' ;
  else ;
    wsearch = '%' + %trim(tvsrch) + '%' ;
  endif ;

  exec sql
    open tdata ;

  if sqlcode <> 0 ;
    dsply 'Error in opening cursor' ;
  endif ;

  exec sql
    fetch next from tdata into :wname, :wmobnbr, :wemail, :wcity, :wstatus ;

  dow sqlcode = 0 ;
    tvname = wname ;
    tvmobnbr = wmobnbr ;
    tvemail = wemail ;
    tvcity  = wcity ;
    tvsts = wstatus ;
    wrrn += 1 ;
    write tsfile ;

    if wrrn >= 1000 ;
      dsply 'Cannot load more than 1000 records' ;
      leave ;
    endif ;

    exec sql
      fetch next from tdata into :wname, :wmobnbr, :wemail, :wcity, :wstatus ;

    if sqlcode = 100 ;
      weofreached = *on ;
    endif ;

    if weofreached = *on ;
      *IN33 = *on ;
    endif ;

   enddo ;

  exec sql
    close tdata ;

end-proc;

//**************** Display sub file.
dcl-proc displaysfl;

  *in30 = *on ;
  *in31 = *on ;
  *in40 = *off ;

  if wrrn = 0 ;
    *in30 = *off ;
  endif ;

  dou *in03 = *on ;
    write tvfootr ;
    exfmt tsctl ;
    select ;
    when *in05 = *on ;
      reloadsfl() ;
    when *in06 = *on ;
      addrecord() ;
      reloadsfl() ;
    when *in07 = *on ;
      processSelection() ;
      reloadsfl() ;
    other ;
      reloadsfl() ;
    endsl ;

  enddo ;

end-proc;

//*************** End of program - EXIT.
dcl-proc exit;
  close teacherd ;
  *inlr = *on ;
  return ;

end-proc;

//*************** Add new record.
dcl-proc addrecord;
  dou *in12 = *on ;
    refreshadd() ;
    exfmt taddr ;
    Select ;
    when *in06 =  *on ;
      if validateadd() ;
        addtodb() ;
      endif ;
    when *in05 = *on ;
      refreshadd() ;
    other ;
    endsl ;
  enddo ;

end-proc;

//*************** Perform validation on the add fields
dcl-proc validateadd;
  dcl-pi *n ind ;
  end-pi;

  select ;
    when taname = *blanks ;
      dsply 'Name cannot be blank' ;
      return *off ;
    when tamobnbr = 0 ;
      dsply 'Mobile number cannot be zero' ;
      return *off ;
    when taemail = *blanks ;
      dsply 'Email id cannot be blank' ;
      return *off ;
    when tacity = *blanks ;
      dsply 'City cannot be blank' ;
      return *off ;
    other ;
      return *on ;
  endsl ;

end-proc;

//***************************Add the record details to Database.
dcl-proc addtodb;
  exec sql
    insert into timslib/teamsttm (tmname,tmmobnbr,tmemladd,tmcity,tmstatus)
    values(:taname,:tamobnbr, :taemail,:tacity,'A' ) ;

  if sqlcode = 0 ;
    dsply 'Record was added successfully' ;
  elseif sqlcode <> 0 ;
    dsply 'Record was not added into DB' ;
  endif ;

end-proc;

//***************Refresh the add screen fields.
dcl-proc refreshadd;

  tvopt = *blanks ;
  taname = *blanks ;
  tamobnbr = 0 ;
  taemail = *blanks ;
  tacity = *blanks ;
  tasts = *blanks;

end-proc;

//************************* Reload the Detail subfile.
dcl-proc reloadsfl;

  clearsfl() ;
  loadsfl() ;

end-proc;

//************ Process if any selection is made.
dcl-proc processSelection;

  readc tsfile ;

  dow not %eof(teacherd) ;
    woption = tvopt ;

    select ;
      when tvopt = '2'  ;
        updateRecord() ;
      when tvopt = '5' ;
        displayrecord() ;
      when tvopt = '4' ;
        deleteRecord() ;
      other ;
       tvmsg = 'Invalid option, select valid option.' ;
    endsl ;

  readc tsfile ;
  enddo ;
end-proc;

//show screen to update record.

dcl-proc updateRecord;
  dou *in12 = *on ;
    getDetailsToUPdate() ;
    exfmt tupdr ;
    select ;
      when *in08 = *on ;
        updateToDB() ;
      when *in05 = *on ;
        getDetailsToUpdate() ;
      endsl ;

  enddo ;
end-proc;

//Get the record details to be updated.
dcl-proc getDetailsToUpdate;

  exec sql
    select tmname,tmmobnbr,tmemladd,tmcity,tmstatus
    into :wname,:wmobnbr,:wemail,:wcity,:wstatus
    from timslib/teamsttm
    where tmemladd = :tvemail ;

  if sqlcode = 0 ;
    tuname = wname ;
    tumobnbr = wmobnbr ;
    TUEML = wemail ;
    tucity  = wcity ;
    tusts = wstatus ;
  endif ;

end-proc;

dcl-proc deleteRecord;

  exec sql
  Delete from timslib/teamsttm where tmemladd = :tvemail ;

end-proc;

dcl-proc updateToDB;

  exec sql
  update timslib/teamsttm set
  tmname = :tuname,
  tmmobnbr = :tumobnbr,
  tmemladd = :tueml,
  tmcity = :tucity,
  tmstatus = :tusts
  where tmemladd = :tueml ;

end-proc;

dcl-proc displayRecord;

  exec sql
    select tmname,tmmobnbr,tmemladd,tmcity,tmstatus
    into :wname,:wmobnbr,:wemail,:wcity,:wstatus
    from timslib/teamsttm
    where tmemladd = :tvemail ;

    if sqlcode = 0 ;
    tuname = wname ;
    tumobnbr = wmobnbr ;
    TUEML = wemail ;
    tucity  = wcity ;
    tusts = wstatus ;
  endif ;

end-proc;

