SELECT gm.signification, ROUND(SUM(m.prix_base * ty.coefficient), 2) AS chiffre_affaires FROM genres_manga gm 
JOIN mangas m ON gm.code_genre = m.code_genre 
JOIN table_location tl ON m.num_manga = tl.num_manga
JOIN types_location ty ON tl.code_type = ty.code_type 
GROUP BY signification ORDER BY chiffre_affaires DESC ;
