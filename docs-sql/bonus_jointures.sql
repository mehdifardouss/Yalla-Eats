-- [ ] Afficher les plats avec le nom et le type de cuisine de leur restaurant.
SELECT p.nom AS nom_plat,p.prix AS prix_plat, r.nom AS nom_restaurant,r.type_cuisine
FROM plats AS p
INNER JOIN restaurants AS r
ON r.id = p.restaurant_id;

-- [ ] Calculer le prix moyen des plats par restaurant avec son nom.
SELECT r.nom AS nom_restaurant, AVG(p.prix) AS prix_moyen
FROM restaurants AS r
LEFT JOIN plats AS p 
ON r.id = p.restaurant_id
GROUP BY r.id, r.nom;

-- [ ] Afficher les restaurants sans aucun plat.
SELECT r.nom AS nom_restaurant
FROM restaurants AS r   
LEFT JOIN plats AS p 
ON r.id = p.restaurant_id
WHERE p.restaurant_id IS NULL;

-- [ ] Compter les plats par type de cuisine.
SELECT r.type_cuisine, COUNT(p.id) AS nombre_plats
FROM restaurants AS r
LEFT JOIN plats AS p 
ON r.id = p.restaurant_id
GROUP BY r.type_cuisine;                           

-- [ ] Proposer un second ERD où un plat peut être proposé par plusieurs restaurants et expliquer cette modélisation dans le README.
-- VOIRE IMAGE DANS DOSSIER DIAGRAMME ET DESCRIPTION REDME 