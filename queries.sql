USE skillnest;


--US:15


-- SELECT titre, formateur,prix FROM courses;





--US:16


-- SELECT * FROM courses WHERE etat = 'publie' AND prix = 0 AND niveau = 'debutant' AND langue = 'fr';





--US:17




-- SELECT *  FROM courses  WHERE prix BETWEEN 100 AND 300    AND titre LIKE '%JavaScript%' AND langue IN ('ar', 'fr');



--US:18

--  SELECT * FROM courses ORDER BY date_publication ASC LIMIT 5;


--US:19



-- SELECT * FROM courses WHERE note IS NULL;



--US:20
-- SELECT
--     COUNT(CASE WHEN etat = 'publie' THEN 1 END) AS cours_publies,
--     ROUND(AVG(CASE WHEN prix > 0 THEN prix END), 2) AS prix_moyen,
--     MAX(prix) AS prix_max,
--     MIN(prix) AS prix_min,
--     SUM(nbr_inscrits) AS total_inscrits,
--     SUM(prix * nbr_inscrits) AS chiffre_affaires
-- FROM courses;



--US:21











