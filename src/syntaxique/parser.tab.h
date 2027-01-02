/* A Bison parser, made by GNU Bison 3.8.2.  */

/* Bison interface for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2021 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* DO NOT RELY ON FEATURES THAT ARE NOT DOCUMENTED in the manual,
   especially those whose name start with YY_ or yy_.  They are
   private implementation details that can be changed or removed.  */

#ifndef YY_YY_PARSER_TAB_H_INCLUDED
# define YY_YY_PARSER_TAB_H_INCLUDED
/* Debug traces.  */
#ifndef YYDEBUG
# define YYDEBUG 0
#endif
#if YYDEBUG
extern int yydebug;
#endif

/* Token kinds.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
  enum yytokentype
  {
    YYEMPTY = -2,
    YYEOF = 0,                     /* "end of file"  */
    YYerror = 256,                 /* error  */
    YYUNDEF = 257,                 /* "invalid token"  */
    ALGORITHME = 258,              /* ALGORITHME  */
    VARIABLES = 259,               /* VARIABLES  */
    DEBUT = 260,                   /* DEBUT  */
    FIN = 261,                     /* FIN  */
    POUR = 262,                    /* POUR  */
    JUSQUA = 263,                  /* JUSQUA  */
    PAS = 264,                     /* PAS  */
    FAIRE = 265,                   /* FAIRE  */
    FINPOUR = 266,                 /* FINPOUR  */
    TANTQUE = 267,                 /* TANTQUE  */
    FINTANTQUE = 268,              /* FINTANTQUE  */
    REPETER = 269,                 /* REPETER  */
    LIRE = 270,                    /* LIRE  */
    ECRIRE = 271,                  /* ECRIRE  */
    TABLEAU = 272,                 /* TABLEAU  */
    DE = 273,                      /* DE  */
    A = 274,                       /* A  */
    ENTIER_TYPE = 275,             /* ENTIER_TYPE  */
    REEL_TYPE = 276,               /* REEL_TYPE  */
    IDENTIFIANT = 277,             /* IDENTIFIANT  */
    ENTIER = 278,                  /* ENTIER  */
    REEL = 279,                    /* REEL  */
    DIV = 280,                     /* DIV  */
    MOD = 281,                     /* MOD  */
    ET = 282,                      /* ET  */
    OU = 283,                      /* OU  */
    NON = 284,                     /* NON  */
    AFFECTATION = 285,             /* AFFECTATION  */
    INFERIEUR_EGAL = 286,          /* INFERIEUR_EGAL  */
    SUPERIEUR_EGAL = 287,          /* SUPERIEUR_EGAL  */
    DIFFERENT = 288,               /* DIFFERENT  */
    INFERIEUR = 289,               /* INFERIEUR  */
    SUPERIEUR = 290,               /* SUPERIEUR  */
    EGAL = 291,                    /* EGAL  */
    PLUS = 292,                    /* PLUS  */
    MOINS = 293,                   /* MOINS  */
    MULTIPLICATION = 294,          /* MULTIPLICATION  */
    DIVISION = 295,                /* DIVISION  */
    PARENTHESE_OUVRANTE = 296,     /* PARENTHESE_OUVRANTE  */
    PARENTHESE_FERMANTE = 297,     /* PARENTHESE_FERMANTE  */
    CROCHET_OUVRANT = 298,         /* CROCHET_OUVRANT  */
    CROCHET_FERMANT = 299,         /* CROCHET_FERMANT  */
    VIRGULE = 300,                 /* VIRGULE  */
    POINT_VIRGULE = 301,           /* POINT_VIRGULE  */
    DEUX_POINTS = 302,             /* DEUX_POINTS  */
    INTERVALLE = 303               /* INTERVALLE  */
  };
  typedef enum yytokentype yytoken_kind_t;
#endif

/* Value type.  */
#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef int YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define YYSTYPE_IS_DECLARED 1
#endif


extern YYSTYPE yylval;


int yyparse (void);


#endif /* !YY_YY_PARSER_TAB_H_INCLUDED  */
