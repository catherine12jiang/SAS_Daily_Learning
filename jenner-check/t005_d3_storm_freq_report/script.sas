/* Adapted from Day3_data_reporting/D3.sas — PROC FREQ with ORDER=FREQ, NLEVELS,
   a MONNAME. date format, and PROC MEANS with CLASS/WAYS against
   pg1.storm_final (a private course libname). Substitution: pg1.storm_final is
   not reachable outside the author's course DBMS, so we build a small mock
   storm dataset with the basinname/startdate/maxwindmph/stormtype columns the
   script reads. ODS GRAPHICS output is dropped (no display target in a
   headless run); the FREQ/MEANS logic itself is unmodified. */

data storm_final;
	length basinname $12 stormtype $12;
	input basinname $ startdate date9. maxwindmph stormtype $;
	format startdate date9.;
	datalines;
Atlantic 05JUL2010 95 Hurricane
Atlantic 12AUG2011 120 Hurricane
Pacific 03SEP2012 140 Typhoon
Pacific 20SEP2013 160 Typhoon
Indian 11OCT2014 85 Cyclone
Atlantic 02JUN2015 70 Tropical_Storm
Pacific 15JUL2016 155 Typhoon
Indian 28AUG2017 100 Cyclone
Atlantic 09SEP2018 130 Hurricane
Pacific 19OCT2019 145 Typhoon
;
run;

/* creating freq reports and graphs */
/* proc title can be turned off */
ods noproctitle;
title "frequency report";
/* use order=freq to sequence report in desc frequencies.
   nlevels option is for number of varibale levels */
/* by using nocum option, cumulative freq and percent won't display in result */
/* monname. to display month name */
proc freq data=storm_final order=freq nlevels;
	tables basinname startdate/nocum;
	format startdate monname.;
	label startdate="storm month" basinname="basin";
run;

/* creating summary statistics reports */
* we can request different statistics.
	maxdec= option specify how many decimal places;
proc means data=storm_final mean median min max maxdec=0;
	var maxwindmph;
	* class statement allows to seperate statistics and calculate values within
	groups. we could group by multiple columns;
	class basinname stormtype;
	* ways 0, statistics are calculated for entire table.
	ways 1, we have seperate two tables, one for basinname, one for stormtype.
	ways 2, we use combination of 2 columns;
	ways 0 1 2;
run;
