USE skillnest;

-- les Categories

INSERT IGNORE INTO categories (nom, description) VALUES
('Développement Web', 'HTML, CSS, JavaScript, frameworks front et back'),
('Data', 'Analyse, base de données, Python, machine learning'),
('Design', 'UI, UX, graphisme, outils de maquette'),
('Marketing', 'SEO, réseaux sociaux, publicité en ligne'),
('Langues', 'Français, arabe, anglais'),
('Bureautique', 'Excel, Word, PowerPoint');


-- Les Cours

INSERT INTO courses (titre, description, formateur, niveau, langue, duree, prix, note, inscrits, etat, publie_le, categorie_id) VALUES

-- Web Developemment
('HTML5 et CSS3 pour débutants', 'Créer ses premières pages web', 'Amine Benali', 'debutant', 'fr', 20, 0, 4.5, 120, 'publie', '2026-01-15', 1),
('JavaScript moderne ES6+', 'Les bases solides de JavaScript', 'Amine Benali', 'intermediaire', 'fr', 35, 250.00, 4.8, 200, 'publie', '2026-02-10', 1),
('JavaScript avancé : async et API', 'Promesses, fetch, async/await', 'Amine Benali', 'avance', 'fr', 40, 350.00, 4.7, 80, 'publie', '2026-03-05', 1),
('React pour débutants', 'Composants et état', 'Sara El Idrissi', 'debutant', 'fr', 25, 200.00, NULL, 45, 'brouillon', NULL, 1),
('Node.js et Express', 'Construire une API REST', 'Sara El Idrissi', 'intermediaire', 'en', 30, 280.00, 4.6, 60, 'publie', '2026-04-20', 1),
('Développement Web en arabe', 'Initiation au web en arabe', 'Youssef Alami', 'debutant', 'ar', 15, 0, 4.2, 90, 'publie', '2026-05-01', 1),

-- Data (5 cours)
('Python pour la Data', 'Bases de Python appliquées à la data', 'Karim Tazi', 'debutant', 'fr', 30, 180.00, 4.4, 150, 'publie', '2026-01-25', 2),
('SQL : requêtes avancées', 'Jointures, sous-requêtes, index', 'Karim Tazi', 'intermediaire', 'fr', 25, 220.00, 4.9, 110, 'publie', '2026-02-18', 2),
('Machine Learning avec scikit-learn', 'Premiers modèles supervisés', 'Karim Tazi', 'avance', 'en', 45, 400.00, 4.5, 55, 'publie', '2026-03-15', 2),
('Pandas et visualisation', 'Manipuler et visualiser ses données', 'Nadia Berrada', 'intermediaire', 'fr', 20, 150.00, NULL, 30, 'brouillon', NULL, 2),
('Data Analysis en arabe', 'Analyse de données en arabe', 'Youssef Alami', 'debutant', 'ar', 18, 100.00, 4.0, 40, 'publie', '2026-04-10', 2),

-- Design (4 cours)
('UI Design avec Figma', 'Maquetter une interface', 'Nadia Berrada', 'debutant', 'fr', 15, 120.00, 4.3, 70, 'publie', '2026-01-30', 3),
('UX Research', 'Comprendre les utilisateurs', 'Nadia Berrada', 'intermediaire', 'fr', 20, 0, 4.6, 50, 'publie', '2026-02-25', 3),
('Photoshop pour débutants', 'Retouche et création graphique', 'Sara El Idrissi', 'debutant', 'fr', 12, 90.00, NULL, 25, 'brouillon', NULL, 3),
('Design System avancé', 'Construire un design system', 'Nadia Berrada', 'avance', 'en', 28, 320.00, 4.7, 35, 'publie', '2026-05-05', 3),

-- Marketing (4 cours)
('SEO pour débutants', 'Optimiser son site pour Google', 'Omar Chraibi', 'debutant', 'fr', 10, 0, 4.1, 130, 'publie', '2026-01-20', 4),
('Marketing sur les réseaux sociaux', 'Stratégie de contenu', 'Omar Chraibi', 'intermediaire', 'fr', 15, 130.00, 4.2, 85, 'publie', '2026-03-10', 4),
('Publicité en ligne (Google Ads)', 'Créer et optimiser des campagnes', 'Omar Chraibi', 'avance', 'fr', 20, 260.00, 4.4, 40, 'publie', '2026-04-15', 4),
('Digital Marketing en anglais', 'Marketing digital en anglais', 'Sara El Idrissi', 'intermediaire', 'en', 22, 200.00, NULL, 20, 'brouillon', NULL, 4),

-- Langues (3 cours)
('Français pour débutants', 'Bases du français', 'Fatima Zahra', 'debutant', 'fr', 30, 0, 4.5, 100, 'publie', '2026-02-01', 5),
('Arabe : lecture et écriture', 'Apprendre l\arabe pas à pas', 'Fatima Zahra', 'debutant', 'ar', 25, 80.00, 4.3, 60, 'publie', '2026-03-20', 5),
('Anglais des affaires', 'Business English', 'Fatima Zahra', 'avance', 'en', 35, 300.00, 4.8, 45, 'publie', '2026-05-15', 5),

-- Bureautique (3 cours)
('Excel : tableaux et formules', 'Les bases d\Excel', 'Hassan Moutaoukil', 'debutant', 'fr', 15, 100.00, 4.0, 95, 'publie', '2026-01-10', 6),
('Excel avancé : TCD et macros', 'Tableaux croisés dynamiques et VBA', 'Hassan Moutaoukil', 'avance', 'fr', 25, 250.00, 4.6, 40, 'publie', '2026-04-25', 6),
('PowerPoint professionnel', 'Présentations impactantes', 'Hassan Moutaoukil', 'intermediaire', 'fr', 12, 0, NULL, 15, 'brouillon', NULL, 6);

SELECT COUNT(*) AS nb_categories FROM categories;
SELECT COUNT(*) AS nb_courses FROM courses;