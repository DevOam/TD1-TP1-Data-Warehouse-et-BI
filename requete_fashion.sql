SELECT p.secteur, m.pays,
       ROUND(SUM(ROUND(f.quantite * f.prix * (1 - f.remise), 2)), 2) AS ca
FROM fait_vente f
JOIN dim_produit p ON f.produit_id = p.id
JOIN dim_magasin m ON f.magasin_id = m.id
JOIN dim_date d ON f.date_id = d.id
WHERE d.annee = 2023
GROUP BY p.secteur, m.pays
ORDER BY p.secteur, m.pays;
