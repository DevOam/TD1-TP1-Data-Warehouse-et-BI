CREATE TABLE dim_produit (
    id INTEGER PRIMARY KEY,
    nom TEXT, categorie TEXT, marque TEXT
);

CREATE TABLE dim_magasin (
    id INTEGER PRIMARY KEY,
    nom TEXT, ville TEXT, region TEXT
);

CREATE TABLE dim_date (
    id INTEGER PRIMARY KEY,
    jour INTEGER, mois INTEGER,
    trimestre INTEGER, annee INTEGER
);

CREATE TABLE fait_vente (
    id INTEGER PRIMARY KEY,
    produit_id INTEGER REFERENCES dim_produit(id),
    magasin_id INTEGER REFERENCES dim_magasin(id),
    date_id INTEGER REFERENCES dim_date(id),
    quantite INTEGER, montant REAL, remise REAL
);

INSERT INTO dim_produit VALUES
(1, 'Lait', 'Alimentation', 'Jaouda'),
(2, 'Riz', 'Alimentation', 'Dalia'),
(3, 'Shampooing', 'Hygiene', 'Dove'),
(4, 'Cahier', 'Papeterie', 'Oxford');

INSERT INTO dim_magasin VALUES
(10, 'Centre', 'Marrakech', 'Marrakech-Safi'),
(20, 'Atlas', 'Ouarzazate', 'Draa-Tafilalet'),
(30, 'Gueliz', 'Marrakech', 'Marrakech-Safi');

INSERT INTO dim_date VALUES
(1, 12, 3, 1, 2024),
(2, 18, 7, 3, 2024),
(3, 5, 10, 4, 2024),
(4, 10, 1, 1, 2023);

INSERT INTO fait_vente VALUES
(1, 1, 10, 1, 10, 80, 5),
(2, 2, 30, 2, 6, 120, 10),
(3, 3, 20, 2, 4, 160, 20),
(4, 4, 10, 3, 8, 96, 0),
(5, 1, 20, 4, 5, 40, 2);
