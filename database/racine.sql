-- Base de données : Racine

CREATE DATABASE IF NOT EXISTS racine CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE racine;

-- ---------------------------------------------------------
-- Tables sans clé étrangère
-- ---------------------------------------------------------

CREATE TABLE Role (
    Id_Role INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Categorie (
    Id_Categorie INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- Utilisateur (possède un rôle)
-- ---------------------------------------------------------

CREATE TABLE Utilisateur (
    Id_Utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    date_inscription DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Id_Role INT NOT NULL,
    CONSTRAINT fk_utilisateur_role
        FOREIGN KEY (Id_Role) REFERENCES Role(Id_Role)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- Recette (publiée par un utilisateur, contenue dans une catégorie)
-- ---------------------------------------------------------

CREATE TABLE Recette (
    Id_Recette INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(255) NOT NULL,
    description TEXT,
    temps_cuisson INT NOT NULL DEFAULT 0,        -- en minutes
    nombre_portions INT NOT NULL DEFAULT 1,
    temps_preparation INT NOT NULL DEFAULT 0,    -- en minutes
    ingredients TEXT NOT NULL,
    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Id_Categorie INT NOT NULL,
    Id_Utilisateur INT NOT NULL,
    CONSTRAINT fk_recette_categorie
        FOREIGN KEY (Id_Categorie) REFERENCES Categorie(Id_Categorie)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_recette_utilisateur
        FOREIGN KEY (Id_Utilisateur) REFERENCES Utilisateur(Id_Utilisateur)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- Note (écrite par un utilisateur, donnée à une recette)
-- ---------------------------------------------------------

CREATE TABLE note (
    Id_note INT AUTO_INCREMENT PRIMARY KEY,
    valeur TINYINT NOT NULL,
    Id_Utilisateur INT NOT NULL,
    Id_Recette INT NOT NULL,
    CONSTRAINT chk_note_valeur CHECK (valeur BETWEEN 0 AND 5),
    -- un utilisateur ne note une recette qu'une seule fois
    CONSTRAINT uq_note_utilisateur_recette UNIQUE (Id_Utilisateur, Id_Recette),
    CONSTRAINT fk_note_utilisateur
        FOREIGN KEY (Id_Utilisateur) REFERENCES Utilisateur(Id_Utilisateur)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_note_recette
        FOREIGN KEY (Id_Recette) REFERENCES Recette(Id_Recette)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- Commentaire (écrit par un utilisateur, reçu par une recette)
-- ---------------------------------------------------------

CREATE TABLE commentaire (
    Id_commentaire INT AUTO_INCREMENT PRIMARY KEY,
    contenu TEXT NOT NULL,
    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Id_Utilisateur INT NOT NULL,
    Id_Recette INT NOT NULL,
    CONSTRAINT fk_commentaire_utilisateur
        FOREIGN KEY (Id_Utilisateur) REFERENCES Utilisateur(Id_Utilisateur)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_commentaire_recette
        FOREIGN KEY (Id_Recette) REFERENCES Recette(Id_Recette)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------
-- Données de départ
-- ---------------------------------------------------------

INSERT INTO Role (libelle) VALUES ('admin'), ('membre');

INSERT INTO Categorie (nom) VALUES ('Entrée'), ('Plat'), ('Dessert'), ('Boisson');