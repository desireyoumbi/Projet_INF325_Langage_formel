
%{
#include <stdio.h>
#include <stdlib.h>

extern FILE *yyin;
extern int numero_ligne;
extern int erreur_lexicale;
extern int ligne_erreur_lexicale;
extern char message_erreur_lexicale[256];

int yylex(void);
void yyrestart(FILE *fichier);

int erreur_syntaxique = 0;
int ligne_erreur_syntaxique = 0;
char message_erreur_syntaxique[256] = "";

void yyerror(const char *s);
%}

%token ALGORITHME VARIABLES DEBUT FIN
%token POUR JUSQUA PAS FAIRE FINPOUR
%token TANTQUE FINTANTQUE REPETER
%token LIRE ECRIRE
%token TABLEAU DE A
%token ENTIER_TYPE REEL_TYPE
%token IDENTIFIANT ENTIER REEL
%token DIV MOD ET OU NON
%token AFFECTATION
%token INFERIEUR_EGAL SUPERIEUR_EGAL DIFFERENT
%token INFERIEUR SUPERIEUR EGAL
%token PLUS MOINS MULTIPLICATION DIVISION
%token PARENTHESE_OUVRANTE PARENTHESE_FERMANTE
%token CROCHET_OUVRANT CROCHET_FERMANT
%token VIRGULE POINT_VIRGULE DEUX_POINTS INTERVALLE

/* Priorité des opérateurs logiques */
%left OU
%left ET
%precedence NON

%%

programme:
    ALGORITHME IDENTIFIANT
    declarations
    DEBUT
    instructions
    FIN
    ;

declarations:
    VARIABLES liste_declarations
    | %empty
    ;

liste_declarations:
    declaration
    | liste_declarations declaration
    ;

declaration:
    liste_identifiants DEUX_POINTS type POINT_VIRGULE
    ;

liste_identifiants:
    IDENTIFIANT
    | liste_identifiants VIRGULE IDENTIFIANT
    ;

type:
    type_simple
    | TABLEAU CROCHET_OUVRANT liste_dimensions CROCHET_FERMANT DE type_simple
    ;

liste_dimensions:
    ENTIER
    | liste_dimensions VIRGULE ENTIER
    ;

type_simple:
    ENTIER_TYPE
    | REEL_TYPE
    ;

instructions:
    %empty
    | instructions instruction
    ;

instruction:
    IDENTIFIANT AFFECTATION expression POINT_VIRGULE

    | IDENTIFIANT CROCHET_OUVRANT liste_indices CROCHET_FERMANT
      AFFECTATION expression POINT_VIRGULE

    | POUR IDENTIFIANT AFFECTATION expression
      JUSQUA expression pas_optionnel
      FAIRE instructions FINPOUR POINT_VIRGULE

    | TANTQUE condition FAIRE instructions FINTANTQUE POINT_VIRGULE

    | REPETER instructions JUSQUA condition POINT_VIRGULE

    | LIRE PARENTHESE_OUVRANTE liste_variables PARENTHESE_FERMANTE
      POINT_VIRGULE

    | ECRIRE PARENTHESE_OUVRANTE liste_expressions PARENTHESE_FERMANTE
      POINT_VIRGULE
    ;

/* Pas facultatif dans une boucle Pour */
pas_optionnel:
    PAS expression
    | %empty
    ;

/* Une lecture doit cibler une variable ou une case de tableau */
liste_variables:
    variable
    | liste_variables VIRGULE variable
    ;

variable:
    IDENTIFIANT
    | IDENTIFIANT CROCHET_OUVRANT liste_indices CROCHET_FERMANT
    ;

expression:
    expression PLUS terme
    | expression MOINS terme
    | terme
    ;

condition:
    condition OU condition
    | condition ET condition
    | NON condition
    | expression operateur_comparaison expression
    ;

operateur_comparaison:
    INFERIEUR
    | SUPERIEUR
    | INFERIEUR_EGAL
    | SUPERIEUR_EGAL
    | EGAL
    | DIFFERENT
    ;

liste_expressions:
    expression
    | liste_expressions VIRGULE expression
    ;

terme:
    terme MULTIPLICATION facteur
    | terme DIVISION facteur
    | terme DIV facteur
    | terme MOD facteur
    | facteur
    ;

facteur:
    ENTIER
    | REEL
    | IDENTIFIANT
    | IDENTIFIANT CROCHET_OUVRANT liste_indices CROCHET_FERMANT
    | PARENTHESE_OUVRANTE expression PARENTHESE_FERMANTE
    ;

liste_indices:
    expression
    | liste_indices VIRGULE expression
    ;

%%

void yyerror(const char *s)
{
    if (!erreur_syntaxique)
    {
        erreur_syntaxique = 1;
        ligne_erreur_syntaxique = numero_ligne;
        snprintf(message_erreur_syntaxique,
                 sizeof(message_erreur_syntaxique),
                 "%s", s);
    }
}

int main(void)
{
    FILE *fichier_temporaire;
    int caractere;

    fichier_temporaire = tmpfile();

    if (fichier_temporaire == NULL)
    {
        perror("Erreur lors de la creation du fichier temporaire");
        return EXIT_FAILURE;
    }

    /* Copier le programme saisi dans un fichier temporaire */
    while ((caractere = getchar()) != EOF)
    {
        fputc(caractere, fichier_temporaire);
    }

    rewind(fichier_temporaire);

    /* Première passe : analyse lexicale */
    yyrestart(fichier_temporaire);
    numero_ligne = 1;

    while (yylex() != 0)
    {
    }

    if (erreur_lexicale)
    {
        printf("Analyse lexicale : ECHEC\n");
        printf("Ligne %d : %s\n",
               ligne_erreur_lexicale,
               message_erreur_lexicale);
        printf("Analyse syntaxique : NON EFFECTUEE\n");
        printf("ALGORITHME INVALIDE\n");

        fclose(fichier_temporaire);
        return EXIT_FAILURE;
    }

    printf("Analyse lexicale : OK\n");

    /* Deuxième passe : analyse syntaxique */
    rewind(fichier_temporaire);
    yyrestart(fichier_temporaire);
    numero_ligne = 1;

    if (yyparse() == 0 && !erreur_syntaxique)
    {
        printf("Analyse syntaxique : OK\n");
        printf("ALGORITHME VALIDE\n");
    }
    else
    {
        printf("Analyse syntaxique : ECHEC\n");
        printf("Ligne %d : %s\n",
               ligne_erreur_syntaxique,
               message_erreur_syntaxique);
        printf("ALGORITHME INVALIDE\n");
    }

    fclose(fichier_temporaire);

    return erreur_syntaxique ? EXIT_FAILURE : EXIT_SUCCESS;
}
