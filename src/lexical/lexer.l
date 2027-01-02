
%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include "../syntaxique/parser.tab.h"
int numero_ligne = 1;

int erreur_lexicale = 0;
int ligne_erreur_lexicale = 0;
char message_erreur_lexicale[256] = "";

void signaler_erreur_lexicale(const char *categorie, const char *lexeme)
{
    if (!erreur_lexicale) {
        erreur_lexicale = 1;
        ligne_erreur_lexicale = numero_ligne;

        snprintf(message_erreur_lexicale, sizeof(message_erreur_lexicale),
                 "%s : %s", categorie, lexeme);
    }
}

int comparer_mot_cle(const char *mot)
{
    char copie[100];
    int i;

    for (i = 0; mot[i] != '\0' && i < 99; i++)
        copie[i] = toupper((unsigned char)mot[i]);

    copie[i] = '\0';

    if (strcmp(copie, "ALGORITHME") == 0) return ALGORITHME;
    if (strcmp(copie, "VARIABLES") == 0) return VARIABLES;
    if (strcmp(copie, "DEBUT") == 0) return DEBUT;
    if (strcmp(copie, "FIN") == 0) return FIN;
    if (strcmp(copie, "POUR") == 0) return POUR;
    if (strcmp(copie, "JUSQUA") == 0) return JUSQUA;
    if (strcmp(copie, "PAS") == 0) return PAS;
    if (strcmp(copie, "FAIRE") == 0) return FAIRE;
    if (strcmp(copie, "FINPOUR") == 0) return FINPOUR;
    if (strcmp(copie, "TANTQUE") == 0) return TANTQUE;
    if (strcmp(copie, "FINTANTQUE") == 0) return FINTANTQUE;
    if (strcmp(copie, "REPETER") == 0) return REPETER;
    if (strcmp(copie, "LIRE") == 0) return LIRE;
    if (strcmp(copie, "ECRIRE") == 0) return ECRIRE;
    if (strcmp(copie, "ENTIER") == 0) return ENTIER_TYPE;
    if (strcmp(copie, "REEL") == 0) return REEL_TYPE;
    if (strcmp(copie, "TABLEAU") == 0) return TABLEAU;
    if (strcmp(copie, "DIV") == 0) return DIV;
    if (strcmp(copie, "MOD") == 0) return MOD;
    if (strcmp(copie, "ET") == 0) return ET;
    if (strcmp(copie, "OU") == 0) return OU;
    if (strcmp(copie, "NON") == 0) return NON;
    if (strcmp(copie, "DE") == 0) return DE;
    if (strcmp(copie, "A") == 0) return A;

    return 0;
}
%}

%option noyywrap

LETTRE      [A-Za-z_]
CHIFFRE     [0-9]

IDENTIFIANT {LETTRE}({LETTRE}|{CHIFFRE})*
ENTIER      {CHIFFRE}+
REEL        {CHIFFRE}+"."{CHIFFRE}+

%%

{CHIFFRE}+{LETTRE}({LETTRE}|{CHIFFRE})* {
    signaler_erreur_lexicale("Identifiant invalide", yytext);
}

{CHIFFRE}+"."{LETTRE}({LETTRE}|{CHIFFRE})* {
    signaler_erreur_lexicale("Nombre reel invalide", yytext);
};


"<-"    { return AFFECTATION; }
"<="    { return INFERIEUR_EGAL; }
">="    { return SUPERIEUR_EGAL; }
"<>"    { return DIFFERENT; }
"<"     { return INFERIEUR; }
">"     { return SUPERIEUR; }
"="     { return EGAL; }

"+"     { return PLUS; }
"-"     { return MOINS; }
"*"     { return MULTIPLICATION; }
"/"     { return DIVISION; }

"("     { return PARENTHESE_OUVRANTE; }
")"     { return PARENTHESE_FERMANTE; }
"["     { return CROCHET_OUVRANT; }
"]"     { return CROCHET_FERMANT; }

","     { return VIRGULE; }
";"     { return POINT_VIRGULE; }
":"     { return DEUX_POINTS; }
".."    { return INTERVALLE; }

{CHIFFRE}+"."{CHIFFRE}+"."{CHIFFRE}+ {
    signaler_erreur_lexicale("Nombre reel invalide", yytext);
}

{REEL} {
    return REEL;
}



{ENTIER} {
    return ENTIER;
}

{IDENTIFIANT} {
    int token = comparer_mot_cle(yytext);

    if (token != 0)
        return token;
    else
        return IDENTIFIANT;
}

[ \t]+ {
    /* Ignorer les espaces et tabulations */
}

\n {
    numero_ligne++;
}

\r {
    /* Ignorer le retour chariot */
}

. {
    signaler_erreur_lexicale("Caractere interdit", yytext);
}
%%


