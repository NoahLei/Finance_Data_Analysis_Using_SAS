data students1;
input name $ maths;
cards;
Andy 78
Bill 90
Mark 80
Jeff 75
John 60
;
data students2;
input name $ science;
cards;
Andy 56
Bill 75
Mark 78
Fred 86
Alex 77
;

/* Appending the dataset*/
Data Students_1_2;
set students1 students2;
run;

proc print data=Students_1_2;
run;



/* Merging Example*/
proc sort data=students1;
by name;
run;
proc sort data=students2;
by name;
run;

data studentmerge;
Merge students1 students2;
by name;
run;

proc print data=studentmerge;
run;

/* Merging with conditions*/
proc sort data=students1;
by name;
run;
proc sort data=students2;
by name;
run;

data studentmerge1;
Merge students1(in=a) students2(in=b);
by name;
if a;
run;

proc print data= studentmerge1;
run;

/* Merging with condition2*/
data studentmerge2;
Merge students1(in=a) students2(in=b);
by name;
if b;
run;
proc print data= studentmerge2;
run;

/* Merging with condition3*/
data studentmerge3;
Merge students1(in=a) students2(in=b);
by name;
if a and b;
run;

proc print data= studentmerge3;
run;

