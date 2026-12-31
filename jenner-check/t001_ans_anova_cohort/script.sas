/* mock stand-in for NC8_AllANS.csv */
data ansdata;
	do MonkeyID = 1 to 24;
		Cohort = 1 + (MonkeyID > 12);
		infBBA_HR = 150 + mod(MonkeyID*37, 41) + 8*(Cohort=2);
		YrBBA_HR = 170 + mod(MonkeyID*29, 37);
		RU2018_HR = 200 + mod(MonkeyID*53, 47) - 5*(Cohort=2);
		infBBA_RSA = 3 + mod(MonkeyID*17, 11)/5;
		RU2018_RSA = 4 + mod(MonkeyID*19, 13)/5;
		RU2018_PEP = 40 + mod(MonkeyID*23, 17);
		output;
	end;
run;

proc print data = ansdata;
run;

data ansdata2;
	set ansdata;
	if infBBA_HR < 120 then infBBA_HR = .;
run;	

proc anova data = ansdata2;
	class Cohort;
	model infBBA_HR = Cohort;
run;

proc anova data = ansdata2;
	class Cohort;
	model RU2018_HR = Cohort;
run;

proc anova data = ansdata2;
	class Cohort;
	model infBBA_RSA = Cohort;
run;

proc anova data = ansdata2;
	class Cohort;
	model RU2018_RSA = Cohort;
run;

proc anova data = ansdata2;
	class Cohort;
	model RU2018_PEP = Cohort;
run;
