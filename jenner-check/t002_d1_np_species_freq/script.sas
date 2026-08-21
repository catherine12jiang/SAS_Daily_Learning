/* Adapted from Day1_basic_proc/D1.sas — PROC FREQ + PROC PRINT with WHERE LIKE
   against pg1.np_species (a private course libname). Substitution: pg1.np_species
   is not reachable outside the author's course DBMS, so we build a small mock
   dataset with the same column shape (Species_ID, Category, Scientific_Name,
   Common_Names, Abundance, Conservation_Status) the script reads, sized to
   exercise the ParkCode/SpeciesCat filter exactly as written. */

data np_species;
	length Species_ID $10 Category $10 Scientific_Name $30 Common_Names $30
		Abundance $20 Conservation_Status $30;
	input Species_ID $ Category $ Scientific_Name $ Common_Names $
		Abundance $ Conservation_Status $;
	datalines;
ZION-1001 Bird Turdus_migratorius American_Robin Common Least_Concern
ZION-1002 Bird Corvus_corax Common_Raven Common Least_Concern
ZION-1003 Bird Buteo_jamaicensis Red-tailed_Hawk Uncommon Least_Concern
ZION-1004 Mammal Puma_concolor Mountain_Lion Rare Least_Concern
ZION-1005 Bird Aquila_chrysaetos Golden_Eagle Rare Least_Concern
ZION-1006 Bird Falco_peregrinus Peregrine_Falcon Rare Endangered
ZION-1007 Mammal Odocoileus_hemionus Mule_Deer Common Least_Concern
ZION-1008 Bird Cathartes_aura Turkey_Vulture Common Least_Concern
BRCA-2001 Bird Turdus_migratorius American_Robin Common Least_Concern
BRCA-2002 Mammal Ursus_americanus Black_Bear Uncommon Least_Concern
;
run;

%let ParkCode=ZION;
%let SpeciesCat=Bird;

proc freq data=np_species;
	tables Abundance Conservation_Status;
	where Species_ID like "&ParkCode%" and Category="&SpeciesCat";
run;

proc print data=np_species;
	var Species_ID Category Scientific_Name Common_Names;
	where Species_ID like "&ParkCode%" and Category="&SpeciesCat";
run;
