# Spécification du langage pseudo-code
**Projet INF325 — Mini-compilateur**

**Version :** 1.0  
**Statut :** Règles définies

## 1. Présentation générale

Ce document définit les règles du langage pseudo-code que notre mini-compilateur doit analyser.

Le langage permet de décrire des algorithmes utilisant :
- Des variables de type entier et réel.
- Des tableaux à une ou plusieurs dimensions.
- Des opérations arithmétiques, logiques et de comparaison.
- Des instructions d'affectation, de lecture et d'écriture.
- Des structures répétitives, simples ou imbriquées.

L'objectif du compilateur est de vérifier la validité lexicale, syntaxique et sémantique des algorithmes écrits dans ce langage.

## 2. Structure générale d'un algorithme

Un algorithme respecte la structure suivante :

```text
Algorithme NomAlgorithme

Variables
    a : Entier
    T : Tableau[1..5] de Entier

Début
    a <- 10
Fin
```

Les éléments obligatoires sont :
- `Algorithme` : introduit l'algorithme.
- Le nom de l'algorithme : identifie le programme.
- `Variables` : introduit les déclarations.
- `Début` : marque le début des instructions.
- `Fin` : marque la fin de l'algorithme.

## 3. Identifiants

Un identifiant désigne le nom d'une variable, d'un tableau ou d'un algorithme.

Règle de formation :

```text
[A-Za-z_][A-Za-z0-9_]*
```

Exemples valides :
- `somme`
- `SommeTableau`
- `_total`
- `note_1`

Exemples invalides :
- `2notes`
- `ma-variable`
- `prix total`

Le langage est sensible à la casse : `Somme`, `somme` et `SOMME` représentent trois identifiants différents.

Les mots-clés réservés ne peuvent pas être utilisés comme identifiants.

## 4. Types de données

Le langage prend en charge deux types de données :

| Type | Description | Exemple |
|---|---|---|
| `Entier` | Nombre entier | 10 |
| `Réel` | Nombre décimal | 12.5 |

Les nombres entiers suivent la forme `[0-9]+`.

Les nombres réels suivent la forme `[0-9]+\.[0-9]+`.

Le signe négatif est un opérateur unaire et ne fait pas partie du nombre lui-même.

## 5. Déclaration des variables

### 5.1 Variables simples

Syntaxe :

```text
nomVariable : Type
```

Plusieurs variables de même type peuvent être déclarées sur une ligne :

```text
age, taille, poids : Entier
moyenne, note : Réel
```

### 5.2 Tableaux

Syntaxe :

```text
nomTableau : Tableau[borne_inf..borne_sup] de Type
```

Exemple :

```text
T : Tableau[1..5] de Entier
```

Plusieurs tableaux ayant les mêmes dimensions, bornes et type peuvent être déclarés ensemble :

```text
T, Tab : Tableau[1..5] de Entier
```

## 6. Tableaux multidimensionnels

Le langage prend en charge les tableaux à une ou plusieurs dimensions.

Exemples :

```text
T : Tableau[1..10] de Entier
M : Tableau[1..3, 1..4] de Réel
A : Tableau[1..2, 1..3, 1..4] de Entier
```

Les règles suivantes s'appliquent :
- L'indexation commence à 1.
- Le nombre d'indices doit correspondre au nombre de dimensions.
- Chaque indice doit être une expression entière.
- Chaque indice doit respecter les bornes déclarées.

Exemples d'accès :

```text
T[i]
M[i, j]
A[i, j, k]
```

Les expressions entières sont autorisées comme indices :

```text
T[i + 1]
T[2 * j]
M[i + 1, j - 1]
```

Les éléments des tableaux peuvent être utilisés dans les affectations et les expressions :

```text
T[i] <- 15
T[i] <- T[j]
T[i] <- T[j] + 2
M[i, j] <- T[k]
```

## 7. Opérateurs

### 7.1 Opérateurs arithmétiques

| Opérateur | Signification |
|---|---|
| `+` | Addition |
| `-` | Soustraction |
| `*` | Multiplication |
| `/` | Division |
| `DIV` | Division entière |
| `MOD` | Modulo |

`DIV` et `MOD` sont réservés aux opérandes entiers.

### 7.2 Opérateurs de comparaison

| Opérateur | Signification |
|---|---|
| `<` | Inférieur |
| `>` | Supérieur |
| `<=` | Inférieur ou égal |
| `>=` | Supérieur ou égal |
| `=` | Égal |
| `<>` | Différent |

### 7.3 Opérateurs logiques

| Opérateur | Signification |
|---|---|
| `ET` | ET logique |
| `OU` | OU logique |
| `NON` | Négation logique |

## 8. Instructions

### 8.1 Affectation

L'affectation utilise l'opérateur `<-`.

Exemples :

```text
a <- 10
somme <- a + 5
T[i] <- 20
```

### 8.2 Lecture

L'instruction `Lire` permet de recevoir une valeur.

```text
Lire(a)
Lire(T[i])
```

### 8.3 Écriture

L'instruction `Ecrire` permet d'afficher une valeur ou une expression.

```text
Ecrire(a)
Ecrire(somme + 10)
Ecrire(T[i])
```

## 9. Structures répétitives

### 9.1 Boucle Pour

Syntaxe :

```text
Pour variable <- valeur_initiale JusquA valeur_finale [Pas increment] Faire
    instructions
FinPour
```

Règles :
- La borne finale est incluse.
- Le pas par défaut est 1.
- Le pas peut être positif ou négatif.
- Le pas peut être une constante, une variable ou une expression entière.
- Le pas ne doit pas être nul.

Exemple :

```text
Pour i <- 1 JusquA 10 Faire
    Ecrire(i)
FinPour
```

### 9.2 Boucle TantQue

Syntaxe :

```text
TantQue condition Faire
    instructions
FinTantQue
```

La condition est évaluée avant chaque itération. Si elle est fausse dès le départ, le bloc n'est pas exécuté.

Exemple :

```text
TantQue i <= 10 Faire
    Ecrire(i)
    i <- i + 1
FinTantQue
```

### 9.3 Boucle Répéter

Syntaxe :

```text
Répéter
    instructions
JusquA condition
```

La condition est évaluée après l'exécution du bloc. Le bloc est donc exécuté au moins une fois.

Exemple :

```text
Répéter
    Lire(n)
JusquA n > 0
```

### 9.4 Boucles imbriquées

Les trois structures répétitives peuvent être imbriquées.

Exemple :

```text
Pour i <- 1 JusquA 3 Faire
    Pour j <- 1 JusquA 4 Faire
        Ecrire(M[i, j])
    FinPour
FinPour
```

## 10. Compatibilité des types

Les règles de compatibilité sont les suivantes :

- Une valeur entière peut être convertie implicitement en réel.
- Une valeur réelle ne peut pas être convertie implicitement en entier.
- Une opération entre un entier et un réel produit un réel.
- Une opération entre deux entiers produit généralement un entier, sauf la division `/`, qui produit un réel.
- `DIV` et `MOD` acceptent uniquement des opérandes entiers et produisent un entier.

Exemples :

| Expression | Type du résultat |
|---|---|
| `2 + 3` | Entier |
| `2 + 3.5` | Réel |
| `2.5 * 3.0` | Réel |
| `5 / 2` | Réel |
| `5 DIV 2` | Entier |
| `5 MOD 2` | Entier |

## 11. Séparateurs d'instructions

Le point-virgule `;` est facultatif lorsqu'une instruction occupe seule une ligne.

Exemple :

```text
a <- 10
b <- 20
```

Il est obligatoire pour séparer plusieurs instructions écrites sur une même ligne :

```text
a <- 10; b <- 20; Ecrire(a)
```

L'enchaînement de plusieurs instructions sans séparateur est invalide.

## 12. Sensibilité à la casse et mots-clés réservés

Le langage est sensible à la casse.

Les mots-clés doivent respecter exactement leur écriture définie :

```text
Algorithme
Variables
Début
Fin
Pour
JusquA
Pas
Faire
FinPour
TantQue
FinTantQue
Répéter
Lire
Ecrire
Entier
Réel
DIV
MOD
ET
OU
NON
```

Une écriture différente, telle que `pour` au lieu de `Pour`, n'est pas reconnue comme le même mot-clé.

## 13. Périmètre du langage

Le langage prend en charge les déclarations, les tableaux, les expressions et les structures répétitives.

Les structures conditionnelles telles que `Si ... Alors ... Sinon ... FinSi` sont volontairement exclues du périmètre de ce projet.

## 14. Points réservés à l'analyse syntaxique

Les éléments suivants seront définis plus précisément lors de l'analyse syntaxique :
- La priorité des opérateurs.
- L'associativité des opérateurs.
- L'utilisation des parenthèses dans les expressions.
- La grammaire formelle des instructions et des expressions.

Ces décisions seront intégrées à la grammaire utilisée par Bison.