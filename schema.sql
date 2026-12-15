DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE skillnest;

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    cree_le DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    formateur VARCHAR(50) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr','ar','en') NOT NULL DEFAULT 'fr',
    duree INT NOT NULL,
    prix DECIMAL(8,2) NOT NULL DEFAULT 0,
    note DECIMAL(2,1) NULL,
    inscrits INT NOT NULL DEFAULT 0,
    etat ENUM('publie','brouillon') NOT NULL DEFAULT 'brouillon',
    publie_le DATE NULL
);

DESCRIBE categories;