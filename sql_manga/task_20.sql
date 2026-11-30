SELECT tl.code_type, COUNT(*) AS nb_utilisations
FROM table_location tl
JOIN types_location ty ON tl.code_type = ty.code_type
WHERE ty.libelle = 'Retard régularisé'
GROUP BY tl.code_type;
