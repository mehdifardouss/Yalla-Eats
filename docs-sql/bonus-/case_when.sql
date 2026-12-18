
-- ==========================================
-- CASE WHEN - EXERCICES PRATIQUES
-- ==========================================


-- EXERCICE 1 : CLASSIFICATION DES PRIX
-- Niveau : Facile
--
-- Afficher :
-- - Le nom du plat.
-- - Son prix.
-- - Une nouvelle colonne nommee niveau_prix.
--
-- Conditions :
-- - Prix inferieur a 20 : 'Economique'
-- - Prix entre 20 et 50 inclus : 'Moyen'
-- - Prix superieur a 50 : 'Cher'
--
-- Utiliser CASE WHEN.
-- Ecrire votre requete ici :

SELECT p.nom,p.prix,
    CASE
        WHEN p.prix < 20 THEN 'Economique'
        WHEN p.prix BETWEEN 20 AND 50 THEN 'Moyen'
        WHEN p.prix > 50 THEN 'Cher'
    END AS niveau_prix
FROM plats AS p;

-- ==========================================


-- EXERCICE 2 : ETAT DES COMMANDES
-- Niveau : Intermediaire
--
-- Afficher :
-- - Le nom du plat.
-- - Le nombre de commandes.
-- - Une nouvelle colonne nommee statut_commandes.
--
-- Conditions :
-- - 0 commande : 'Aucune commande'
-- - De 1 a 10 commandes inclus : 'Faible'
-- - De 11 a 50 commandes inclus : 'Bon'
-- - Plus de 50 commandes : 'Excellent'
--
-- Utiliser CASE WHEN avec plusieurs conditions.
-- Ecrire votre requete ici :

 SELECT p.nom,p.nombre_commandes,
    CASE
        WHEN p.nombre_commandes = 0 THEN 'Aucune commande'
        WHEN p.nombre_commandes BETWEEN 1 AND 10 THEN 'Faible'
        WHEN p.nombre_commandes BETWEEN 11 AND 50 THEN 'Bon'
        ELSE 'Excellent'
    END AS statut_commandes
FROM plats AS p;

-- ==========================================


-- EXERCICE 3 : EVALUATION DES RESTAURANTS
-- Niveau : Avance
--
-- Afficher :
-- - Le nom du restaurant.
-- - Son type de cuisine.
-- - Son nombre de plats.
-- - Une nouvelle colonne nommee evaluation.
--
-- Regles :
-- - Aucun plat : 'Catalogue vide'
-- - De 1 a 3 plats : 'Petit catalogue'
-- - De 4 a 6 plats : 'Catalogue moyen'
-- - Plus de 6 plats : 'Grand catalogue'
--
-- Indications :
-- - Utiliser LEFT JOIN entre restaurants et plats.
-- - Utiliser COUNT() pour compter les plats.
-- - Utiliser GROUP BY.
-- - Utiliser CASE WHEN pour evaluer chaque restaurant.
--
-- Ecrire votre requete ici :



SELECT r.id,r.nom, r.type_cuisine,COUNT(p.id) AS nombre_plats,
CASE 
WHEN COUNT(p.id) = 0 THEN  'Catalogue vide'
WHEN COUNT(p.id) BETWEEN 1 AND 3 THEN  'Petit catalogue'
WHEN COUNT(p.id) BETWEEN 4 AND 6  THEN 'Catalogue moyen'
 ELSE 'Grand catalogue'
 END AS evaluation
 FROM restaurants AS r
 LEFT JOIN plats AS p 
 ON r.id = p.restaurant_id
 GROUP BY restaurant_id;


-- ==========================================
-- FIN DES EXERCICES
-- ==========================================
