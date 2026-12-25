**FREE
Ctl-Opt Main(SPROCTESTG) option(*nodebugio:*srcstmt);

Dcl-Proc SPROCTESTG;
  Dcl-Pi *N;
    pname varchar(30);
    out_message varchar(50) ;
  End-Pi;

  out_message = 'Hello ' + pname + ' Good Morning';
  *inlr = *on ;
  return ;

End-Proc;
