data FullGrowthdata_long;
	do animal_ID = 1 to 12;
		sex = 1 + mod(animal_ID, 2);
		matriline = substr("BDJQ", 1 + mod(animal_ID, 4), 1);
		posengfactor = mod(animal_ID*7, 9)/4 - 1;
		propoutranked = mod(animal_ID*5, 11)/10;
		nurturefactor = mod(animal_ID*3, 8)/4 - 1;
		aggressivefactor = mod(animal_ID*11, 7)/3 - 1;
		numhosp = mod(animal_ID, 4);
		do time = 1 to 6;
			bmi = 14 + 0.4*time + 0.3*posengfactor + mod(animal_ID*time*13, 10)/10;
			cr = 20 + 1.5*time - 0.2*numhosp + mod(animal_ID*time*7, 10)/10;
			hc = 24 + 0.8*time + 0.2*nurturefactor + mod(animal_ID*time*3, 10)/10;
			output;
		end;
	end;
run;

proc mixed data=FullGrowthdata_long covtest noclprint method=ml;
	class sex matriline;
	model bmi = time posengfactor propoutranked nurturefactor numhosp/s;
	repeated /sub=animal_ID type = ar(1);
run;

proc mixed data=FullGrowthdata_long covtest noclprint method=ml;
	class sex matriline;
	model cr = time numhosp aggressivefactor/s;
	repeated /sub=animal_ID type = ar(1);
run;

proc mixed data=FullGrowthdata_long covtest noclprint method=ml;
	class sex matriline;
	model hc = time propoutranked nurturefactor/s;
	repeated /sub=animal_ID type = ar(1);
run;
