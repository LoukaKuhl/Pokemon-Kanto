# Base de données Pokémon Kanto

Projet scolaire de modélisation relationnelle inspiré de l’univers Pokémon. Il s’agit d’un travail non officiel. Les données sont fictives et proviennent uniquement du rapport fourni.

## Contenu

- `modele_looping_pokemon_kanto.loo` : modèle Looping d’origine.
- `rapport_base_donnees_pokemon_kanto.docx` : rapport source d’origine, qui présente le MLD, le DDL, le DML et 30 requêtes.
- `rapport_base_donnees_pokemon_kanto.pdf` : version PDF du rapport, également disponible au téléchargement depuis le portfolio.
- `01_schema.sql` : définition SQLite des 16 tables du MLD.
- `02_donnees_demo.sql` : insertions reprises du rapport.
- `03_requetes.sql` : les 30 requêtes de démonstration.
- `captures/` : captures d’écran fournies avec le rapport.
- `tests/test_sqlite.py` : tests du schéma, des données et des requêtes.

## Reproduire la base

Depuis ce dossier, exécuter les commandes suivantes avec SQLite 3 :

```sh
sqlite3 pokemon_kanto.db < 01_schema.sql
sqlite3 pokemon_kanto.db < 02_donnees_demo.sql
sqlite3 pokemon_kanto.db < 03_requetes.sql
```

La troisième commande affiche les résultats des 30 requêtes. Pour repartir de zéro, supprimer `pokemon_kanto.db` puis relancer les trois commandes. Les clés étrangères sont activées dans le schéma; le contrôle SQLite des clés étrangères est propre après l’insertion.

Lancer les tests avec Python 3 :

```sh
python3 -m unittest discover -s tests -v
```

Les tests créent une base temporaire en mémoire. Ils vérifient les références étrangères, les effectifs des données et l’exécution des 30 requêtes.

## Ajustements SQLite et cohérence

Les noms de tables et de colonnes sont en ASCII et en `snake_case`, plutôt qu’avec accents ou majuscules. Par exemple, `Méteo` devient `meteo`, `Précision` devient `precision`, `Quantité` devient `quantite` et `efficacité` devient `efficacite`. Les références des clés étrangères pointent explicitement vers les clés primaires correspondantes du schéma normalisé. Ces normalisations évitent les difficultés d’import et rendent les références vérifiables par SQLite; elles ne changent pas les entités ni les associations du MLD.

SQLite utilise `INTEGER` pour les booléens (contrainte 0 ou 1 pour `consommable`) et `REAL` pour les nombres décimaux. Les clés composées et les références du MLD sont conservées. Les relations d’association sont créées avant l’insertion des données afin que l’activation des clés étrangères ne bloque pas l’import.

La requête 23 est conservée selon les colonnes et le filtre du rapport. Son intitulé parle de types « super efficaces contre le type Eau », mais son filtre sélectionne les lignes où le type source est Eau et le multiplicateur dépasse 1. Cette incohérence de libellé est signalée en commentaire dans `03_requetes.sql`; la requête n’a pas été réinterprétée.

## Limites des informations source

Le rapport fournit uniquement les lignes d’exemple insérées dans le DML. Les objets, villes, zones, espèces, attaques et relations absents de ces insertions ne sont pas complétés. Plusieurs espèces n’ont aucune évolution renseignée (`id_espece_1` est nul), mais le rapport ne donne pas de chaîne d’évolution pour les espèces présentées. Les valeurs des captures et les explications de la modélisation restent celles des fichiers d’origine.

Le contenu ne constitue ni une base officielle Pokémon ni un référentiel exhaustif de Kanto.
