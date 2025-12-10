CREATE DATABASE bibliotheque
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE bibliotheque;

CREATE TABLE auteur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL
);

CREATE TABLE ouvrage (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(255) NOT NULL,
    disponible BOOLEAN DEFAULT TRUE,
    auteur_id INT,
    FOREIGN KEY (auteur_id) REFERENCES auteur(id) ON DELETE CASCADE
);

CREATE TABLE abonne (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE
);

CREATE TABLE emprunt (
    ouvrage_id INT,
    abonne_id INT,
    date_debut DATE NOT NULL,
    date_fin DATE,
    PRIMARY KEY (ouvrage_id, abonne_id, date_debut),
    FOREIGN KEY (ouvrage_id) REFERENCES ouvrage(id),
    FOREIGN KEY (abonne_id) REFERENCES abonne(id),
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);
SET FOREIGN_KEY_CHECKS = 0;
SET FOREIGN_KEY_CHECKS = 1;

SELECT titre FROM ouvrage WHERE disponible = TRUE;

SELECT * FROM abonne WHERE email LIKE '%@gmail.com';

SELECT * FROM emprunt WHERE date_fin IS NULL;

SELECT a.nom, o.titre
FROM emprunt e
JOIN abonne a ON e.abonne_id = a.id
JOIN ouvrage o ON e.ouvrage_id = o.id;
SELECT abonne_id, COUNT(*) AS total
FROM emprunt
GROUP BY abonne_id;

SELECT au.nom, COUNT(ov.id) AS nb
FROM auteur au
LEFT JOIN ouvrage ov ON ov.auteur_id = au.id
GROUP BY au.id
ORDER BY nb DESC;

SELECT au.nom, COUNT(ov.id) AS nb
FROM auteur au
JOIN ouvrage ov ON ov.auteur_id = au.id
GROUP BY au.id
HAVING COUNT(ov.id) >= 3;
