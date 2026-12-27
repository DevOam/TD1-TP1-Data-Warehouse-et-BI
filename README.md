# TD1 / TP1 - Data Warehouse et BI

Master Intelligence Artificielle et Applications (IAA) - FSAO

## Contenu

- Exercice 1 : base de données supermarché.
- Exercice 2 : base de données FashionZazzat.
- Scripts SQL, bases SQLite et captures des résultats.

## Exécution

Python 3.12 ou une version plus récente :

```bash
python3 creer_bases.py
python3 -m sqlite3 supermarche.db "SELECT * FROM fait_vente;"
python3 -m sqlite3 supermarche.db "$(cat requete_supermarche.sql)"
python3 -m sqlite3 fashion.db "$(cat requete_fashion.sql)"
```

Le script crée les deux bases de test à partir des fichiers SQL.
