-- Insérer au moins 4 clients.

INSERT INTO clients
(prenom, nom, email)
VALUES
('oussama', 'elhadad', 'oussamaelhadad@gmail.com'),
('bilal', 'korti', 'bilal@gmail.com'),
('mohammed', 'elalami', 'elalamim@gmail.com'),
('sara', 'elbaakhti', 'sraraaaaa@gmail.com');



-- Insérer au moins 3 cartes de fidélité.

INSERT INTO cartes_fidelite
(numero_carte, date_creation, id_client)
VALUES
('L524182', '2025-07-12', 1),
('L583622', '2026-09-21', 2),
('L241720', '2025-07-12', 3);

-- Insérer au moins 6 commandes.

INSERT INTO commandes
(date_commande, montant_total, id_client)
VALUES
('2026-09-19', 420.00, 1),
('2026-11-27', 570.00, 1),
('2026-12-24', 120.00, 3),
('2026-10-30', 55.00, 3),
('2026-12-01', 80.00, 4),
('2026-12-13', 100.00, 3);
