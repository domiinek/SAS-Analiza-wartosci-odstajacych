/* Simulated output of PROC MEANS ... STACKODSOUTPUT: one row per variable, with skew and cv. */
data train_stat_act;
input Variable $ skew cv;
datalines;
act_a 1.2 210
act_b 0.4 120
act_c -0.3 75
act_d 0.9 30
act_e 2.1 12
act_f 0.2 8
act_g -1.0 15
act_h 0.1 55
;
run;

/* As written: the last cv branch assigns text to the numeric cv */
data before;
set train_stat_act;
if cv > 150 then zmiennosc = 'skrajnie duza zmiennosc';
else if cv < 150 & cv > 100 then zmiennosc = 'bardzo duza zmiennosc';
else if cv < 100 & cv > 40 then zmiennosc = 'duza zmiennosc';
else if cv < 40 & cv > 20 then zmiennosc = 'przecietna zmiennosc';
else if cv < 20 then cv = 'mala zmiennosc';
run;

proc freq data=before;
title 'Before: label assigned to cv';
table zmiennosc / nocum;
run;

/* Label assigned to zmiennosc */
data after;
set train_stat_act;
if cv > 150 then zmiennosc = 'skrajnie duza zmiennosc';
else if cv < 150 & cv > 100 then zmiennosc = 'bardzo duza zmiennosc';
else if cv < 100 & cv > 40 then zmiennosc = 'duza zmiennosc';
else if cv < 40 & cv > 20 then zmiennosc = 'przecietna zmiennosc';
else if cv < 20 then zmiennosc = 'mala zmiennosc';
run;

proc freq data=after;
title 'After: label assigned to zmiennosc';
table zmiennosc / nocum;
run;
