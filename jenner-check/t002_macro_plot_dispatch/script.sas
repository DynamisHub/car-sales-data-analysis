/* Adapted from review/ASSESMENT FINAL.sas (DynamisHub/car-sales-data-analysis)
   Exercises the repo's %generate_plot macro unchanged: it dispatches on
   %upcase(&plot_type) to either a HISTOGRAM or a BOXPLOT branch. The source
   file drives it against 23,906 imported rows; here a small inline sample
   with the same Price / Price_Category columns stands in. */

data work.CarSales;
    infile datalines dsd delimiter=';' missover;
    input Car_id :$15. Price Price_Category :$10.;
    datalines;
C_CND_000001;26000;Medium
C_CND_000002;19000;Low
C_CND_000003;31500;Medium
C_CND_000004;14000;Low
C_CND_000005;24500;Medium
C_CND_000006;12000;Low
C_CND_000007;14000;Low
C_CND_000008;42000;Medium
C_CND_000009;82000;High
C_CND_000010;15000;Low
;
run;

/* Macro Automation */
%let plot_type = BOXPLOT;

%macro generate_plot(plot_type);
    %if %upcase(&plot_type) = HISTOGRAM %then %do;
        proc sgplot data=work.CarSales;
            histogram Price;
            xaxis label='Price';
            yaxis label='Frequency';
            title 'Histogram of Car Prices';
        run;
    %end;
    %else %if %upcase(&plot_type) = BOXPLOT %then %do;
        proc sgplot data=work.CarSales;
            vbox Price / category=Price_Category;
            xaxis label='Price Category';
            yaxis label='Price';
            title 'Boxplot of Car Prices by Category';
        run;
    %end;
    %else %do;
        %put ERROR: The value &plot_type. is not a valid plot type. Please specify 'histogram', 'boxplot', or 'series';
    %end;
%mend generate_plot;

%generate_plot(&plot_type);
