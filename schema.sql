DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest;
USE skillnest;


CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description_ TEXT,
    date_creation DATE NOT NULL DEFAULT (CURRENT_DATE)
);


CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(150) NOT NULL,
    description_courte TEXT NOT NULL,
    formateur VARCHAR(100) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duree_heures DECIMAL(5,2) NOT NULL CHECK (duree_heures > 0),
    prix DECIMAL(10,2) NOT NULL DEFAULT 0.00 CHECK (prix >= 0),
    note DECIMAL(2,1) DEFAULT NULL CHECK (note >= 0 AND note <= 5),
    nbr_inscrits INT NOT NULL DEFAULT 0 CHECK (nbr_inscrits >= 0),
    etat ENUM('publie', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_publication DATE DEFAULT NULL,
    categorie_id INT NOT NULL,
    CONSTRAINT fk_course_category
        FOREIGN KEY (categorie_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);