    -- Étape 3 — Manipuler les données (CRUD)
    -- Fichier : `crud.sql`

    -- [ ] INSERT : ajouter un plat à un restaurant.
    -- [ ] UPDATE : augmenter le nombre de commandes d'un plat de 1.
    -- [ ] DELETE : retirer un plat de la carte.
    -- Attention : chaque UPDATE et DELETE doit être précédé d'un SELECT de vérification.


INSERT INTO plats (nom,categorie,prix, date_ajout,temps_preparation,restaurant_id)
VALUES
('pizza youssoufia', 'Pizza', 65, CURRENT_DATE, 25, 2),
('tacos akhawayn', 'street_food', 45, CURRENT_DATE, 22, 3);


SELECT id, nom, nombre_commandes
FROM plats
WHERE id = 1;


UPDATE plats
SET nombre_commandes = nombre_commandes + 1
WHERE id = 1;



SELECT id, nom, categorie
FROM plats
WHERE id = 21;


DELETE FROM plats
WHERE id = 21;



    -- INSERT INTO restaurants (nom, pseudo_gerant, type_cuisine, ouvert)
    -- VALUES
    -- ('Yalla pates', 'pates_manager', 'italienne', TRUE);

    -- INSERT INTO plats (nom,categorie, prix,date_ajout,temps_preparation,restaurant_id)
    -- VALUES
    -- ('tajine-poulet', 'pates', 30, '2026-01-10', 82, 6),
    -- ('tajine-viande', 'pates', 50, '2026-04-10', 45, 6);


    -- UPDATE restaurants
    -- SET type_cuisine = 'marocaine'
    -- WHERE id = 1;
    -- UPDATE restaurants
    -- SET ouvert = FALSE
    -- WHERE id = 5;
    -- UPDATE restaurants
    -- SET nom = 'lespates'
    -- WHERE id = 6;
    -- UPDATE plats
    -- SET nom = 'mehdiplats'
    -- WHERE id = 22;
    -- UPDATE plats
    -- SET nom = 'mehdiplats'
    -- WHERE id = 11;
    -- UPDATE plats
    -- SET nom = 'platlwl'
    -- WHERE id = 1;platlwstani


    -- DELETE FROM restaurants
    -- WHERE id = 1;
    -- DELETE FROM restaurants
    -- WHERE id = 3;
    -- DELETE FROM plats
    -- WHERE id = 21;
    -- DELETE FROM plats
    -- WHERE id = 1;
    -- DELETE FROM plats
    -- WHERE id = 15;
    -- DELETE FROM plats
    -- WHERE id = 12;






