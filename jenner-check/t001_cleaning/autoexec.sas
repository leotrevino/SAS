/* cap input rows for the captured run */
options obs=100;

/* stand-in input data: the original reads its input from a private library and an Excel workbook */
libname Library ".";
data library.background_part1;
 input caseid brothers $ n1;
 array x[15] n1-n15;
 do j = 2 to 15; x[j] = mod(caseid * j, 7); end;
 drop j;
 datalines;
101 2 1
102 0 -9
103 1 1
104 3 0
105 . 1
;
run;
data library.background_part2;
 input caseid self_regulation $ n1;
 array x[15] n1-n15;
 do j = 2 to 15; x[j] = mod(caseid * j, 5) - (j = 3 and caseid = 203); end;
 drop j;
 datalines;
201 4 1
202 3 2
203 -8 1
204 5 0
54411 2 1
;
run;
data demographics;
 input id ethnicity gender survey_year child_support friends detention_jail runaway income children grade_level grades adhd emotionality;
 datalines;
101 1 1 1 0 3 0 1 3 0 4 2 5 12
102 2 2 1 1 5 2 2 4 1 5 3 1 15
103 3 3 2 0 1000 101 3 5 0 6 4 2 9
104 0 1 7 5 4 1 1 2 0 4 5 3 20
201 4 2 1 0 2 0 2 6 1 7 1 5 11
202 1 1 2 1 6 0 1 7 0 6 6 5 14
203 2 2 1 0 3 3 1 1 0 5 7 2 17
204 3 1 1 0 4 0 3 3 1 4 8 1 8
54411 1 . 1 0 3 0 1 3 0 4 2 5 13
;
run;
