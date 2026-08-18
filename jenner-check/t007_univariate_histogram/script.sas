/* Adapted from "SAS Code/DescriptiveAnalysis.sas" (PROC UNIVARIATE + Histogram portion).
   LIBNAME project pointed at a local SAS Studio folder path; this bundle's
   autoexec.sas builds project.group_7_train in-line instead. PROC options and
   variable lists are unchanged from the source script. */

/*Descriptive Statistics*/
Proc Univariate Data=Project.Group_7_train;
	Title "Descriptive Statistics for numeric variables";
	var Temperature Humidity Wind_speed Visibility Dew_point_temperature Solar_radiation Rainfall Snowfall;
	Histogram;
RUN;
