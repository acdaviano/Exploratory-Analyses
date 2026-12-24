/* Simulated rows with the variable names from compscore.sas (60 rows).
   Indicators are 0/1, and some are missing for some respondents. */
data sumsyndemic;
  do i = 1 to 60;
    sumdepressed = (mod(i, 2) = 0);
    sumalcreg    = (mod(i, 3) = 0);
    sumsmoke     = (mod(i, 5) = 0);
    sumdrug      = (mod(i, 4) = 0);
    sumsexfirst  = (mod(i, 7) = 0);
    sumoral      = (mod(i, 2) = 1);
    sumanal      = (mod(i, 3) = 1);
    sumolderpart = (mod(i, 6) = 0);
    sumpartners  = (mod(i, 3) = 2);
    sumcondom    = (mod(i, 2) = 0);
    if mod(i, 10) = 0 then sumcondom = .;
    if mod(i, 12) = 0 then sumoral = .;
    output;
  end;
run;

/* as written in compscore.sas, line 132 */
data before;
  set sumsyndemic;
  syndemicscore = sum(sumdepressed + sumalcreg + sumsmoke + sumdrug + sumsexfirst + sumoral + sumanal + sumolderpart + sumpartners + sumcondom);
  if syndemicscore = . then syndemicscore = 0;
run;

/* the same step with the indicators passed to SUM as separate arguments */
data after;
  set sumsyndemic;
  syndemicscore = sum(sumdepressed, sumalcreg, sumsmoke, sumdrug, sumsexfirst, sumoral, sumanal, sumolderpart, sumpartners, sumcondom);
  if syndemicscore = . then syndemicscore = 0;
run;

title 'before: sum(a + b + ...)';
proc freq data=before; tables syndemicscore; run;
title 'after: sum(a, b, ...)';
proc freq data=after; tables syndemicscore; run;
