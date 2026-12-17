# Racine 

## Présentation

Racine est un projet de site web autour de la cuisine végane. L'idée est de proposer un espace où l'on peut découvrir des recettes végétales, consulter leurs ingrédients et leurs étapes de préparation, mais aussi partager son avis sur les recettes proposées

Ce projet est réalisé dans le cadre de ma formation de **Développeur Web et Web Mobile à l'ADRAR**. Il me permet de mettre en pratique les différentes compétences acquises pendant la formation, notamment en développement front-end, back-end et en gestion de bases de données.

## Technologies

Pour développer Racine, j'utilise principalement :

- **HTML / CSS** pour la structure et le design des pages.
- **JavaScript** pour les interactions.
- **PHP** pour le fonctionnement côté serveur.
- **MySQL** pour stocker les données.
- **MySQL Workbench** pour gérer et organiser la base de données.
- **Docker** pour mettre en place l'environnement de développement.
- **Laragon** pour effectuer des tests en local.
- **Bootstrap** pourra être utilisé pour certains éléments de l'interface.

Le projet est développé en PHP natif, sans framework PHP. J'ai choisi d'organiser le code avec une architecture MVC afin de séparer les traitements, les données et l'affichage.

## Organisation des fichiers

Le projet est organisé de la manière suivante :

```text
Racine/
├── app/
│   ├── Controllers/
│   ├── Models/
│   ├── Views/
│   └── Helpers/
│
├── config/
├── database/
├── public/
│   ├── assets/
│   └── uploads/
│
├── routes/
├── docker/
│
├── docker-compose.yml
├── .gitignore
└── README.md
```

Les contrôleurs gèrent les différentes actions du site, les modèles s'occupent des données et les vues correspondent aux pages affichées à l'utilisateur.

## Fonctionnalités envisagées

Le site doit notamment permettre de :

- Parcourir les recettes disponibles.
- Consulter une recette et ses informations.
- Créer un compte et se connecter.
- Ajouter de nouvelles recettes.
- Modifier ses propres recettes.
- Gérer son profil.
- Ajouter des images aux recettes.

Ces fonctionnalités seront mises en place au fur et à mesure de l'avancement du projet.

## Installation

Pour récupérer le projet :

```bash
git clone URL_DU_DEPOT
cd Racine
```

Il faudra ensuite :

1. Installer et démarrer PHP et MySQL avec Laragon, ou configurer l'environnement avec Docker.
2. Créer une base de données nommée `racine`.
3. Importer le script SQL situé dans `database/racine.sql`.
4. Configurer les accès à la base de données dans le fichier `.env`.
5. Lancer le serveur web et accéder au projet depuis le navigateur.

Les informations de connexion à la base de données ne sont pas incluses dans le dépôt.

## Sécurité

Une attention particulière sera portée à la sécurité du site, notamment pour la gestion des comptes utilisateurs et des données envoyées par les formulaires.

Les principales mesures prévues sont l'utilisation de PDO et des requêtes préparées, le hachage des mots de passe, la validation des données et la sécurisation des fichiers envoyés.

## Avancement

Le projet est actuellement en cours de développement. Cette page sera mise à jour au fur et à mesure de l'ajout des fonctionnalités et de l'évolution du site.

## Auteur

**Maxance Surbier**

Projet réalisé dans le cadre de la formation Développeur Web et Web Mobile – ADRAR.