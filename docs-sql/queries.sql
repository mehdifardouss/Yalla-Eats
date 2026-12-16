



-- Niveau 1 — Lire
-- [ ] Afficher tous les plats.

 SELECT * FROM plats;

-- [ ] Afficher le nom et le prix des plats.

SELECT nom, prix FROM plats;

-- [ ] Afficher les restaurants et leur type de cuisine.

SELECT nom, type_cuisine FROM restaurants;

-- [ ] Afficher les catégories sans doublons.

SELECT DISTINCT categorie FROM plats;





-- Niveau 2 — Filtrer

-- [ ] Afficher les desserts.
SELECT * FROM plats
WHERE categorie = 'Dessert';

-- [ ] Afficher les plats du restaurant n°2.
SELECT * FROM plats
WHERE restaurant_id  = 2;

-- [ ] Afficher les plats nécessitant plus de 45 minutes.
SELECT * FROM plats
WHERE temps_preparation > 45;


-- [ ] Afficher les plats entre 30 et 80 DH.
SELECT * FROM plats
WHERE  temps_preparation >= 30
AND temps_preparation <= 80;
    -- on peut aussi etuliser 
WHERE temps_preparation BETWEEN 30 AND 80;

-- [ ] Rechercher les plats contenant « poulet » dans leur nom.

SELECT *
FROM plats
WHERE nom ILIKE  '%poulet%';
-- pour le debut on etulise 
WHERE nom ILIKE  'poulet%';
-- pour le debu on etulise 
WHERE nom ILIKE  '%poulet';

-- [ ] Afficher les Tajines, Couscous et Pastillas en une requête.
SELECT *
FROM plats
WHERE categorie = 'Tajine'
OR categorie = 'Couscous'
OR categorie = 'Pastilla';
  -- on peut aussi etuliser 
WHERE categorie IN ('Tajine', 'Couscous', 'Pastilla');


-- [ ] Afficher les restaurants fermés de type healthy.
SELECT * FROM restaurants 
WHERE type_cuisine = 'healthy'
AND ouvert = FALSE


-- Niveau 3 — Trier et limiter

-- [ ] Trier les plats du plus récent au plus ancien.
SELECT * FROM plats ORDER BY date_ajout DESC;

-- [ ] Afficher le Top 5 des plats les plus commandés.
SELECT * FROM plats  ORDER BY nombre_commandes DESC LIMIT 5 ;

-- [ ] Afficher les 3 plats les moins chers.
SELECT * FROM plats  ORDER BY prix ASC LIMIT 3 ;

-- [ ] Trier par catégorie, puis par nom.
SELECT * FROM plats ORDER BY categorie ASC, nom ASC;

-- [ ] Afficher les 10 derniers plats ajoutés.
SELECT * FROM plats ORDER BY date_ajout DESX  LIMIT 10;


-- Niveau 4 — Calculer

-- [ ] Compter le nombre total de plats.
SELECT COUNT(*)AS totale_plats FROM plats; 
-- [ ] Calculer le prix moyen avec 2 décimales.
SELECT ROUND(AVG(prix),2) AS moyenne_prix FROM plats;

-- [ ] Afficher le prix minimum et maximum.
SELECT MIN(prix) AS min_prix FROM plats;
SELECT MAX(prix) AS max_prix FROM plats;
-- [ ] Calculer le nombre total de commandes.
SELECT SUM(nombre_commandes) AS totale_commandes FROM plats; 

-- [ ] Calculer le temps total de préparation en heures.
SELECT SUM(temps_preparation) / 60.0 AS somme_temps FROM plats;

-- [ ] Compter les plats du restaurant n°1.
SELECT COUNT(*) FROM plats
WHERE restaurant_id = 1; 
