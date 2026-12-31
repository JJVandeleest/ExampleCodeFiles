/* mock stand-in for surv.infsurvival: 3 recurrent-event intervals per animal */
data infsurvival;
	do Animal_ID = 1 to 20;
		sex = 1 + mod(Animal_ID, 2);
		matriline = substr("BDJQU", 1 + mod(Animal_ID, 5), 1);
		parity_numlivebirths = 1 + mod(Animal_ID*3, 6);
		confident = mod(Animal_ID*7, 11)/4 - 1;
		nervous = mod(Animal_ID*5, 13)/5 - 1;
		gentle = mod(Animal_ID*3, 7)/3 - 1;
		vigilant = mod(Animal_ID*11, 9)/4 - 1;
		d1act = mod(Animal_ID*13, 10)/4 - 1.2;
		d2act = mod(Animal_ID*17, 12)/5 - 1.1;
		d1emo = mod(Animal_ID*19, 8)/3 - 1;
		d2emo = mod(Animal_ID*23, 9)/4 - 1;
		nonmother = 35 + mod(Animal_ID*31, 25);
		withmom_suckling = 0.3 + mod(Animal_ID*37, 40)/100;
		start = 0;
		do strata = 1 to 3;
			stop = start + 20 + mod(Animal_ID*strata*7, 45);
			D_D = (mod(Animal_ID + strata*3 + floor(d2act*3), 3) ne 0);
			output;
			start = stop;
		end;
	end;
run;

proc phreg data=infsurvival covs(aggregate) covm;
	class sex matriline;
	model (start stop)*D_D(0) =  parity_numlivebirths;
	strata strata;
	id Animal_ID;
run;

proc phreg data=infsurvival covs(aggregate) covm;
	class sex matriline;
	model (start stop)*D_D(0) =  confident nervous gentle vigilant ;
	strata strata;
	id Animal_ID;
run;

proc phreg data=infsurvival covs(aggregate) covm;
	class sex matriline;
	model (start stop)*D_D(0) =  d1act d2act d1emo d2emo ;
	strata Strata;
	id Animal_ID;
run;

proc phreg data=infsurvival covs(aggregate) covm ;
	model (start stop)*D_D(0) =  withmom_SUPerc nonmother d1act d2act/ ;
	withmom_SUPerc = withmom_suckling*100;
	strata Strata;
	id Animal_ID;
run;

proc lifetest data = infsurvival outsurv=surv1;
	time stop*D_D(0);
	strata strata;
run;
