
-- ==========================================
-- DOSSIER : UNION ET UNION ALL
-- PROJET : YALLA EATS
-- ==========================================

-- EXERCICE 1 : Combiner les noms
-- Afficher dans une seule colonne :
-- - Les noms des restaurants.
-- - Les noms des plats.
-- Utiliser UNION.
SELECT nom FROM restaurants 
UNION ALL
SELECT nom FROM plats ;


-- EXERCICE 2 : Combiner les catégories
-- Afficher dans une seule colonne :
-- - Les catégories des plats.
-- - Les types de cuisine des restaurants.
-- Supprimer les doublons.

SELECT type_cuisine FROM restaurants 
UNION 
SELECT categorie FROM plats ;



-- EXERCICE 3 : Conserver les doublons
-- Refaire l'exercice 2 en utilisant UNION ALL.
-- Observer la différence avec UNION.


SELECT type_cuisine FROM restaurants 
UNION  ALL
SELECT categorie FROM plats ;

-- EXERCICE 4 : Identifier l'origine des données
-- Afficher dans deux colonnes :
-- - Le nom.
-- - Le type.
-- Combiner :
-- - Les noms des restaurants avec le type 'Restaurant'.
-- - Les noms des plats avec le type 'Plat'.
-- Utiliser UNION ALL.
SELECT nom ,'Restaurant' AS type_restaurant
FROM restaurants 
UNION  ALL
SELECT nom ,'Plat' AS type_plats
FROM plats ;



-- EXERCICE 5 : Combiner les identifiants
-- Afficher dans une seule colonne :
-- - Les identifiants des restaurants.
-- - Les identifiants des plats.
-- Utiliser UNION ALL.
-- Nommer la colonne "identifiant".

SELECT id AS  identifiant FROM restaurants 
UNION  ALL
SELECT id AS identifiant FROM plats ;

-- EXERCICE 6 : Combiner et trier
-- Afficher les noms des restaurants et des plats
-- dans une seule colonne.
-- Supprimer les doublons.
-- Trier le résultat par nom dans l'ordre alphabetique.

SELECT nom FROM restaurants 
UNION 
SELECT nom FROM plats
ORDER BY nom asc ;


-- EXERCICE 7 : UNION avec condition
-- Afficher dans une seule colonne :
-- - Les noms des restaurants ouverts.
-- - Les noms des plats dont le prix est superieur a 50.
-- Utiliser UNION.

SELECT nom FROM restaurants
WHERE ouvert = TRUE
UNION
SELECT nom FROM plats
WHERE prix > 50;