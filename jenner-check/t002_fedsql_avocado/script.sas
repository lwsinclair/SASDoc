/*--------------------*/
/* 	  SAS FEDSQL      */
/* Date : 17/11/2022  */
/* Auteur : AB        */
/*--------------------*/

/*On realise une premiere requete pour verifier si la proc sql fonctionne*/
proc sql;
	select count(*) as nb_cmd
	from avocas;
quit;
/*Surprise elle fonctionne*/

proc fedsql;
	select count(*) as nb_cmd
	from avocas;
quit;

/*Creation de table avec la proc sql*/
proc sql;
	create table nb_comd_avoc as
	select count(*) as nb_cmd
	from avocas;
quit;

proc fedsql;
	create table nb_comd_avoc2 as
	select count(*) as nb_cmd
	from avocas;
quit;
/*Permet de creer des tables*/

/***********************************/
/*Quote ? Double Quote ? Les deux ?*/
/***********************************/
proc fedsql;
	select count(*) as nb
	from avocas
	where Region = 'Albany';
quit;

/***********************************************/
/*Utilisation des mnemonics dans la proc fedsql*/
/***********************************************/
proc fedsql;
	select count(*) as nb
	from avocas
	where Region <> 'Albany';
quit;

/*****************/
/* Les jointures */
/*****************/
/*On va regrouper par annees et region le nombre total d'avocats vendus*/

proc fedsql ;
	create table Nb_AV_Year_Reg as
	select Year, Region, sum(TotalVolume) as ToTalVolume_Y
	from avocas
	group by 1,2;
quit;

proc print data=Nb_AV_Year_Reg;
   title "Volume total par annee et region (PROC FEDSQL)";
run;
