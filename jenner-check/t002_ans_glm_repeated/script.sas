data ansdata2;
	do MonkeyID = 1 to 24;
		Cohort = 1 + (MonkeyID > 12);
		infBBA_HR = 150 + mod(MonkeyID*37, 41) + 8*(Cohort=2);
		YrBBA_HR = 170 + mod(MonkeyID*29, 37);
		RU2018_HR = 200 + mod(MonkeyID*53, 47) - 5*(Cohort=2);
		infBBA_RSA = 3 + mod(MonkeyID*17, 11)/5;
		RU2018_RSA = 4 + mod(MonkeyID*19, 13)/5;
		output;
	end;
run;

proc glm data = ansdata2;
	class Cohort;
	model infBBA_HR RU2018_HR = Cohort ;
	repeated time 2 (0 1)/printe;
	lsmeans  Cohort / out=means;
run;

proc print data=means;
run;

proc glm data = ansdata2;
	class Cohort;
	model infBBA_RSA RU2018_RSA = Cohort ;
	repeated time 2 (0 1)/printe;
	lsmeans  Cohort / out=means;
run;

proc glm data = ansdata2;
	model infBBA_HR YrBBA_HR RU2018_HR =  /nouni;
	repeated time 3 contrast(1)/ mean summary;
run;
