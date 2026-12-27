SELECT p.categorie, m.region,
       SUM(f.montant - f.remise) AS chiffre_affaires
FROM fait_vente f
JOIN dim_produit p ON f.produit_id = p.id
JOIN dim_magasin m ON f.magasin_id = m.id
JOIN dim_date d ON f.date_id = d.id
WHERE d.annee = 2024
GROUP BY p.categorie, m.region
ORDER BY p.categorie, m.region;
