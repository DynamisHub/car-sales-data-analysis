/* Adapted from review/ASSESMENT FINAL.sas (DynamisHub/car-sales-data-analysis)
   Original used PROC IMPORT against a local Car_Sales.csv (23,906 rows) with
   a hardcoded /home/u63777748/sasuser.v94/... path. Here the same columns are
   supplied inline via DATALINES so the bundle is self-contained; the dedup,
   null-audit, and Price_Category logic are exactly as in the source file. */

data work.CarSales;
    infile datalines dsd delimiter=';' missover;
    input Car_id :$15. Date :$10. Customer_Name :$20. Gender :$10.
          Annual_Income Dealer_Name :$40. Company :$15. Model :$20.
          Engine :$30. Transmission :$10. Color :$15. Price
          Dealer_No :$15. Body_Style :$15. Phone Dealer_Region :$20.;
    datalines;
C_CND_000001;1/2/2022;Geraldine;Male;13500;Buddy Storbeck's Diesel Service Inc;Ford;Expedition;Double Overhead Camshaft;Auto;Black;26000;06457-3834;SUV;8264678;Middletown
C_CND_000002;1/2/2022;Gia;Male;1480000;C & M Motors Inc;Dodge;Durango;Double Overhead Camshaft;Auto;Black;19000;60504-7114;SUV;6848189;Aurora
C_CND_000003;1/2/2022;Gianna;Male;1035000;Capitol KIA;Cadillac;Eldorado;Overhead Camshaft;Manual;Red;31500;38701-8047;Passenger;7298798;Greenville
C_CND_000004;1/2/2022;Giselle;Male;13500;Chrysler of Tri-Cities;Toyota;Celica;Overhead Camshaft;Manual;Pale White;14000;99301-3882;SUV;6257557;Pasco
C_CND_000004;1/2/2022;Giselle;Male;13500;Chrysler of Tri-Cities;Toyota;Celica;Overhead Camshaft;Manual;Pale White;14000;99301-3882;SUV;6257557;Pasco
C_CND_000005;1/2/2022;Grace;Male;1465000;Chrysler Plymouth;Acura;TL;Double Overhead Camshaft;Auto;Red;24500;53546-9427;Hatchback;7081483;Janesville
C_CND_000006;1/2/2022;Guadalupe;Male;850000;Classic Chevy;Mitsubishi;Diamante;Overhead Camshaft;Manual;Pale White;12000;85257-3102;Hatchback;7315216;Scottsdale
C_CND_000007;1/2/2022;Hailey;Male;1600000;Clay Johnson Auto Sales;Toyota;Corolla;Overhead Camshaft;Manual;Pale White;14000;78758-7841;Passenger;7727879;Austin
C_CND_000008;1/2/2022;Graham;Male;13500;U-Haul CO;Mitsubishi;Galant;Double Overhead Camshaft;Auto;Pale White;42000;78758-7841;Passenger;6206512;Austin
C_CND_000009;1/2/2022;Naomi;Male;815000;Rabun Used Car Sales;Chevrolet;Malibu;Overhead Camshaft;Manual;Pale White;82000;85257-3102;Hardtop;7194857;Pasco
C_CND_000010;1/2/2022;Grayson;Female;13500;Rabun Used Car Sales;Ford;Escort;Double Overhead Camshaft;Auto;Pale White;15000;85257-3102;Passenger;7836892;Scottsdale
;
run;

/* Sorting Data and Removing Duplicates */
proc sort data=work.CarSales nodupkey;
    by Car_id;
run;

/* Checking Data Content */
proc contents data=work.CarSales position VARNUM;
run;

/* Checking for null values */
proc sql;
   select
       count(*) as Total_Rows,
       count(Car_id) as Car_id_Non_Missing, (count(*) - count(Car_id)) as Car_id_Missing,
       count(Customer_Name) as Customer_Name_Non_Missing, (count(*) - count(Customer_Name)) as Customer_Name_Missing,
       count(Annual_Income) as Annual_Income_Non_Missing, (count(*) - count(Annual_Income)) as Annual_Income_Missing,
       count(Price) as Price_Non_Missing, (count(*) - count(Price)) as Price_Missing
   from work.CarSales;
quit;

/* Formatting Data */
proc print data=work.CarSales(obs=10);
    format Price Annual_Income dollar12.2;
    title 'The First 10 Cars';
run;

/* Creating New Column Price_Category */
data work.CarSales;
    set work.CarSales;
    if Price < 20000 then Price_Category='Low';
    else if Price >= 20000 and Price < 50000 then Price_Category='Medium';
    else Price_Category='High';
run;

proc print data=work.CarSales;
    var Price_Category Price Gender;
    title 'Price and Gender Category';
run;
