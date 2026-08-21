/* Adapted from Day5_proc_sql/D5.sas — PROC SQL SELECT with a SAS function
   (PROPCASE) applied to a column, a WHERE/ORDER BY, and a CREATE TABLE ... AS
   SELECT, both against pg1.storm_final / pg1.class_birthdate (private course
   libnames). Substitution: neither libname is reachable outside the author's
   course DBMS, so we build small mock datasets with the season/name/startdate/
   maxwindmph and name/age/height columns the queries read. Query logic is
   unmodified. */

data storm_final;
	length name $20;
	input season name $ startdate date9. maxwindmph;
	format startdate date9.;
	datalines;
2001 katrina 23AUG2005 175
2005 mitch 22OCT1998 180
2010 haiyan 03NOV2013 195
2012 irma 30AUG2017 185
2015 dorian 24AUG2019 185
2018 maria 16SEP2017 175
1999 mangkhut 07SEP2018 165
2020 goni 26OCT2020 195
;
run;

data class_birthdate;
	length name $12 age height 8;
	input name $ age height;
	datalines;
Alice 13 62
Bob 12 58
Carla 13 64
Derek 14 66
Ellie 13 60
Frank 11 55
Grace 15 68
Henry 16 70
;
run;

/*  reading and filtering data with SQL */
title1 "international storms since 2000";
title2 "category 5 (wind>156)";
proc sql;
* you can use sas funcations directly on columns in proc sql;
select season, propcase(name) as name, startdate format=mmddyy10.,
	maxwindmph
	from storm_final
	where maxwindmph>156 and season>2000
	order by maxwindmph desc, name;
quit;

/*  creating and deleting tables in SQL */
proc sql;
create table work.myclass as
	select name, age, height
	from class_birthdate
	where age>14
	order by height desc;
quit;

proc sql;
	drop table work.myclass;
quit;
