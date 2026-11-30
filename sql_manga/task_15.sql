SELECT gm.signification, ty.libelle, COUNT(*) AS nombre_location
FROM genres_manga gm
JOIN mangas m          ON gm.code_genre = m.code_genre
JOIN table_location tl ON m.num_manga = tl.num_manga
JOIN types_location ty ON tl.code_type = ty.code_type
GROUP BY gm.signification, ty.libelle
ORDER BY gm.signification, ty.libelle;
