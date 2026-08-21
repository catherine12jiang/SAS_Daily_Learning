/* Adapted from Day1_basic_proc/D1.sas — macro variable + WHERE against sashelp.cars.
   This block runs unmodified against the built-in sashelp.cars table; no
   substitution needed. */

/*  macro variable, temporary, must create it at beginning of program
before reference it  */
%let cartype=Wagon;

proc print data=sashelp.cars;
	where type= "&cartype";
	* where type="Wagon";
run;
