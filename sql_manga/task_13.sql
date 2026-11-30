SELECT c.ville,
       SUM(CASE WHEN gm.signification = 'Aventure' THEN 1 ELSE 0 END) AS Aventure,
       SUM(CASE WHEN gm.signification = 'Fantasy'  THEN 1 ELSE 0 END) AS Fantasy,
       SUM(CASE WHEN gm.signification = 'Horreur'  THEN 1 ELSE 0 END) AS Horreur,
       SUM(CASE WHEN gm.signification = 'Shōnen'   THEN 1 ELSE 0 END) AS `Shōnen`
FROM table_location tl
JOIN factures f      ON tl.num_facture = f.num_facture
JOIN clients c       ON f.code_client = c.code_client
JOIN mangas m        ON tl.num_manga = m.num_manga
JOIN genres_manga gm ON m.code_genre = gm.code_genre
GROUP BY c.ville
ORDER BY c.ville;
