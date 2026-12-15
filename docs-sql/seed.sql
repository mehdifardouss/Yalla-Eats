
-- Étape 2 — Insérer les données
-- Fichier : `seed.sql`



-- [ ] Inventer les noms des restaurants et des plats.

-- [ ] Insérer au moins 5 restaurants : un fermé, un sans plat et au moins 3 types de cuisine.

INSERT INTO restaurants (nom, pseudo_gerant, type_cuisine, ouvert)
VALUES
('Yalla Burger', 'burger_manager', 'street_food', FALSE),
('Yalla Pizza', 'pizza_manager', 'italienne', TRUE),
('Yalla Tacos', 'tacos_manager', 'street_food', TRUE),
('Yalla Tajine', 'tajine_manager', 'marocaine', TRUE),
('Yalla pastilla', 'pastilla-manager', 'marocaine', TRUE);

-- [ ] Insérer au moins 20 plats : 5 catégories minimum, prix variés et dates réparties sur plusieurs mois.

INSERT INTO plats (nom,categorie, prix,date_ajout,temps_preparation,restaurant_id)
VALUES
('tajine-poulet', 'Tajine', 30, '2026-01-10', 82, 4),
('tajine-viande', 'Tajine', 40, '2026-02-10', 45, 4),
('tajine-kefta', 'Tajine', 42, '2026-03-10', 21, 4),
('tajine-begri', 'Tajine', 14, '2026-04-10', 30, 4),
('tajine-bibi', 'Tajine', 71, '2026-05-10', 29, 4),
('tajine-ma3ezi', 'Tajine', 57, '2026-06-10', 25, 4),
('tajine-ghenmi', 'Tajine', 57, '2026-07-10', 32, 4),

('pizza-thon', 'Pizza', 27, '2026-08-10', 12, 2),
('pizza-quatreseson', 'Pizza', 17, '2026-09-10', 45, 2),
('pizza-margarita', 'Pizza', 88, '2026-10-10', 85, 2),
('pizza-fruitdemerre', 'Pizza', 69, '2026-11-10', 96, 2),

('Pastilla-poulet', 'Pastilla', 34, '2026-12-10', 36, 5),
('Pastilla-sucre', 'Pastilla', 58, '2025-01-10', 21, 5),
('pastilla-fruitdemerre', 'Pastilla', 17, '2025-02-10', 58, 5),
('Pastilla-royale', 'Pastilla', 12, '2025-03-10', 50, 5),

('Salade-marocaine', 'Salade', 22, '2025-04-10', 70, 1),
('Salade-Laitue', 'Salade', 75, '2025-05-10', 27, 1),
('Salade-Romaine', 'Salade', 96, '2025-06-10', 24, 1),

('Boisson-chaud', 'Boisson', 37, '2025-07-10', 25, 2),
('Boisson-froid', 'Boisson', 32, '2025-08-10', 24, 2),
('coctelle', 'Boisson', 58, '2025-09-10', 20, 2);




SELECT COUNT(*) FROM restaurants;
SELECT COUNT(*) FROM plats;

