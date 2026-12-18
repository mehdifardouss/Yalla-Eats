
-- Fichier : `schema.sql`

-- [ ] Dessiner l'ERD des deux tables : attributs, clés primaires, clé étrangère et cardinalités.
-- [ ] Lancer Docker avec docker compose up -d et se connecter avec psql.
-- [ ] Créer la base yalla_eats et les deux tables avec les contraintes adaptées : NOT NULL, DEFAULT, CHECK, ON DELETE.
-- [ ] Vérifier la structure avec \d plats.




CREATE TABLE restaurants (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    pseudo_gerant VARCHAR(100) NOT NULL,
    type_cuisine VARCHAR(100) NOT NULL CHECK (
        type_cuisine IN (
            'marocaine',
            'italienne',
            'street_food',
            'healthy',
            'dessert'
        )
    ),
    ouvert BOOLEAN NOT NULL DEFAULT TRUE,
    date_inscription DATE NOT NULL DEFAULT CURRENT_DATE
);


CREATE TABLE plats (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    categorie VARCHAR(100) NOT NULL CHECK (
        categorie IN (
            'Tajine',
            'Couscous',
            'Pastilla',
            'Pizza',
            'Burger',
            'Salade',
            'Dessert',
            'Dessert',
            'Boisson'
        )
    ),
    prix DECIMAL(15, 2) NOT NULL CHECK (prix > 0),
    temps_preparation INT NOT NULL CHECK (temps_preparation > 0),
    calories INT,
    nombre_commandes INT NOT NULL DEFAULT 0 CHECK (nombre_commandes >= 0),
    date_ajout DATE NOT NULL DEFAULT CURRENT_DATE,
    restaurant_id INT NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE
);

