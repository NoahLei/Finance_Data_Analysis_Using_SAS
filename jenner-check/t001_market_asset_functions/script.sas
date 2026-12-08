/* PROC IMPORT of Market_data_two.csv replaced by the same columns as inline rows */
data market_asset;
infile datalines dsd truncover;
input id name :$40. num_assets White_Paper Webinar Software_Download Free_Offer Live_Event Case_Study;
datalines;
1,Citrix WP_Q1_13 CPG,8,3,2,0,3,0,0
2,Evergreen WP27 CPG,0,0,0,0,0,0,0
3,Stratus WP CPG,3,0,0,0,0,0,0
4,Oco WP_PAN CPG,0,0,0,0,0,0,0
5,DTI wp CPG,0,0,0,0,0,0,0
6,APSFC yourlessthan$2,Unlimiteddomains CPG,0,0,0,0,0,0,0
7,Hubspot WP CPG,10,9,1,0,0,0,0
8,Info WP CPG,5,3,1,0,0,0,1
9,Cognos WP CPG,3,3,0,0,0,0,0
10,HP WP CPG,2,2,0,0,0,0,0
11,Aveksa WP CPG,0,0,0,0,0,0,0
12,mindSHIFT WP CPG,0,0,0,0,0,0,0
13,MTI WP CPG,0,0,0,0,0,0,0
14,Trade WPITHMay-August'11 CPG,3,2,0,0,0,0,0
15,HP WP CPG,6,5,0,0,0,0,1
16,APC WP CPG,6,6,0,0,0,0,0
17,Tideway WP CPG,2,1,1,0,0,0,0
18,Verint WP CPG,1,1,0,0,0,0,0
19,Paymetric WP CPG,0,0,0,0,0,0,0
20,WebEx wp CPG,0,0,0,0,0,0,0
;
run;

proc print data=market_asset(obs=10 ) noobs;
run;

Data market_asset_v1;
set market_asset;
mean_val=Mean(White_Paper, Case_Study);
run;

proc print data=market_asset_v1(obs=10) noobs;
run;

data market_asset_v2;
set market_asset;
sum_two=Sum(White_Paper,Case_Study);
min_two=min(White_Paper,Case_Study);
max_two=max(White_Paper,Case_Study);
mean_val=Mean(White_Paper, Case_Study);
run;

proc print data=market_asset_v2(obs=10)noobs;
run;



data market_asset_v3;
set market_asset;
num_asset_new=Sum(White_Paper, Webinar, Software_Download, Free_Offer, Live_Event, Case_Study);
Difference=	abs( num_asset_new-num_assets);
run;

proc print data=market_asset_v3(obs=10) noobs;
where  Difference ne  0;
run;


data market_asset_v4;
set market_asset;
name_part1=substr(name,1,10);
name_part2=substr(name,11,10);
run;

proc print data=market_asset_v4(obs=10) noobs;
run;

data  market_asset_v5;
set  market_asset;
length_name=length(name);
trim_name=trim(name);
Captial_name=Upcase(name);
Small_name=Lowcase(name);
run;

proc print data=market_asset_v5(obs=10) noobs;
var id name length_name trim_name Captial_name	Small_name ;
run;
