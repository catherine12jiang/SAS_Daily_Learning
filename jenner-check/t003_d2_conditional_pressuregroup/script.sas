/* Adapted from Day2_data_prepration/D2.sas — conditional processing with
   IF-THEN against pg1.storm_summary (a private course libname). Substitution:
   pg1.storm_summary is not reachable outside the author's course DBMS, so we
   build a small mock storm dataset with the season/minpressure columns the
   script reads. Logic (missing-value handling, pressuregroup thresholds) is
   copied verbatim from the author's script. */

data storm_summary;
	length season 8 minpressure 8;
	input season minpressure;
	datalines;
2005 892
2008 925
2010 .
2012 910
2015 940
2018 899
2020 955
2021 918
;
run;

/* SAS tests until 1st true condition, then skip the rest	 */
/* missing vlaue is smaller than any num
 if you don't assign any value, e.g. when minpressure = 899, then pressuregroup
 is missing value*/
data storm_new;
	set storm_summary;
	keep season minpressure pressuregroup;
	if minpressure=. then pressuregroup=.;
	if minpressure>920 then pressuregroup=0;
	if minpressure<0 then pressuregroup=1;
run;

proc print data=storm_new;
run;
