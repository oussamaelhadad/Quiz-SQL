-- Créer la base de données.

CREATE DATABASE Quiz

USE Quiz

CREATE TABLE clients(
    id_client BIGINT PRIMARY KEY AUTO_INCREMENT,
    prenom VARCHAR(50) NOT NULL,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(250) NOT NULL
);

CREATE TABLE cartes_fidelite (
    id_carte INT AUTO_INCREMENT PRIMARY KEY,
    numero_carte VARCHAR(50) UNIQUE NOT NULL,
    date_creation DATE NOT NULL,
    id_client BIGINT UNIQUE,
    FOREIGN KEY (id_client)
    REFERENCES clients(id_client)
);
CREATE TABLE commandes (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATE NOT NULL,
    montant_total DECIMAL(10,2) NOT NULL,
    id_client BIGINT NOT NULL,
    FOREIGN KEY (id_client)
    REFERENCES clients(id_client)
);


