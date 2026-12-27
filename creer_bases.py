import sqlite3
from pathlib import Path

for nom in ["supermarche", "fashion"]:
    fichier = Path(nom + ".db")
    if fichier.exists():
        fichier.unlink()

    connexion = sqlite3.connect(fichier)
    connexion.execute("PRAGMA foreign_keys = ON")

    sql = Path(nom + ".sql").read_text()
    connexion.executescript(sql)
    connexion.commit()
    connexion.close()

    print(nom + ".db : base creee")
