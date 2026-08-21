/* Adapted from Day4_data_export/D4.sas — PROC EXPORT of sashelp.cars to a TAB
   file. Substitution: the original hardcodes a Windows share path
   (%LET OUT_PATH = "s:/workshop/output/"); rewritten to a relative path so the
   export lands inside the run's working directory. Export logic/options are
   otherwise unmodified. */

%LET OUT_PATH = ./output;

proc export data=sashelp.cars outfile="&OUT_PATH/cars.txt"
	dbms=tab replace;
run;
