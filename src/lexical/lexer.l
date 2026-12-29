%{
#include <stdio.h>
#include <stdlib.h>
%}

%option noyywrap

LETTRE      [A-Za-z_]
CHIFFRE     [0-9]

IDENTIFIANT {LETTRE}({LETTRE}|{CHIFFRE})*
ENTIER      {CHIFFRE}+
REEL        {CHIFFRE}+"."{CHIFFRE}+

%%

{IDENTIFIANT}   { printf("IDENTIFIANT : %s\n", yytext); }
{REEL}          { printf("REEL : %s\n", yytext); }
{ENTIER}        { printf("ENTIER : %s\n", yytext); }

[ \t\r\n]+      { /* Ignorer les espaces */ }

.               { printf("CARACTERE INCONNU : %s\n", yytext); }

%%

int main(void)
{
    yylex();
    return 0;
}