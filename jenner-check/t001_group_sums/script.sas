/* jenner-check bundle for:
   utl-add-group-sums-to-each-record-in-a-group-along-with-inuput-row-altair-personal-slc.sas

   Adapted from the repo's second worked example (the `data rand; ... libname
   xls "d:/xls/rand.xls";` variant). The technique is unchanged: attach a
   monotonic() rowid to each input record, then left join back to a
   group-by-x summary so every record carries the SUM of its own group
   (sx) alongside its own row - exactly the "group sums to each record"
   result the repo demonstrates going out to an Excel LIBNAME in the
   original. Here the LIBNAME EXCEL target is swapped for a WORK table so
   the same PROC SQL logic runs standalone. */

data rand;
  call streaminit(12345);
  do _n_=1 to 15;
    x = int(10*rand("uniform") + 10);
    output;
  end;
run;quit;

proc sql;
  create
    table temp as
  select
    monotonic() as rowid
   ,*
  from
    rand
;
create
  table want as
select
  l.rowid
  ,l.x
  ,r.sx
from
  temp as l left join  (
    select
       x
      ,sum(x) as sx
   from
      temp
   group by x ) as r
on
   l.x = r.x
order
   by r.x
;quit;

proc print data=want noobs;
  title "group sums added to each input row (rowid, x, sx)";
run;
