SELECT c.ville,
       ROUND(SUM(m.prix_base * ty.coefficient), 2) AS chiffre_affaires
FROM clients c
JOIN factures f        ON f.code_client = c.code_client
JOIN table_location tl ON f.num_facture = tl.num_facture
JOIN types_location ty ON tl.code_type = ty.code_type
JOIN mangas m          ON tl.num_manga = m.num_manga
GROUP BY c.ville
ORDER BY chiffre_affaires DESC;
