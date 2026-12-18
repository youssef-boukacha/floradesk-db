SELECT
    plante.nom AS nom_plante,
    categorie.nom AS nom_categorie
FROM plante
JOIN categorie
    ON plante.categorie_id = categorie.id
ORDER BY plante.nom ASC;

SELECT plante.nom FROM plante
 WHERE stock <=5;

 