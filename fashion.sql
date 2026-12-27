CREATE TABLE dim_produit (
    id INTEGER PRIMARY KEY,
    libelle TEXT, couleur TEXT, prix REAL,
    categorie TEXT, secteur TEXT
);

CREATE TABLE dim_magasin (
    id INTEGER PRIMARY KEY,
    ville TEXT, pays TEXT, surface INTEGER, region TEXT
);

CREATE TABLE dim_client (
    id INTEGER PRIMARY KEY,
    nom TEXT, naissance TEXT, fidelite TEXT
);

CREATE TABLE dim_date (
    id INTEGER PRIMARY KEY,
    jour INTEGER, mois INTEGER, trimestre INTEGER,
    annee INTEGER, soldes TEXT
);

CREATE TABLE fait_vente (
    id INTEGER PRIMARY KEY,
    produit_id INTEGER REFERENCES dim_produit(id),
    magasin_id INTEGER REFERENCES dim_magasin(id),
    client_id INTEGER REFERENCES dim_client(id),
    date_id INTEGER REFERENCES dim_date(id),
    quantite INTEGER, prix REAL, remise REAL
);

INSERT INTO dim_produit VALUES
(101, 'T-Shirt Cotton', 'Bleu', 19.99, 'Hauts', 'Femme'),
(102, 'Jean Slim', 'Noir', 49.99, 'Bas', 'Homme');

INSERT INTO dim_magasin VALUES
(501, 'Paris', 'France', 300, NULL),
(502, 'Lyon', 'France', 150, NULL);

INSERT INTO dim_client VALUES
(1001, 'Dupont', '1985-07-22', 'Gold'),
(1002, 'Martin', '1990-01-15', 'Silver');

INSERT INTO dim_date VALUES
(1, 15, 5, 2, 2023, NULL),
(2, 16, 5, 2, 2023, NULL);

INSERT INTO fait_vente VALUES
(50001, 101, 501, 1001, 1, 2, 19.99, 0.1),
(50002, 102, 502, 1002, 2, 1, 49.99, 0.0);
