/* Adapted from "SAS Code/correlationAnalysis.sas" (PROC CORR + PROC FREQ/CHISQ portion).
   LIBNAME project pointed at a local SAS Studio folder path; this bundle's
   autoexec.sas builds project.group_7_train in-line instead. PROC options and
   variable lists are unchanged from the source script. */

/*Correlation Analysis between all continous variables*/
Proc Corr Data=Project.group_7_train;
	TITLE "Correlation analysis between continous variables";
	var Hour Temperature Humidity Wind_Speed Visibility
		Dew_point_Temperature Solar_Radiation Rainfall Snowfall;
run;

/*Correlation Analysis between Seasons and Rented Bike Count*/
Proc Freq DATA=PROJECT.group_7_train;
	Tables Seasons * Rented_bike_count / CHISQ;
run;

/*Correlation Analysis between Holiday and Rented Bike Count*/
Proc Freq DATA=PROJECT.group_7_train;
	Tables Holiday* Rented_bike_count / CHISQ;
run;
