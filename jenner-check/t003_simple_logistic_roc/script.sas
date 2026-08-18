/* Adapted from "SAS Code/simpleLogisticRegression.sas".
   LIBNAME project pointed at a local SAS Studio folder path; this bundle's
   autoexec.sas builds project.group_7_train in-line instead. PROC options and
   the model statement are unchanged from the source script. */

Proc Logistic data= Project.group_7_train plots=ROC;
	Title "Simple Logistic regression model for Temperature vs. Rented_Bike_Count";
	model Rented_Bike_Count(event="1") = Temperature;
run;
