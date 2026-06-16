options obs=100;

/*-------------------------------------------------------------------*/
/* Jeu de donnees d'entree pour le demo regex (S2E3).                */
/* Le script d'origine lit la table WORK.mail_present_meetup, qui    */
/* etait chargee manuellement pendant le meet-up. On la reconstruit  */
/* ici avec quelques adresses .fr et .com, plus deux entrees qui ne  */
/* sont pas des adresses mail (le script les gere explicitement).    */
/*-------------------------------------------------------------------*/
data mail_present_meetup;
    length adresse_mail $40.;
    input adresse_mail $40.;
    datalines;
marie.dupont@lincoln.fr
jean.martin@lincoln.fr
sophie.bernard@example.com
lucas.petit@example.com
emma.durand@lincoln.fr
hugo.moreau@example.com
chloe.laurent@lincoln.fr
nathan.simon@example.com
inscription en attente
pas encore renseigne
;
run;
