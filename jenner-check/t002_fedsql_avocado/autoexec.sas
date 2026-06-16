options obs=100;

/*-------------------------------------------------------------------*/
/* Jeu de donnees d'entree pour le demo PROC FEDSQL (S2E2).          */
/* Le script d'origine charge avocado.csv depuis GitHub via PROC     */
/* HTTP, puis le pousse sur une session CAS (casuser.avocas). Ici on */
/* reconstruit directement WORK.avocas avec les memes colonnes       */
/* (date, AveragePrice, TotalVolume, Type, Year, Region) et un       */
/* echantillon representatif, pour que les requetes FEDSQL d'origine */
/* tournent sans session CAS.                                        */
/*-------------------------------------------------------------------*/
data avocas;
    length Type $20 Region $20;
    input _n date :yymmdd10. AveragePrice TotalVolume Type $ Year Region $;
    format date yymmdd10. AveragePrice DOLLAR8.2;
    datalines;
1 2015-01-04 1.22 4045 conventional 2015 Albany
2 2015-01-11 1.35 5510 conventional 2015 Albany
3 2016-02-07 1.55 6200 organic 2016 Albany
4 2016-03-13 1.48 5890 organic 2016 Albany
5 2015-01-04 0.95 12000 conventional 2015 Boston
6 2015-02-08 1.05 13400 conventional 2015 Boston
7 2016-04-10 1.60 9800 organic 2016 Boston
8 2016-05-15 1.70 8700 organic 2016 Boston
;
run;
