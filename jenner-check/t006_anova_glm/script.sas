/* Adapted from "SAS Code/Hypothesis_and_ANOVA_tests.sas".
   LIBNAME project pointed at a local SAS Studio folder path; this bundle's
   autoexec.sas builds project.group_7_train in-line instead. The CLASS and
   model statements are unchanged from the source script. */

/* ANOVA on Full Multiple Logistic Regression Model*/
PROC Glm DATA=PROJECT.GROUP_7_TRAIN;
	class Seasons Holiday functioning_day;
	model Rented_Bike_Count = Hour Temperature Humidity Wind_Speed Visibility Dew_Point_Temperature Solar_Radiation Rainfall
		  Snowfall Seasons Holiday functioning_day;
RUN;
