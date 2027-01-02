# Mini-compilateur – INF325

## Présentation du projet

Ce projet est réalisé dans le cadre du cours **INF325 – Langages formels et compilation**.

Il consiste à concevoir et à développer un mini-compilateur en langage C capable d'analyser des algorithmes écrits en pseudo-code.

Le projet porte principalement sur la manipulation des **tableaux à une dimension** et l'utilisation des **structures répétitives (boucles)**.

## Objectifs

Notre mini-compilateur devra permettre de :

- Reconnaître les éléments lexicaux du pseudo-code.
- Vérifier la structure syntaxique des algorithmes.
- Effectuer des vérifications sémantiques.
- Détecter et signaler les erreurs.
- Indiquer si un algorithme respecte les règles définies pour notre langage.

## Technologies utilisées

- **C** : développement des composants du compilateur.
- **Flex** : génération de l'analyseur lexical.
- **Bison** : génération de l'analyseur syntaxique.
- **Makefile** : automatisation de la compilation.
- **Git et GitHub** : gestion des versions et collaboration.

## Architecture du projet

```text
mini-compilateur/
│
├── recherches/
│   ├── regles-langage/
│   └── analyse-lexicale/
│
├── src/
│   ├── lexical/
│   ├── syntaxique/
│   └── semantique/
│
├── tests/
│   ├── valides/
│   └── invalides/
│
├── docs/
│
├── Makefile
├── .gitignore
└── README.md
```

### Rôle des principaux dossiers

| Dossier | Rôle |
|---|---|
| `recherches/` | Recherches et documentation théorique. |
| `src/lexical/` | Analyse lexicale avec Flex. |
| `src/syntaxique/` | Analyse syntaxique avec Bison. |
| `src/semantique/` | Vérifications sémantiques en C. |
| `tests/` | Fichiers utilisés pour tester le compilateur. |
| `docs/` | Documentation générale du projet. |

## Méthodologie de travail

Le développement se fera progressivement :

1. Définition des règles du langage.
2. Analyse lexicale.
3. Analyse syntaxique.
4. Analyse sémantique.
5. Intégration et tests du mini-compilateur.

Chaque étape sera étudiée, réalisée et testée avant de passer à la suivante.

## Collaboration

Le projet est développé en équipe à l'aide de Git et GitHub.

- Chaque membre travaille sur une branche dédiée.
- Les modifications sont proposées via des Pull Requests.
- Les contributions sont examinées avant leur intégration dans `main`.
- La branche `main` contient la version validée du projet.

## Membres du groupe

*La liste des membres sera ajoutée après leur intégration au dépôt.*

## Statut du projet

**En cours de développement.**

# Compilation et exécution de l'analyseur lexical

## 1. Générer le fichier C avec Flex

Depuis la racine du projet :

```bash
flex src/lexical/lexer.l
```

Cette commande génère le fichier `lex.yy.c`.

## 2. Compiler le fichier C

```bash
gcc lex.yy.c -o lexer
```

Cette commande produit l'exécutable `lexer`.

## 3. Exécuter l'analyseur lexical

```bash
./lexer
```

L'analyseur attend maintenant une entrée au clavier.

## 4. Terminer la saisie

Appuyer sur `Ctrl + D` pour signaler la fin de l'entrée.

## 5. Résumé des fichiers générés

| Fichier | Rôle |
|---|---|
| `lexer.l` | Code source Flex |
| `lex.yy.c` | Code C généré par Flex |
| `lexer` | Programme exécutable |
