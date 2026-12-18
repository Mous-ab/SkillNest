-- Jour3
USE skillnest;

-- categorie existante et select avant insert
SELECT id, nom FROM categories WHERE id = 1;


INSERT INTO courses (titre, description, formateur, niveau, langue, duree, prix, note, inscrits, etat, publie_le, categorie_id) VALUES
('TypeScript pour debutants', 'Typage statique en JavaScript', 'Amine Benali', 'debutant', 'fr', 18, 150.00, NULL, 0, 'brouillon', NULL, 1);

-- Verification
SELECT id, titre, etat, categorie_id FROM courses WHERE titre = 'TypeScript pour debutants';

-- Avant Update
SELECT id, titre, etat, publie_le FROM courses WHERE titre = 'TypeScript pour debutants';

UPDATE courses
SET etat = 'publie',
    publie_le = CURDATE()
WHERE titre = 'TypeScript pour debutants';

-- Verification après update
SELECT id, titre, etat, publie_le FROM courses WHERE titre = 'TypeScript pour debutants';

-- SELECT avant UPDATE
SELECT id, titre, inscrits FROM courses WHERE  titre = 'JavaScript moderne ES6+';

UPDATE courses
SET inscrits = inscrits + 1
WHERE titre = 'JavaScript moderne ES6+';

-- Verification apres UPDATE
SELECT id, titre, inscrits FROM courses WHERE titre = 'JavaScript moderne ES6+';

-- SELECT avant UPDATE
SELECT id, titre, prix FROM courses
WHERE categorie_id = 4 AND prix > 0;

UPDATE courses
SET prix = ROUND(prix * 0.80, 2)
WHERE categorie_id = 4 AND prix > 0;

-- Verification apres UPDATE
SELECT id, titre, prix FROM courses
WHERE categorie_id = 4 AND prix > 0;

-- SELECT avant DELETE
SELECT id, titre, etat FROM courses WHERE id = 26;

DELETE FROM courses WHERE id = 26;

-- Verification apres DELETE : doit retourner 0 ligne
SELECT id, titre, etat FROM courses WHERE id = 26;


-- ============================================================
-- US : les 3 erreurs attendues (reproduites et expliquees)
-- Ces requetes sont en COMMENTAIRE : elles ne s'executent pas
-- dans le script, mais on a verifie le message en interactif.
-- ============================================================

-- ------------------------------------------------------------
-- ERREUR 1 : supprimer une categorie qui contient des cours
-- Message obtenu : ERROR 1451 (23000): Cannot delete or update
--   a parent row: a foreign key constraint fails
--   (`skillnest`.`courses`, CONSTRAINT `fk_courses_categorie`
--   FOREIGN KEY (`categorie_id`) REFERENCES `categories` (`id`)
--   ON DELETE RESTRICT ON UPDATE CASCADE)
-- Explication : ON DELETE RESTRICT empeche la suppression d'une
--   categorie tant qu'elle a des cours. MySQL protege le catalogue.
-- ------------------------------------------------------------
-- DELETE FROM categories WHERE id = 1;

-- ------------------------------------------------------------
-- ERREUR 2 : inserer un cours de 0 heure
-- Message obtenu : ERROR 3819 (HY000): Check constraint
--   'check_courses_duree' is violated.
-- Explication : CHECK (duree > 0) refuse une duree nulle ou negative.
-- ------------------------------------------------------------
-- INSERT INTO courses
-- (titre, description, formateur, niveau, langue, duree, categorie_id)
-- VALUES
-- ('Cours invalide', 'Duree nulle', 'Test', 'debutant', 'fr', 0, 1);

-- ------------------------------------------------------------
-- ERREUR 3 : inserer une categorie au nom deja pris
-- Message obtenu : ERROR 1062 (23000): Duplicate entry
--   'Développement Web' for key 'categories.nom'
-- Explication : UNIQUE(nom) interdit deux categories avec le meme nom.
-- ------------------------------------------------------------
-- INSERT INTO categories (nom, description) VALUES
-- ('Développement Web', 'Doublon de test');