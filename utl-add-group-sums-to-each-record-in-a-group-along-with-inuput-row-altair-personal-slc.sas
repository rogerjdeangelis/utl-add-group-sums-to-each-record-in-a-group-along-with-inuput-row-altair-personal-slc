%let pgm=utl-add-group-sums-to-each-record-in-a-group-along-with-inuput-row-altair-personal-slc;

Astop-submission;

add group sums to each record in a group along with inuput row altair personal slc

Too long to post here, see github

github
https://github.com/rogerjdeangelis/utl-add-group-sums-to-each-record-in-a-group-along-with-inuput-row-altair-personal-slc

https://community.altair.com/discussion/63875
https://community.altair.com/discussion/63875/altair-monarch-summary-respecting-line-position-of-original-database?tab=all#latest

/*               _     _
 _ __  _ __ ___ | |__ | | ___ _ __ ___
| `_ \| `__/ _ \| `_ \| |/ _ \ `_ ` _ \
| |_) | | | (_) | |_) | |  __/ | | | | |
| .__/|_|  \___/|_.__/|_|\___|_| |_| |_|
|_|
*/

/*********************************************************************************/
/*     INPUT           |         OUTPUT (ade sheet want                          */
/*     =====           |         =====================                           */
/* d:/xls/rand.xlsx    |         d:/xls/rand.xlsx                                */
/*                     |                                                         */
/* ---------------+    |     -----------------------+                            */
/* | A1| fx| NAME |    |     | A1| fx    |DAYNUM    |                            */
/* ----------------    |     ------------------------------------                */
/* [_] |    A     |    |     [_] |    A     |    B    |    C    |                */
/* ----------------    |     ------------------------------------                */
/*  1  |   X      |    |      1  | ROWID    |  X      | SX      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/*  2  |  15      |    |      2  |  15      | 11      | 11      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/*  3  |  19      |    |      3  |  6       | 12      | 24      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/*  4  |  15      |    |      4  |  13      | 12      | 24      |  12+12         */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/*  5  |  18      |    |      5  |  8       | 13      | 13      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/*  6  |  18      |    |      6  |  9       | 14      | 14      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/*  7  |  12      |    |      7  |  1       | 15      | 45      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/*  8  |  16      |    |      8  |  3       | 15      | 45      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/*  9  |  13      |    |      9  |  11      | 15      | 45      |  15+15+15      */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/* 10  |  14      |    |     10  |  7       | 16      | 16      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/* 11  |  18      |    |     11  |  4       | 18      | 72      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/* 12  |  15      |    |     12  |  5       | 18      | 72      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/* 13  |  18      |    |     13  |  10      | 18      | 72      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/* 14  |  12      |    |     14  |  12      | 18      | 72      |  18+18+18+18   */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/* 15  |  19      |    |     15  |  2       | 19      | 38      |                */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/* 16  |  11      |    |     16  |  14      | 19      | 38      |  19+19         */
/*  -- |----------+    |      -- |----------+---------+---------+                */
/* [RAND]              |     [WANT]                                              */
/*********************************************************************************/


https://community.altair.com/discussion/63875
https://community.altair.com/discussion/63875/altair-monarch-summary-respecting-line-position-of-original-database?tab=all#latest

/*                   _
(_)_ __  _ __  _   _| |_
| | `_ \| `_ \| | | | __|
| | | | | |_) | |_| | |_
|_|_| |_| .__/ \__,_|\__|
        |_|
*/

     INPUT
     =====
 d:/xls/rand.xlsx

 ---------------+
 | A1| fx| NAME |
 ----------------
 [_] |    A     |
 ----------------
  1  |   X      |
  -- |----------+
  2  |  15      |
  -- |----------+
  3  |  19      |
  -- |----------+
  4  |  15      |
  -- |----------+
  5  |  18      |
  -- |----------+
  6  |  18      |
  -- |----------+
  7  |  12      |
  -- |----------+
  8  |  16      |
  -- |----------+
  9  |  13      |
  -- |----------+
 10  |  14      |
  -- |----------+
 11  |  18      |
  -- |----------+
 12  |  15      |
  -- |----------+
 13  |  18      |
  -- |----------+
 14  |  12      |
  -- |----------+
 15  |  19      |
  -- |----------+
 16  |  11      |
  -- |----------+
 [RAND]


libname xls excel "d:/xls/rand.xls";

proc sql;
  drop table xls.rand
;quit;

data xls.rand;
  call streaminit(12345);
  do _n_=1 to 15;
    x = int(10*rand("uniform") + 10);
    output;
  end;
run;quit;

/*
 _ __  _ __ ___   ___ ___  ___ ___
| `_ \| `__/ _ \ / __/ _ \/ __/ __|
| |_) | | | (_) | (_|  __/\__ \__ \
| .__/|_|  \___/ \___\___||___/___/
|_|
*/

proc sql;
  create
    table temp as
  select
    monotonic() +1 as rowid
   ,*
  from
    xls.rand
;
drop
   table xls.want;
create
  table xls.want as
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

libname xls clear;


     d:/xls/rand.xlsx

 ----------------
 | A1| fx|rowid |
 ------------------------------------
 [_] |    A     |    B    |    C    |
 ------------------------------------
  1  | rowid    |  X      | SX      |
  -- |----------+---------+---------+
  2  |  16      | 11      | 11      |
  -- |----------+---------+---------+
  3  |  7       | 12      | 24      |
  -- |----------+---------+---------+
  4  |  14      | 12      | 24      |  12+12
  -- |----------+---------+---------+
  5  |  9       | 13      | 13      |
  -- |----------+---------+---------+
  6  |  10      | 14      | 14      |
  -- |----------+---------+---------+
  7  |  2       | 15      | 45      |
  -- |----------+---------+---------+
  8  |  4       | 15      | 45      |
  -- |----------+---------+---------+
  9  |  12      | 15      | 45      |  15+15+15
  -- |----------+---------+---------+
 10  |  8       | 16      | 16      |
  -- |----------+---------+---------+
 11  |  5       | 18      | 72      |
  -- |----------+---------+---------+
 12  |  6       | 18      | 72      |
  -- |----------+---------+---------+
 13  |  11      | 18      | 72      |
  -- |----------+---------+---------+
 14  |  13      | 18      | 72      |  18+18+18+18
  -- |----------+---------+---------+
 15  |  3       | 19      | 38      |
  -- |----------+---------+---------+
 16  |  15      | 19      | 38      |  19+19
  -- |----------+---------+---------+
 [WANT]


libname xls "d:/xls/rand.xls";

data rand;
  call streaminit(12345);
  do _n_=1 to 15;
    x = 10*rand("uniform") + 10;
    output;
  end;
run;quit;

/*
 _ __  _ __ ___   ___ ___  ___ ___
| `_ \| `__/ _ \ / __/ _ \/ __/ __|
| |_) | | | (_) | (_|  __/\__ \__ \
| .__/|_|  \___/ \___\___||___/___/
|_|
*/

proc sql;
  create
    table temp as
  select
    monotonic() as rowid
   ,*
  from
    xls.rand
;
drop
   table xls.want;
create
  table xls.want as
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

libname xls clear;

/*
| | ___   __ _
| |/ _ \ / _` |
| | (_) | (_| |
|_|\___/ \__, |
         |___/
*/

815
816       libname xls excel "d:/xls/rand.xls";
NOTE: Library xls assigned as follows:
      Engine:        OLEDB
      Physical Name: d:/xls/rand.xls

817
818       proc sql;
819         drop table xls.rand
820       ;quit;
NOTE: Table XLS.rand has been dropped.
NOTE: Procedure sql step took :
      real time : 0.186
      cpu time  : 0.046


821
822       data xls.rand;
823         call streaminit(12345);
824         do _n_=1 to 15;
825           x = int(10*rand("uniform") + 10);
826           output;
827         end;
828       run;

NOTE: Data set "XLS.rand" has an unknown number of observation(s) and 1 variable(s)
NOTE: The data step took :
      real time : 0.311
      cpu time  : 0.109


828     !     quit;
829
830       /*
831        _ __  _ __ ___   ___ ___  ___ ___
832       | `_ \| `__/ _ \ / __/ _ \/ __/ __|
833       | |_) | | | (_) | (_|  __/\__ \__ \
834       | .__/|_|  \___/ \___\___||___/___/
835       |_|
836       */
837
838       proc sql;
839         create
840           table temp as
841         select
842           monotonic() as rowid
843          ,*
844         from
845           xls.rand
846       ;
NOTE: Data set "WORK.temp" has 15 observation(s) and 2 variable(s)
847       drop
848          table xls.want;
NOTE: Table XLS.want has been dropped.
849       create
850         table xls.want as
851       select
852         l.rowid
853         ,l.x
854         ,r.sx
855       from
856         temp as l left join  (
857           select
858              x
859             ,sum(x) as sx
860          from
861             temp
862          group by x ) as r
863       on
864          l.x = r.x
865       order
866          by r.x
867
868       ;quit;
NOTE: View opening spill file for output observations.
NOTE: Data set "XLS.want" has an unknown number of observation(s) and 3 variable(s)
NOTE: Procedure sql step took :
      real time : 0.838
      cpu time  : 0.312


NOTE: Libref XLS has been deassigned.
869
870       libname xls clear;
871
872

/*              _
  ___ _ __   __| |
 / _ \ `_ \ / _` |
|  __/ | | | (_| |
 \___|_| |_|\__,_|

*/






















































































815
816       libname xls excel "d:/xls/rand.xls";
NOTE: Library xls assigned as follows:
      Engine:        OLEDB
      Physical Name: d:/xls/rand.xls

817
818       proc sql;
819         drop table xls.rand
820       ;quit;
NOTE: Table XLS.rand has been dropped.
NOTE: Procedure sql step took :
      real time : 0.186
      cpu time  : 0.046


821
822       data xls.rand;
823         call streaminit(12345);
824         do _n_=1 to 15;
825           x = int(10*rand("uniform") + 10);
826           output;
827         end;
828       run;

NOTE: Data set "XLS.rand" has an unknown number of observation(s) and 1 variable(s)
NOTE: The data step took :
      real time : 0.311
      cpu time  : 0.109


828     !     quit;
829
830       /*
831        _ __  _ __ ___   ___ ___  ___ ___
832       | `_ \| `__/ _ \ / __/ _ \/ __/ __|
833       | |_) | | | (_) | (_|  __/\__ \__ \
834       | .__/|_|  \___/ \___\___||___/___/
835       |_|
836       */
837
838       proc sql;
839         create
840           table temp as
841         select
842           monotonic() as rowid
843          ,*
844         from
845           xls.rand
846       ;
NOTE: Data set "WORK.temp" has 15 observation(s) and 2 variable(s)
847       drop
848          table xls.want;
NOTE: Table XLS.want has been dropped.
849       create
850         table xls.want as
851       select
852         l.rowid
853         ,l.x
854         ,r.sx
855       from
856         temp as l left join  (
857           select
858              x
859             ,sum(x) as sx
860          from
861             temp
862          group by x ) as r
863       on
864          l.x = r.x
865       order
866          by r.x
867
868       ;quit;
NOTE: View opening spill file for output observations.
NOTE: Data set "XLS.want" has an unknown number of observation(s) and 3 variable(s)
NOTE: Procedure sql step took :
      real time : 0.838
      cpu time  : 0.312


NOTE: Libref XLS has been deassigned.
869
870       libname xls clear;
871



















































































































26       libname xls excel "d:/xls/rand.xls";
NOTE: Library xls assigned as follows:
      Engine:        OLEDB
      Physical Name: d:/xls/rand.xls

627
628       data xls.rand;
629         call streaminit(12345);
630         do _n_=1 to 15;
631           x = 10*rand("uniform") + 10;
632           output;
633         end;
634       run;

NOTE: Data set "XLS.rand" has an unknown number of observation(s) and 1 variable(s)
NOTE: The data step took :
      real time : 0.462
      cpu time  : 0.109


634     !     quit;
NOTE: Libref XLS has been deassigned.
635
636       libname xls clear;
637
638

libname sd1 "d:/sd1";

/*                       _       _
| |_ ___ _ __ ___  _ __ | | __ _| |_ ___
| __/ _ \ `_ ` _ \| `_ \| |/ _` | __/ _ \
| ||  __/ | | | | | |_) | | (_| | ||  __/
 \__\___|_| |_| |_| .__/|_|\__,_|\__\___|
                  |_|
*/
filename tmp temp;
data _null_;
 file tmp;
 do lyn=2 to 20;
  put @2 '-- |----------+---------+---------+---------+---------+---------+---------+---------+---------+---------|';
  row=put(lyn, 2. -r);
  put @1 row $2.
   @5 '|          |         |         |         |         |         |         |         |         |         |';
 end;
  put @2 '-- |----------+---------+---------+---------+---------+---------+---------+---------+---------+---------|';
 stop;
run;quit;

/*__ _ _ _            _ _
 / _(_) | |   ___ ___| | |___
| |_| | | |  / __/ _ \ | / __|
|  _| | | | | (_|  __/ | \__ \
|_| |_|_|_|  \___\___|_|_|___/

*/
data _null_;
  infile tmp sharebuffers;
  file tmp;
  input;
  put _infile_;
  input;
  set sd1.want  point=_n_ nobs=numobs;
  put @8 rowid @18 x @28 sx;
  call symput('lines',2*_n_+1);
  if _n_=numobs then stop;
run;quit;
/*         _     _   _                    _
  __ _  __| | __| | | |__   ___  __ _  __| | ___ _ __
 / _` |/ _` |/ _` | | `_ \ / _ \/ _` |/ _` |/ _ \ `__|
| (_| | (_| | (_| | | | | |  __/ (_| | (_| |  __/ |
 \__,_|\__,_|\__,_| |_| |_|\___|\__,_|\__,_|\___|_|

*/
data _null_;
  infile tmp;
  input;
  if _n_=1 then do;
     put "-----------------------+";
     put "| A1| fx    |DAYNUM    |";
     put "---------------------------------------------------------------------------------------------------------+";
     put "[_] |    A     |    B    |    C    |   DE    |    E    |    F    |    G    |    H    |    I    |    K    |";
     put "---------------------------------------------------------------------------------------------------------|";
     PUT " 1  | NAME     |   SEX   |   AGE   | HEIGHT  | WEIGHT  |         |         |         |         |         |";
  end;
  putlog _infile_;
  if _n_=&lines then do;
     putlog '[CLASS}';
     stop;
  end;
run;quit;
