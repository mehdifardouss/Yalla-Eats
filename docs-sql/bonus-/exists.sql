
-- ==========================================
-- DOSSIER : EXISTS ET NOT EXISTS
-- PROJET : YALLA EATS
-- ==========================================



-- Objectif : afficher les restaurants qui possedent au moins un plat.
-- EXISTS verifie si la sous-requete retourne au moins une ligne.


SELECT r.id, r.nom
FROM restaurants AS r
WHERE EXISTS (
    SELECT 1
    FROM plats AS p
    WHERE p.restaurant_id = r.id
);



-- Objectif : afficher les restaurants qui ne possedent aucun plat.
-- NOT EXISTS verifie que la sous-requete ne retourne aucune ligne.


SELECT r.id, r.nom
FROM restaurants AS r
WHERE NOT EXISTS (
    SELECT 1
    FROM plats AS p
    WHERE p.restaurant_id = r.id
);




-- Objectif : verifier si le restaurant numero 1 possede des plats.
-- Le resultat final est TRUE ou FALSE.


SELECT EXISTS (
    SELECT 1
    FROM plats
    WHERE restaurant_id = 1
) AS possede_des_plats;



-- Objectif : verifier si le restaurant numero 1 ne possede aucun plat.
-- Le resultat final est TRUE ou FALSE.


SELECT NOT EXISTS (
    SELECT 1
    FROM plats
    WHERE restaurant_id = 1
) AS aucun_plat;




-- Objectif : afficher les restaurants qui possedent
-- au moins un plat dont le prix est superieur a 50.


SELECT r.id, r.nom
FROM restaurants AS r
WHERE EXISTS (
    SELECT 1
    FROM plats AS p
    WHERE p.restaurant_id = r.id
    AND p.prix > 50
);



-- Objectif : afficher les restaurants qui ne possedent
-- aucun plat de categorie Dessert.


SELECT r.id, r.nom
FROM restaurants AS r
WHERE NOT EXISTS (
    SELECT 1
    FROM plats AS p
    WHERE p.restaurant_id = r.id
    AND p.categorie = 'Dessert'
);


-- Objectif : afficher les restaurants qui possedent
-- au moins un plat dont le prix > 50
-- et le temps de preparation < 30 minutes.


SELECT r.id, r.nom
FROM restaurants AS r
WHERE EXISTS (
    SELECT 1
    FROM plats AS p
    WHERE p.restaurant_id = r.id
    AND p.prix > 50
    AND p.temps_preparation < 30
);

-- Objectif : afficher les restaurants qui possedent des plats.
-- Avec JOIN, DISTINCT evite les repetitions des restaurants.


SELECT DISTINCT r.id, r.nom
FROM restaurants AS r
INNER JOIN plats AS p
ON r.id = p.restaurant_id;


-- Meme resultat avec EXISTS, sans DISTINCT.

SELECT r.id, r.nom
FROM restaurants AS r
WHERE EXISTS (
    SELECT 1
    FROM plats AS p
    WHERE p.restaurant_id = r.id
);

-- Objectif : afficher les restaurants qui possedent
-- au moins un plat ayant plus de 100 commandes.


SELECT r.id, r.nom
FROM restaurants AS r
WHERE EXISTS (
    SELECT 1
    FROM plats AS p
    WHERE p.restaurant_id = r.id
    AND p.nombre_commandes > 100
);

-- Objectif : afficher les restaurants qui ne possedent
-- aucun plat de categorie Pizza.


SELECT r.id, r.nom
FROM restaurants AS r
WHERE NOT EXISTS (
    SELECT 1
    FROM plats AS p
    WHERE p.restaurant_id = r.id
    AND p.categorie = 'Pizza'
);

