data aff;
	do id = 1 to 40;
		cage = 1 + mod(id, 8);
		age = 4 + mod(id*7, 9);
		ordergrp0 = mod(id*5, 4);
		ranking = substr("HML", 1 + mod(id, 3), 1);
		eigenvectorweight = mod(id*13, 17)/10;
		ffclosenessweight = mod(id*11, 19)/10;
		informationweight = mod(id*7, 23)/10;
		IL60 = 3 + mod(id*17, 29) + (cage=2)*5;
		TNFa0 = 40 + mod(id*19, 61)*3;
		Cort = 20 + mod(id*23, 53);
		output;
	end;
run;

proc glimmix data=aff method=laplace ic=q noreml;
	class cage;
	model IL60 = eigenvectorweight ffclosenessweight age /s dist=nb;
	random cage;
	store IL6;
run;

proc glimmix data=aff method=laplace ic=q noreml;
	class cage;
	model tnfa0 = eigenvectorweight ffclosenessweight ordergrp0 /s dist=nb;
	random cage;
	store TNFa;
run;
