USE skillnest;

SELECT * FROM courses;

SELECT titre, formateur, prix FROM courses;

-- 1. Cours publies
SELECT titre, formateur, prix, etat
FROM courses
WHERE etat = 'publie';

-- 2. Cours gratuits
SELECT titre, formateur, prix
FROM courses
WHERE prix = 0;

-- 3. Cours debutant en francais
SELECT titre, formateur, niveau, langue
FROM courses
WHERE niveau = 'debutant' AND langue = 'fr';

-- 1. Cours entre 100 et 300 DH
SELECT titre, formateur, prix
FROM courses
WHERE prix BETWEEN 100 AND 300;

-- 2. Titre contient JavaScript
SELECT titre, formateur, prix
FROM courses
WHERE titre LIKE '%JavaScript%';

-- 3. Cours en arabe ou en anglais
SELECT titre, formateur, langue
FROM courses
WHERE langue IN ('ar', 'en');

-- 1. Cours du plus recent au plus ancien (publies uniquement)
SELECT titre, publie_le
FROM courses
WHERE publie_le IS NOT NULL
ORDER BY publie_le DESC;

-- 2. Top 5 des mieux notes
SELECT titre, note
FROM courses
WHERE note IS NOT NULL
ORDER BY note DESC LIMIT 5;

-- 1. Liste des formateurs sans doublon
SELECT DISTINCT formateur FROM courses;

-- 2. Cours sans note
SELECT titre, formateur, note
FROM courses
WHERE note IS NULL;

-- ========
-- GROUP BY, HAVING
-- ========

-- 6) Nombre de cours par niveau
SELECT niveau, COUNT(*) AS nb_cours
FROM courses
GROUP BY niveau;

-- 7) Inscrits par formateur (du plus au moins suivi)
SELECT formateur, SUM(inscrits) AS total_inscrits
FROM courses
GROUP BY formateur
ORDER BY total_inscrits DESC;

-- 8) Formateurs ayant publie au moins 3 cours
SELECT formateur, COUNT(*) AS nb_cours_publies
FROM courses
WHERE etat = 'publie'
GROUP BY formateur
HAVING COUNT(*) >= 3;