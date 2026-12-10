-- Requête 1 — Noms des espèces
SELECT nom FROM espece_pokemon;
-- Requête 2 — Noms des villes
SELECT nom_ville FROM ville;
-- Requête 3 — Objets non consommables
SELECT nom_objet FROM objet WHERE consommable = 0;
-- Requête 4 — Individus de niveau >= 10
SELECT surnom, niveau FROM pokemon_individu WHERE niveau >= 10;
-- Requête 5 — Dresseurs par ordre alphabétique
SELECT nom_dresseur FROM dresseur ORDER BY nom_dresseur ASC;
-- Requête 6 — Attaques de précision 100
SELECT nom_attaque FROM attaque_pokemon WHERE precision = 100;
-- Requête 7 — Zones ensoleillées
SELECT nom_zone FROM zone WHERE meteo = 'Ensoleillé';
-- Requête 8 — Natures distinctes
SELECT DISTINCT nature FROM pokemon_individu;
-- Requête 9 — Noms des badges
SELECT nom FROM badge;
-- Requête 10 — Effet de la Poké Ball
SELECT effet FROM objet WHERE nom_objet = 'Poké Ball';
-- Requête 11 — Dresseurs et villes d'origine
SELECT d.nom_dresseur, v.nom_ville FROM dresseur d JOIN ville v ON d.id_ville = v.id_ville;
-- Requête 12 — Espèces et types
SELECT e.nom, t.libelle_type FROM espece_pokemon e JOIN etre et ON e.id_espece = et.id_espece JOIN type_pokemon t ON et.id_type = t.id_type;
-- Requête 13 — Moyenne des PV de base
SELECT AVG(point_vie) AS moyenne_pv FROM espece_pokemon;
-- Requête 14 — Nombre d'individus par dresseur
SELECT d.nom_dresseur, COUNT(p.id_pokemon) AS nb_pokemon FROM dresseur d LEFT JOIN pokemon_individu p ON d.id_dresseur = p.id_dresseur GROUP BY d.nom_dresseur;
-- Requête 15 — Attaques de type Feu
SELECT a.nom_attaque FROM attaque_pokemon a JOIN type_pokemon t ON a.id_type = t.id_type WHERE t.libelle_type = 'Feu';
-- Requête 16 — Badges gagnés
SELECT d.nom_dresseur, b.nom AS badge FROM dresseur d JOIN gagner g ON d.id_dresseur = g.id_dresseur JOIN badge b ON g.id_badge = b.id_badge;
-- Requête 17 — Espèces présentes sur Route 1
SELECT e.nom FROM espece_pokemon e JOIN apparition a ON e.id_espece = a.id_espece JOIN zone z ON a.id_zone = z.id_zone WHERE z.nom_zone = 'Route 1';
-- Requête 18 — Objets détenus par le dresseur 1
SELECT o.nom_objet, p.quantite FROM objet o JOIN posseder p ON o.id_objet = p.id_objet WHERE p.id_dresseur = 1;
-- Requête 19 — Surnoms et espèces
SELECT p.surnom, e.nom AS espece FROM pokemon_individu p JOIN espece_pokemon e ON p.id_espece = e.id_espece;
-- Requête 20 — Quantité totale d'objets par dresseur
SELECT d.nom_dresseur, SUM(p.quantite) AS total_objets FROM dresseur d JOIN posseder p ON d.id_dresseur = p.id_dresseur GROUP BY d.nom_dresseur;
-- Requête 21 — Individus au-dessus du niveau moyen
SELECT surnom, niveau FROM pokemon_individu WHERE niveau > (SELECT AVG(niveau) FROM pokemon_individu);
-- Requête 22 — Dresseurs avec plus de deux individus
SELECT d.nom_dresseur FROM dresseur d JOIN pokemon_individu p ON d.id_dresseur = p.id_dresseur GROUP BY d.id_dresseur HAVING COUNT(p.id_pokemon) > 2;
-- Requête 23 — Multiplicateur enregistré depuis le type Eau supérieur à 1 (libellé ambigu dans le rapport)
SELECT cible.libelle_type FROM efficacite ef JOIN type_pokemon source ON source.id_type = ef.id_type JOIN type_pokemon cible ON cible.id_type = ef.id_type_1 WHERE source.libelle_type = 'Eau' AND ef.multiplicateur > 1;
-- Requête 24 — Espèces de plus de 100 kg
SELECT nom, poids FROM espece_pokemon WHERE poids > 100;
-- Requête 25 — Attaques apprises par l'individu surnommé Pika
SELECT a.nom_attaque FROM attaque_pokemon a JOIN apprendre ap ON a.id_attaque = ap.id_attaque JOIN pokemon_individu p ON ap.id_pokemon = p.id_pokemon WHERE p.surnom = 'Pika';
-- Requête 26 — Espèce(s) la/les plus lourde(s)
SELECT nom, poids FROM espece_pokemon WHERE poids = (SELECT MAX(poids) FROM espece_pokemon);
-- Requête 27 — Nombre d'espèces par type
SELECT t.libelle_type, COUNT(et.id_espece) AS nb_especes FROM type_pokemon t LEFT JOIN etre et ON t.id_type = et.id_type GROUP BY t.libelle_type;
-- Requête 28 — Dresseurs dont la ville accueille un badge
SELECT DISTINCT d.nom_dresseur FROM dresseur d JOIN ville v ON d.id_ville = v.id_ville JOIN badge b ON v.id_ville = b.id_ville;
-- Requête 29 — Individus sous la moitié de leurs PV max
SELECT surnom, point_vie_actuelle, point_vie_max FROM pokemon_individu WHERE point_vie_actuelle < (point_vie_max / 2.0);
-- Requête 30 — Espèces sans évolution renseignée
SELECT nom FROM espece_pokemon WHERE id_espece_1 IS NULL;
