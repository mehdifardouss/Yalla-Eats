

------------------------------------------------- SOUS-REQUETES DANS WHERE
--Utiliser AVG dans une sous-requete

SELECT * FROM plats
WHERE prix > (
    SELECT AVG(prix)
    FROM plats
);

--Utiliser IN dans une sous-requete

SELECT * FROM plats
WHERE restaurant_id IN (
    SELECT id
    FROM restaurants
    WHERE type_cuisine = 'marocaine'
);

--Utiliser MAX() dans une sous-requete
SELECT * FROM plats
WHERE prix = (
    SELECT MAX(prix)
    FROM plats
);

--
------------------------------- SOUS-REQUETES DANS FROM

--Compter les plats par restaurant

SELECT *
FROM (
    SELECT restaurant_id,COUNT(*) AS nombre_plats FROM plats
    GROUP BY restaurant_id
) AS statistiques
WHERE statistiques.nombre_plats > 5;

-- Calculer le prix moyen par restaurant

SELECT *
FROM ( SELECT restaurant_id, AVG(prix) AS prix_moyen FROM plats
    GROUP BY restaurant_id
) AS statistiques
WHERE statistiques.prix_moyen > 30;

--  Calculer le total des commandes par restaurant

SELECT *
FROM (SELECT restaurant_id, SUM(nombre_commandes) AS total_commandes FROM plats
    GROUP BY restaurant_id
) AS statistiques
WHERE statistiques.total_commandes > 100;

-------------------------------------------------------Les sous-requêtes corrélées


--afficher les plats dont le prix est supérieur à la moyenne des prix des plats de leur propre restaurant.


SELECT * FROM plats AS p
WHERE p.prix > (
    SELECT AVG(p2.prix)
    FROM plats AS p2
    WHERE p2.restaurant_id = p.restaurant_id
);

-- afficher les plats dont le nombre de commandes est supérieur à la moyenne des commandes des plats de leur propre restaurant.

    SELECT * FROM plats AS P
    WHERE p.nombre_commandes > (
        SELECT AVG(p2.nombre_commandes)
        FROM plats AS p2 
        WHERE p2.restaurant_id = p.restaurant_id
    );

    -- afficher les plats dont le prix est égal au prix maximum de leur restaurant.