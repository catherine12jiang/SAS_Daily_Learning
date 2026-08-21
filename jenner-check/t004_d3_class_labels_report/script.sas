/* Adapted from Day3_data_reporting/D3.sas — titles/footnotes, macro variables
   in titles, and permanent column labels against pg1.class_birthdate (a
   private course libname). Substitution: pg1.class_birthdate is not reachable
   outside the author's course DBMS, so we build a small mock roster with the
   name/age columns the script filters and prints. */

data class_birthdate;
	length name $12 age 8;
	input name $ age;
	datalines;
Alice 13
Bob 12
Carla 13
Derek 14
Ellie 13
Frank 11
;
run;

/*  using titles and footnotes */
title1 "class report";
title2 "age";
footnote1 "school use only";

proc print data=class_birthdate;
run;

/*  using macro variables and functions in titles and footnotes */
%let age=13;

title1 "class report";
title2 "age=&age";
footnote1 "school use only";

proc print data=class_birthdate;
	where age=&age;
run;
