/* Adapted from review/ASSESMENT FINAL.sas (DynamisHub/car-sales-data-analysis)
   Exercises the repo's IQR-based outlier removal (PROC UNIVARIATE quartiles
   piped through CALL SYMPUT into LowerBound/UpperBound, then a WHERE-style
   filter) followed by its PROC FASTCLUS clustering on Price/Annual_Income.
   Same logic as the source; a small inline sample stands in for the
   23,906-row import. */

data work.CarSales;
    infile datalines dsd delimiter=';' missover;
    input Car_id :$15. Price Annual_Income;
    datalines;
C_CND_000001;26000;13500
C_CND_000002;19000;1480000
C_CND_000003;31500;1035000
C_CND_000004;14000;13500
C_CND_000005;24500;1465000
C_CND_000006;12000;850000
C_CND_000007;14000;1600000
C_CND_000008;42000;13500
C_CND_000009;82000;815000
C_CND_000010;15000;13500
C_CND_000011;31000;13500
C_CND_000012;46000;13500
C_CND_000013;9000;885000
C_CND_000014;15000;13500
C_CND_000015;26000;722000
C_CND_000016;17000;746000
C_CND_000017;18000;535000
C_CND_000018;31000;570000
C_CND_000019;33000;685000
C_CND_000020;750000;500000
;
run;

/* Delete outliers */
proc univariate data=work.CarSales noprint;
    var Price;
    output out=work.Quartiles pctlpre=P_ pctlpts=25 75;
run;

data work.Quartiles;
    set work.Quartiles;
    call symput('LowerBound', P_25 - 1.5 * (P_75 - P_25));
    call symput('UpperBound', P_75 + 1.5 * (P_75 - P_25));
run;

%put &LowerBound &UpperBound;

data work.CarSales;
    set work.CarSales;
    if Price >= &LowerBound and Price <= &UpperBound;
run;

proc sgplot data=work.CarSales;
    histogram Price;
    xaxis label='Price';
    yaxis label='Frequency';
    title 'Histogram of Car Prices Without Outliers';
run;

proc means data=work.CarSales N mean min max;
    var Price Annual_Income;
    title 'Basic Statistics for Price and Annual_Income';
run;

proc fastclus data=work.CarSales maxclusters=3 out=ClusterResults;
    var Price Annual_Income;
    title 'Clustering Results Based on Price and Annual_Income';
run;

proc print data=ClusterResults (obs=5);
run;
