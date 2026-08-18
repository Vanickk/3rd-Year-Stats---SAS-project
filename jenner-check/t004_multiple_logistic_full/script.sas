/* Adapted from "SAS Code/MultipleLogisticRegression.sas" (full model portion).
   LIBNAME project pointed at a local SAS Studio folder path; this bundle's
   autoexec.sas builds project.group_7_train in-line instead. The CLASS and
   model statements are unchanged from the source script. */

PROC LOGISTIC DATA=PROJECT.GROUP_7_TRAIN;
	class Seasons Holiday functioning_day;
	model Rented_Bike_Count(event="1") = Hour Temperature Humidity Wind_Speed Visibility Dew_Point_Temperature
		  Solar_Radiation Rainfall Snowfall Seasons Holiday functioning_day;
run;
