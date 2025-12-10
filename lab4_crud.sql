USE bibliotheque;

INSERT INTO auteur (nom)
VALUES 
  ('Victor Hugo'),
  ('George Orwell'),
  ('Jane Austen');

ALTER TABLE abonne
ADD email VARCHAR(255);

SELECT id, nom FROM auteur WHERE nom='Victor Hugo';

ALTER TABLE ouvrage
ADD disponible BOOLEAN,
ADD auteur_id INT,
ADD CONSTRAINT fk_auteur FOREIGN KEY (auteur_id) REFERENCES auteur(id);


ALTER TABLE emprunt
ADD ouvrage_id INT,
ADD abonne_id INT,
ADD date_debut DATE,
ADD date_fin DATE ;
UPDATE emprunt SET date_fin = CURDATE() WHERE id = 1;
ALTER TABLE emprunt
ADD FOREIGN KEY (ouvrage_id) REFERENCES ouvrage(id),
ADD FOREIGN KEY (abonne_id) REFERENCES abonne(id);
DESCRIBE emprunt;
DESCRIBE ouvrage;
INSERT INTO ouvrage (titre, disponible, auteur_id)
VALUES 
  ('Les Misérables', TRUE, 1),
  ('1984', FALSE, 2),
  ('Pride and Prejudice', TRUE, 3);

INSERT INTO abonne (nom, email)
VALUES 
  ('Karim', 'karim@mail.com'),
  ('Lucie', 'lucie@mail.com');
DESCRIBE emprunt;
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut)
VALUES (2, 1, '2025-06-18');

UPDATE ouvrage SET disponible = FALSE WHERE titre = 'Les Misérables';
UPDATE abonne SET email = 'karim.new@mail.com' WHERE nom = 'Karim';
UPDATE emprunt SET date_fin = CURDATE() WHERE id = 1;
SET SQLSAFE_UPDATES = 0; 
DELETE FROM auteur WHERE nom = 'George Orwell'; SET SQL_SAFE_UPDATES = 1;
DELETE FROM ouvrage WHERE id = 2;
SET SQL_SAFE_UPDATES = 0; 
DELETE FROM abonne WHERE nom = 'Lucie'; SET SQL_SAFE_UPDATES = 1;
START TRANSACTION;
INSERT INTO abonne (nom, email) VALUES ('Samir', 'samir@mail.com'); 
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut) VALUES (3, LAST_INSERT_ID(), '2025-06-19');
COMMIT; 
ROLLBACK;