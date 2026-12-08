/* PROC IMPORT of Market_campaign.csv replaced by the same columns as inline rows */
data market_campaign;
infile datalines dsd truncover;
input Camp_ID Name :$40. start_date :mmddyy10. end_date :mmddyy10. Category :$30. reach budget;
format start_date end_date mmddyy10.;
datalines;
1,Citrix WP_Q1_13 CPG,10/25/2021,1/20/2021,Technology,36.6,15396
2,Evergreen WP27 CPG,11/1/2021,9/3/2021,Technology,36.6,9603
3,Stratus WP CPG,11/6/2021,2/23/2021,Technology,36.6,19173
4,Oco WP_PAN CPG,11/6/2021,2/23/2021,Technology,36.6,5305
5,DTI wp CPG,11/8/2021,11/16/2012,Business/Finance,100,2735
6,APSFC yourlessthan$2,Unlimiteddomains CPG,11/9/2021,11/9/2021,Technology,36.6,1937
7,Hubspot WP CPG,11/10/2021,1/11/2021,Technology,36.6,2144
8,Info WP CPG,11/10/2021,11/14/2021,Marketing,69.2,6657
9,Cognos WP CPG,11/10/2021,11/12/2012,Technology,38.5,8783
10,HP WP CPG,11/11/2021,11/6/2021,Technology,29.4,1414
11,Aveksa WP CPG,11/20/2021,11/20/2012,Technology,1.1,2616
12,mindSHIFT WP CPG,11/23/2021,2/22/2021,Technology,36.6,2684
13,MTI WP CPG,11/28/2021,12/23/2021,Business/Finance,100,11085
14,Trade WPITHMay-August'11 CPG,11/29/2021,8/14/2021,Business/Finance,36.6,30180
15,HP WP CPG,11/30/2021,12/21/2021,Technology,33.4,9412
16,APC WP CPG,12/4/2021,9/27/2021,Technology,36.6,19515
17,Tideway WP CPG,12/5/2021,6/16/2021,Technology,19,2710
18,Verint WP CPG,12/7/2021,12/14/2021,Technology,65.7,2983
19,Paymetric WP CPG,12/7/2021,11/27/2021,Technology,25.3,3949
20,WebEx wp CPG,12/11/2021,1/3/2021,Technology,36.6,6300
;
run;

/* Date Functions*/
data market_campaign_v1;
set market_campaign;
Duration_days=INTCK('day',start_date,end_date);
Duration_months=INTCK('month',start_date,end_date);
Duration_weeks=INTCK('week',start_date,end_date);
run;

proc print data=market_campaign_v1(obs=10) noobs;
var camp_id name Duration_days  Duration_months Duration_weeks;
run;

data market_campaign_v2;
set market_campaign;
start_month=month(start_date);
start_year=year(start_date);
run;

proc print data=market_campaign_v2(obs=10) noobs;
run;
