# Analyse lexicale

**Projet INF325 — Mini-compilateur**

## 1. Introduction

L'analyse lexicale est la première phase du processus de compilation.

Elle consiste à lire le code source caractère par caractère afin de le découper en unités lexicales appelées *lexèmes*, puis de les identifier à l'aide de catégories appelées *tokens*.

Dans notre projet, elle permettra de reconnaître les différents éléments de notre langage pseudo-code, notamment :

- Les mots-clés (`Algorithme`, `Variables`, `Début`, `Fin`, `Pour`, etc.).
- Les identifiants.
- Les nombres entiers et réels.
- Les opérateurs.
- Les délimiteurs.

L'analyseur lexical transmettra ensuite les tokens reconnus à l'analyseur syntaxique réalisé avec Bison.

## 2. Alphabet du langage

L'alphabet représente l'ensemble des caractères autorisés dans notre langage pseudo-code.

Il est constitué des catégories suivantes :

### 2.1 Lettres

- Lettres majuscules : `A-Z`
- Lettres minuscules : `a-z`

Les lettres servent à former les identifiants et les mots-clés.

Les lettres accentuées ne sont pas autorisées dans les identifiants. Elles sont toutefois autorisées dans les mots-clés qui en comportent explicitement, comme `Début`, `Répéter` et `Réel`.

### 2.2 Chiffres

- Chiffres décimaux : `0-9`

Ils permettent de former les nombres entiers et réels.

### 2.3 Caractères spéciaux

| Catégorie | Caractères |
|---|---|
| Soulignement | `_` |
| Point décimal | `.` |
| Opérateurs arithmétiques | `+`, `-`, `*`, `/` |
| Opérateurs de comparaison | `<`, `>`, `=` |
| Délimiteurs | `(`, `)`, `[`, `]` |
| Séparateurs | `,`, `;`, `:` |

Certains opérateurs sont constitués de plusieurs caractères, notamment `<-`, `<=`, `>=` et `<>`.

### 2.4 Caractères blancs

Les caractères blancs autorisés sont :

- L'espace.
- La tabulation.
- Le retour à la ligne.

Ils servent notamment à séparer les unités lexicales.

### 2.5 Représentation de l'alphabet

L'alphabet de notre langage peut être représenté par l'union des ensembles suivants :

```text
Σ = L ∪ C ∪ S ∪ B
```

Avec :

- (L) : ensemble des lettres.
- (C) : ensemble des chiffres.
- (S) : ensemble des caractères spéciaux.
- (B) : ensemble des caractères blancs.

**Remarque :** les commentaires ne font pas partie du langage. Les constructions `//` et `/* ... */` ne sont donc pas prévues.

### 2.6 Sensibilité à la casse

Le langage est insensible à la casse pour les mots-clés. Ceux-ci peuvent donc être écrits en majuscules, en minuscules ou avec une combinaison des deux.

Par exemple, `Algorithme`, `ALGORITHME` et `algorithme` représentent le même mot-clé.

Cette règle s'applique à l'ensemble des mots-clés du langage.

## 3. Lexèmes et tokens

### 3.1 Lexème

Un lexème est une suite de caractères qui constitue une unité dans le code source.

Exemple :

`T[i] <- 10`

Les lexèmes sont : `T`, `[`, `i`, `]`, `<-` et `10`.

### 3.2 Token

Un token est la catégorie attribuée à un lexème par l'analyseur lexical.

| Lexème | Token |
|---|---|
| `T` | IDENTIFIANT |
| `[` | CROCHET_OUVRANT |
| `i` | IDENTIFIANT |
| `]` | CROCHET_FERMANT |
| `<-` | AFFECTATION |
| `10` | ENTIER |

### 3.3 Différence entre lexème et token

- Le lexème est l'élément concret rencontré dans le code source.
- Le token représente sa catégorie lexicale.

Plusieurs lexèmes peuvent appartenir à une même catégorie de tokens.

### 3.4 Rôle dans notre compilateur

Flex lit le fichier source, reconnaît les lexèmes, leur associe des tokens et transmet ces derniers à Bison.

Certains tokens transportent également une valeur, comme le nom d'un identifiant ou la valeur d'un nombre.

## 4. Catégories de tokens

### 4.1 Mots-clés

Les mots-clés sont des mots réservés qui possèdent une signification particulière dans notre langage.

| Lexème | Token |
|---|---|
| `Algorithme` | ALGORITHME |
| `Variables` | VARIABLES |
| `Début` | DEBUT |
| `Fin` | FIN |
| `Pour` | POUR |
| `JusquA` | JUSQUA |
| `Pas` | PAS |
| `Faire` | FAIRE |
| `FinPour` | FINPOUR |
| `TantQue` | TANTQUE |
| `FinTantQue` | FINTANTQUE |
| `Répéter` | REPETER |
| `Lire` | LIRE |
| `Ecrire` | ECRIRE |
| `Entier` | ENTIER_TYPE |
| `Réel` | REEL_TYPE |
| `Tableau` | TABLEAU |
| `DIV` | DIV |
| `MOD` | MOD |
| `ET` | ET |
| `OU` | OU |
| `NON` | NON |

### 4.2 Identifiants

| Lexème | Token |
|---|---|
| `somme` | IDENTIFIANT |
| `T` | IDENTIFIANT |
| `indice_1` | IDENTIFIANT |
| `Matrice` | IDENTIFIANT |

### 4.3 Nombres

| Lexème | Token |
|---|---|
| `10` | ENTIER |
| `250` | ENTIER |
| `12.5` | REEL |
| `3.14` | REEL |

### 4.4 Opérateurs

| Lexème | Token |
|---|---|
| `+` | PLUS |
| `-` | MOINS |
| `*` | MULTIPLICATION |
| `/` | DIVISION |
| `<-` | AFFECTATION |
| `<` | INFERIEUR |
| `>` | SUPERIEUR |
| `<=` | INFERIEUR_EGAL |
| `>=` | SUPERIEUR_EGAL |
| `=` | EGAL |
| `<>` | DIFFERENT |

### 4.5 Délimiteurs et séparateurs

| Lexème | Token |
|---|---|
| `(` | PARENTHESE_OUVRANTE |
| `)` | PARENTHESE_FERMANTE |
| `[` | CROCHET_OUVRANT |
| `]` | CROCHET_FERMANT |
| `,` | VIRGULE |
| `;` | POINT_VIRGULE |
| `:` | DEUX_POINTS |
| `..` | INTERVALLE |

### 4.6 Caractères blancs

Les espaces et les tabulations sont ignorés par l'analyseur lexical.

Les retours à la ligne doivent être conservés ou signalés à l'analyseur syntaxique, car ils peuvent séparer deux instructions lorsque le point-virgule est absent.

## 5. Expressions régulières

Une expression régulière est une notation permettant de décrire la forme qu'un lexème doit respecter pour être reconnu par l'analyseur lexical.

### 5.1 Principaux symboles

| Symbole | Signification | Exemple |
|---|---|---|
| `[ ]` | Définit un ensemble de caractères | `[A-Z]` |
| `A-Z` | Lettres majuscules | `[A-Z]` |
| `a-z` | Lettres minuscules | `[a-z]` |
| `0-9` | Chiffres de 0 à 9 | `[0-9]` |
| `+` | Une ou plusieurs répétitions | `[0-9]+` |
| `*` | Zéro ou plusieurs répétitions | `[A-Z]*` |
| `.` | N'importe quel caractère sauf le retour à la ligne | `a.b` |
| `\.` | Le caractère point lui-même | `\.` |

### 5.2 Expressions régulières de notre langage

| Catégorie | Expression régulière | Exemples de lexèmes |
|---|---|---|
| Identifiant | `[A-Za-z_][A-Za-z0-9_]*` | `somme`, `T`, `indice_1` |
| Entier | `[0-9]+` | `10`, `250`, `0` |
| Réel | `[0-9]+\.[0-9]+` | `12.5`, `3.14` |

### 5.3 Rôle dans notre projet

Les expressions régulières permettent de décrire les formes des lexèmes que Flex devra reconnaître afin de produire les tokens destinés à Bison.

## 6. Expressions régulières des mots-clés

Les mots-clés sont des mots réservés du langage. Ils permettent d'identifier les différentes structures et instructions du pseudo-code.

| Lexème | Token associé |
|---|---|
| Algorithme | ALGORITHME |
| Variables | VARIABLES |
| Début | DEBUT |
| Fin | FIN |
| Pour | POUR |
| JusquA | JUSQUA |
| Pas | PAS |
| Faire | FAIRE |
| FinPour | FINPOUR |
| TantQue | TANTQUE |
| FinTantQue | FINTANTQUE |
| Répéter | REPETER |
| Lire | LIRE |
| Ecrire | ECRIRE |
| Entier | ENTIER_TYPE |
| Réel | REEL_TYPE |
| Tableau | TABLEAU |
| DIV | DIV |
| MOD | MOD |
| ET | ET |
| OU | OU |
| NON | NON |

## 7. Expressions régulières des opérateurs et délimiteurs

Les opérateurs et les délimiteurs sont des symboles utilisés dans le langage pour effectuer des opérations, comparer des valeurs et structurer les instructions.

### 7.1 Opérateurs

| Lexème | Token associé | Rôle |
|---|---|---|
| `+` | PLUS | Addition |
| `-` | MOINS | Soustraction |
| `*` | MULTIPLICATION | Multiplication |
| `/` | DIVISION | Division |
| `<-` | AFFECTATION | Affectation d'une valeur |
| `<` | INFERIEUR | Comparaison |
| `>` | SUPERIEUR | Comparaison |
| `<=` | INFERIEUR_EGAL | Comparaison |
| `>=` | SUPERIEUR_EGAL | Comparaison |
| `=` | EGAL | Égalité |
| `<>` | DIFFERENT | Différence |

### 7.2 Délimiteurs et séparateurs

| Lexème | Token associé | Rôle |
|---|---|---|
| `(` | PARENTHESE_OUVRANTE | Début d'un regroupement ou d'un appel |
| `)` | PARENTHESE_FERMANTE | Fin d'un regroupement ou d'un appel |
| `[` | CROCHET_OUVRANT | Début des dimensions ou d'un accès au tableau |
| `]` | CROCHET_FERMANT | Fin des dimensions ou d'un accès au tableau |
| `,` | VIRGULE | Séparation des éléments |
| `;` | POINT_VIRGULE | Séparation des instructions |
| `:` | DEUX_POINTS | Séparation du nom et du type |
| `..` | INTERVALLE | Définition des bornes d'un tableau |

### 7.3 Importance pour l'analyse lexicale

Flex doit reconnaître chaque symbole et lui associer le token correspondant.

Par exemple, dans l'expression `T : Tableau[1..5] de Entier`, l'analyseur lexical doit distinguer les crochets, les deux-points et l'intervalle.

Ces tokens seront ensuite transmis à Bison pour l'analyse syntaxique.