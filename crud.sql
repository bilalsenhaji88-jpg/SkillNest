USE skillnest;

-- US 10
-- INSERT INTO courses (titre, description_courte, formateur, niveau, langue, duree_heures, prix, etat, categorie_id)
-- VALUES ('JavaScript Asynchrone et Fetch API', 'Maîtrisez les promesses et les appels API en JS.', 'Youssef Bennani', 'intermediaire', 'fr', 8.5, 140.00, 'brouillon', 1);
-- SELECT id, titre, etat, date_publication FROM courses WHERE id = 14;

-- UPDATE courses
-- SET etat = 'publie', date_publication = CURRENT_DATE
-- WHERE id = 14;


-- US 11



-- UPDATE courses
-- SET nbr_inscrits = nbr_inscrits + 1
-- WHERE id = 1;

-- SELECT id, titre, nbr_inscrits FROM courses WHERE id = 1;

-- US 12



-- UPDATE courses
-- SET prix = ROUND(prix * 0.80, 2)
-- WHERE categorie_id = 1;

-- SELECT id, titre, prix, categorie_id FROM courses WHERE categorie_id = 1;


-- -- US 13 

-- DELETE FROM courses
-- WHERE id = 26;

-- SELECT id, titre FROM courses WHERE id = 26;

