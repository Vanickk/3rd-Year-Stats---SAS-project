/* Adapted from "SAS Code/DescriptiveAnalysis.sas" (PROC MEANS + PROC FREQ portion).
   LIBNAME project pointed at a local SAS Studio folder path that doesn't exist
   outside the author's machine, so this bundle builds a small in-line sample
   with the same columns/types instead (Seoul Bike Sharing Demand schema).
   Seasons/Holiday/Functioning_Day are coded exactly as in the source data:
   Seasons 1-4, Holiday and Functioning_Day 0/1, Rented_Bike_Count binarized
   to 0/1 (high-usage-day indicator) as the script expects. This bundle is
   self-contained -- no autoexec required -- so it also works as a standalone
   POST to /v1/quick. PROC options and variable lists below are unchanged
   from the source script. */

data work.group_7_train;
  length Date $10 Seasons $6 Holiday $10 Functioning_Day $3;
  input Date $ Rented_Bike_Count Hour Temperature Humidity Wind_speed Visibility
        Dew_point_temperature Solar_Radiation Rainfall Snowfall Seasons $ Holiday $ Functioning_Day $;
  datalines;
01/12/2017 0 4 -6.0 36 2.3 2000 -18.6 0.00 0.0 0.0 4 0 1
01/12/2017 1 17 0.8 58 1.6 2000 -6.5 0.08 0.0 0.0 4 0 1
02/01/2018 0 21 -2.6 28 2.0 2000 -18.6 0.00 0.0 0.0 4 0 1
22/12/2017 0 11 3.1 57 0.8 804 -4.6 0.63 0.0 0.0 4 1 1
22/12/2017 1 18 4.9 63 0.6 677 -1.5 0.00 0.0 0.0 4 1 1
24/12/2017 0 10 4.8 96 0.6 87 4.2 0.04 0.0 0.0 4 1 1
01/03/2018 0 10 0.1 53 5.3 1022 -8.3 1.12 0.0 0.0 1 1 1
11/03/2018 1 20 6.7 32 1.9 1722 -8.8 0.00 0.0 0.0 1 0 1
11/04/2018 0 3 11.6 81 3.1 687 8.4 0.00 0.0 0.0 1 0 0
11/04/2018 0 20 11.9 33 2.0 2000 -3.8 0.00 0.0 0.0 1 0 0
03/04/2018 1 20 17.3 80 2.4 927 13.8 0.00 0.0 0.0 1 0 1
20/05/2018 1 12 18.8 31 1.2 2000 1.2 0.92 0.0 0.0 1 0 1
19/08/2018 1 10 27.3 49 0.9 1968 15.6 1.17 0.0 0.0 2 0 1
21/08/2018 1 14 28.5 58 2.6 1965 19.4 1.93 0.0 0.0 2 0 1
24/06/2018 1 16 31.3 32 3.2 1427 12.6 2.38 0.0 0.0 2 0 1
27/08/2018 1 19 24.7 83 0.4 2000 21.6 0.10 0.0 0.0 2 0 1
28/07/2018 1 13 34.2 58 1.8 933 24.7 1.33 0.0 0.0 2 0 1
10/05/2018 0 1 13.9 66 1.0 1960 7.6 0.00 0.0 0.0 1 0 0
13/10/2018 1 22 11.7 60 0.5 1002 4.1 0.00 0.0 0.0 3 0 1
19/10/2018 1 20 14.2 56 1.8 2000 5.5 0.00 0.0 0.0 3 0 1
30/11/2018 1 9 -0.4 57 0.6 1270 -7.8 0.45 0.0 0.0 3 0 1
01/09/2018 1 19 27.8 48 1.1 2000 15.7 0.08 0.0 0.0 3 0 1
08/10/2018 1 0 12.3 44 0.8 2000 0.3 0.00 0.0 0.0 3 0 1
18/12/2017 0 20 3.3 65 3.2 1172 -2.6 0.00 0.0 2.7 4 0 1
;
run;

Proc MEANS Data= work.GROUP_7_TRAIN;
	Title "Descriptive Statistics for numeric variables";
	var Temperature Humidity Wind_speed Visibility Dew_point_temperature Solar_radiation Rainfall Snowfall;
RUN;

Proc Freq DATA= work.GROUP_7_TRAIN;
	title "Descriptive stastistics for categorical variables";
	Tables Rented_bike_count Seasons Holiday functioning_day;
run;

Proc Freq Data=work.Group_7_train;
	Title "Descriptive Statistics for the rented bikes count variables";
	Tables Rented_bike_count;
RUN;
