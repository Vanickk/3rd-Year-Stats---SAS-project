/* Adapted from "SAS Code/MultipleLogisticRegression.sas" (stepwise-selection portion).
   LIBNAME project pointed at a local SAS Studio folder path; this bundle's
   autoexec.sas builds project.group_7_train in-line instead. The CLASS, model,
   and Selection=Stepwise options are unchanged from the source script. */

/* Multiple Logistic Regression - stepwise selection model */
Proc Logistic Data=PROJECT.GROUP_7_TRAIN;
	Class Seasons Holiday Functioning_Day;
	model Rented_Bike_Count(event="1") = Hour Rainfall Snowfall Temperature Humidity Wind_Speed Visibility Dew_Point_Temperature
		  Solar_Radiation Seasons Holiday functioning_day /Selection=Stepwise SLE=0.05;
run;
