/* Adapted from review/ASSESMENT FINAL.sas (DynamisHub/car-sales-data-analysis)
   Exercises the repo's two PROC TTEST calls (Price by Gender, Price by
   Transmission) and its PROC ANOVA on Price = Gender Transmission
   Gender*Transmission, unchanged apart from the inline sample data
   standing in for the 23,906-row import. */

data work.CarSales;
    infile datalines dsd delimiter=';' missover;
    input Car_id :$15. Price Gender :$10. Transmission :$10.;
    datalines;
C_CND_000001;26000;Male;Auto
C_CND_000002;19000;Male;Auto
C_CND_000003;31500;Male;Manual
C_CND_000004;14000;Male;Manual
C_CND_000005;24500;Male;Auto
C_CND_000006;12000;Male;Manual
C_CND_000007;14000;Male;Manual
C_CND_000008;42000;Male;Auto
C_CND_000009;82000;Male;Manual
C_CND_000010;15000;Female;Auto
C_CND_000011;31000;Female;Manual
C_CND_000012;46000;Female;Auto
C_CND_000013;9000;Female;Auto
C_CND_000014;15000;Female;Auto
C_CND_000015;26000;Female;Manual
C_CND_000016;17000;Female;Manual
C_CND_000017;18000;Female;Manual
C_CND_000018;31000;Female;Auto
C_CND_000019;33000;Female;Auto
C_CND_000020;29000;Male;Auto
;
run;

/*Is there a statistically significant difference in the average car prices between genders? */
proc ttest data=work.CarSales;
    class Gender;
    var Price;
    title "T-Test for Car Prices by Gender";
run;

/*Is there a statistically significant difference in the average prices of cars with manual transmission compared to cars with automatic transmission? */
proc ttest data=work.CarSales;
    class Transmission;
    var Price;
    title "T-Test for Car Prices by Transmission";
run;

/* How do gender and transmission type, as well as their interaction, affect car prices? */
proc anova data=work.CarSales;
    class Gender Transmission;
    model Price = Gender Transmission Gender*Transmission;
    title "ANOVA for Car Prices by Gender and Transmission";
run;
