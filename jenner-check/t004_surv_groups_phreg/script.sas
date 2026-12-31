proc format;
    value groups
       1     = "Low"
       2     = "Middle"
       3 = "High";
run;

data infsurvival;
	do Animal_ID = 1 to 20;
		d1act = mod(Animal_ID*13, 10)/4 - 1.2;
		d2act = mod(Animal_ID*17, 12)/5 - 1.1;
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

data survival_groups;
	set infsurvival (keep = Animal_ID start stop strata D_D nonmother withmom_suckling d1act d2act);
	if nonmother < 41.17 then nonmother_group = 1;
	if (nonmother > 41.169 & nonmother < 52.51) then nonmother_group = 2;
	if nonmother > 52.511 then nonmother_group = 3;	
	if withmom_suckling < .4143 then SUmom_group = 1;
	if (withmom_suckling > .41429 & withmom_suckling < 0.63) then SUmom_group = 2;
	if withmom_suckling > 0.63 then SUmom_group =3;
	if d2act < -1.011785 then d2act_group = 1;
	if (d2act > -1.011786 & d2act < 0.631747) then d2act_group = 2;
	if d2act > 0.6317469 then d2act_group =3;
	label stop="Age in days";
	label nonmother_group="Time away from mom";
	label SUmom_group="Time with mom spent nursing";
	label d2act_group="Day 2 Activity Score";
	label strata = "Event";
	format nonmother_group groups. sumom_group groups. d2act_group groups.;
run;

proc phreg data=survival_groups covs(aggregate) covm ;
	model (start stop)*D_D(0) = nonmother withmom_suckling/ ;
	strata Strata;
	id Animal_ID;
run;
