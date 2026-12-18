-- 1. Lister tous les clients.
SELECT * 
FROM clients
-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
SELECT * 
FROM commandes 
WHERE montant_total >= 100 
ORDER BY montant_total DESC;
-- 3. Lister les clients qui ont une carte de fidélité.
SELECT clients.id_client, clients.prenom, clients.nom, cartes_fidelite.numero_carte FROM clients 
INNER JOIN cartes_fidelite
ON clients.id_client = cartes_fidelite.id_client;
-- 4. Compter les commandes de chaque client, y compris les clients sans commande.
SELECT clients.id_client, clients.prenom, clients.nom, COUNT(commandes.id_commande) AS nombre_commandes
FROM clients
LEFT JOIN commandes
ON clients.id_client = commandes.id_client
GROUP BY clients.id_client, clients.prenom, clients.nom;

-- 5. Calculer le montant total des commandes.
SELECT clients.id_client, clients.prenom, clients.nom, SUM(commandes.montant_total)
FROM clients
LEFT JOIN commandes
ON clients.id_client = commandes.id_client
GROUP BY clients.id_client, clients.prenom, clients.nom;

-- 6. Trouver le montant de la commande la plus chère.

SELECT commandes.montant_total 
FROM commandes
ORDER BY montant_total DESC

-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.
SELECT
clients.id_client,
clients.prenom,
clients.nom,
COUNT(commandes.id_commande) AS nombre_commandes
FROM clients
INNER JOIN commandes
ON clients.id_client = commandes.id_client
GROUP BY
clients.id_client, clients.prenom, clients.nom
HAVING COUNT(commandes.id_commande) >= 2
ORDER BY nombre_commandes DESC;

-- 8a. Insérer une commande de 120 MAD pour un client existant.

-- 8b. Modifier le montant de cette commande à 150 MAD.

-- 8c. Supprimer cette même commande.
