SELECT m.titre, mk.prenom, mk.nom, gm.signification
FROM mangas m
JOIN mangakas mk    ON m.code_mangaka = mk.code_mangaka
JOIN genres_manga gm ON gm.code_genre = m.code_genre
WHERE gm.signification = 'Horreur'
ORDER BY m.titre ASC;
