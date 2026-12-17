# 🌱 Racine

**Racine** est un projet de développement web ayant pour objectif de créer une plateforme dédiée à la cuisine végétale et au partage de recettes véganes.

Le site permettra aux utilisateurs de découvrir des recettes, de consulter leurs ingrédients et leurs étapes de préparation, ainsi que de partager leurs propres créations.

Ce projet est réalisé dans le cadre de ma formation **Développeur Web et Web Mobile (DWWM)**.

---

## 📋 Présentation du projet

L'objectif de Racine est de proposer une plateforme simple, accessible et agréable à utiliser, mettant en valeur la cuisine végétale.

### Fonctionnalités prévues

- Consultation des recettes.
- Affichage détaillé d'une recette.
- Création d'un compte utilisateur.
- Connexion et déconnexion.
- Ajout et modification de recettes.
- Gestion du profil utilisateur.
- Ajout d'images aux recettes.
- Interface responsive adaptée aux mobiles, tablettes et ordinateurs.

*Les fonctionnalités seront développées progressivement.*

---

## 🛠️ Technologies utilisées

| Technologie | Utilisation |
|---|---|
| HTML5 | Structure des pages |
| CSS3 | Mise en forme et responsive design |
| JavaScript | Interactions côté client |
| PHP 8 | Développement côté serveur |
| MySQL | Gestion de la base de données |
| MySQL Workbench | Modélisation et administration de la BDD |
| Bootstrap (facultatif) | Composants et mise en page |
| Docker | Environnement de développement |
| Laragon | Tests en environnement local |
| Git / GitHub | Gestion des versions |

**Architecture :** MVC (Modèle - Vue - Contrôleur), développée en PHP natif, sans framework PHP.

---

## 📁 Architecture du projet

```text
Racine/
│
├── app/
│   ├── Controllers/   # Gestion des requêtes et actions
│   ├── Models/        # Gestion des données et accès BDD
│   ├── Views/         # Interfaces utilisateur
│   └── Helpers/       # Fonctions réutilisables
│
├── config/            # Configuration de l'application
├── database/          # Scripts SQL
├── public/            # Point d'entrée et ressources publiques
│   ├── assets/        # CSS, JavaScript, images et polices
│   └── uploads/       # Images envoyées par les utilisateurs
│
├── routes/            # Gestion des routes
├── docker/            # Configuration Docker
│
├── docker-compose.yml
├── .gitignore
└── README.md
```

---

## ⚙️ Installation et configuration

### Prérequis

- PHP 8 ou supérieur.
- MySQL.
- Laragon ou Docker.
- MySQL Workbench (recommandé).
- Git.

### 1. Récupérer le projet

```bash
git clone URL_DU_DEPOT
cd Racine
```

### 2. Configurer la base de données

1. Démarrer le serveur MySQL.
2. Ouvrir MySQL Workbench.
3. Créer une base de données nommée `racine`.
4. Importer le fichier `database/racine.sql`.

### 3. Configurer la connexion

Créer un fichier `.env` à partir du modèle `.env.example`.

Renseigner les informations de connexion à la base de données :

```env
DB_HOST=localhost
DB_NAME=racine
DB_USER=root
DB_PASSWORD=
```

Adapter ces valeurs à votre environnement local.

### 4. Lancer le projet

Avec Laragon, placer le projet dans le répertoire `www`, démarrer Apache et MySQL, puis accéder au site depuis le navigateur.

Avec Docker, l'environnement sera lancé à partir du fichier `docker-compose.yml`, une fois sa configuration terminée.

---

## 🔐 Sécurité

La sécurité fait partie intégrante du développement de Racine.

Les mesures prévues comprennent notamment :

- Utilisation de PDO et de requêtes préparées.
- Hachage des mots de passe avec `password_hash()`.
- Vérification des mots de passe avec `password_verify()`.
- Validation et sécurisation des données reçues.
- Protection contre les injections SQL et les attaques XSS.
- Protection des formulaires contre les attaques CSRF.
- Vérification des fichiers envoyés par les utilisateurs.
- Protection des informations sensibles dans le fichier `.env`.

---

## 📱 Accessibilité et responsive design

L'interface sera conçue pour être utilisable sur différents supports.

Une attention particulière sera portée à :

- La lisibilité des contenus.
- La navigation au clavier.
- Le contraste des couleurs.
- La hiérarchie des informations.
- L'adaptation aux différentes tailles d'écran.

---

## 🚧 État du projet

Le projet est actuellement en phase de développement.

Les fonctionnalités et les éléments de l'architecture seront ajoutés progressivement.

---

## 👨‍💻 Auteur

Projet réalisé dans le cadre de la formation **Développeur Web et Web Mobile – ADRAR**.

**Nom :** Maxance Surbier

---
