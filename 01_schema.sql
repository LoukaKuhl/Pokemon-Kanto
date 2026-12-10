PRAGMA foreign_keys = ON;

CREATE TABLE type_pokemon (
  id_type INTEGER PRIMARY KEY,
  libelle_type TEXT NOT NULL
);
CREATE TABLE ville (
  id_ville INTEGER PRIMARY KEY,
  nom_ville TEXT NOT NULL
);
CREATE TABLE zone (
  id_zone INTEGER PRIMARY KEY,
  nom_zone TEXT NOT NULL,
  meteo TEXT
);
CREATE TABLE objet (
  id_objet INTEGER PRIMARY KEY,
  nom_objet TEXT NOT NULL,
  effet TEXT,
  consommable INTEGER CHECK (consommable IN (0, 1))
);
CREATE TABLE dresseur (
  id_dresseur INTEGER PRIMARY KEY,
  nom_dresseur TEXT NOT NULL,
  id_ville INTEGER REFERENCES ville(id_ville)
);
CREATE TABLE badge (
  id_badge INTEGER PRIMARY KEY,
  nom TEXT NOT NULL,
  id_ville INTEGER REFERENCES ville(id_ville)
);
CREATE TABLE espece_pokemon (
  id_espece INTEGER PRIMARY KEY,
  nom TEXT NOT NULL,
  taille REAL,
  poids REAL,
  point_vie INTEGER,
  point_attaque INTEGER,
  point_attaque_special INTEGER,
  point_defense INTEGER,
  point_defense_special INTEGER,
  point_vitesse INTEGER,
  id_espece_1 INTEGER REFERENCES espece_pokemon(id_espece)
);
CREATE TABLE attaque_pokemon (
  id_attaque INTEGER PRIMARY KEY,
  nom_attaque TEXT NOT NULL,
  puissance INTEGER,
  precision INTEGER,
  pp INTEGER,
  id_type INTEGER REFERENCES type_pokemon(id_type)
);
CREATE TABLE pokemon_individu (
  id_pokemon INTEGER PRIMARY KEY,
  surnom TEXT,
  niveau INTEGER,
  nature TEXT,
  experience_accumulee INTEGER,
  point_vie_max INTEGER,
  point_vie_actuelle INTEGER,
  point_attaque_actuelle INTEGER,
  point_attaque_special_actuelle INTEGER,
  point_defense_actuelle INTEGER,
  point_defense_special_actuelle INTEGER,
  point_vitesse_actuelle INTEGER,
  id_espece INTEGER REFERENCES espece_pokemon(id_espece),
  id_objet INTEGER REFERENCES objet(id_objet),
  id_dresseur INTEGER REFERENCES dresseur(id_dresseur)
);
CREATE TABLE etre (
  id_type INTEGER NOT NULL REFERENCES type_pokemon(id_type),
  id_espece INTEGER NOT NULL REFERENCES espece_pokemon(id_espece),
  PRIMARY KEY (id_type, id_espece)
);
CREATE TABLE apprendre (
  id_pokemon INTEGER NOT NULL REFERENCES pokemon_individu(id_pokemon),
  id_attaque INTEGER NOT NULL REFERENCES attaque_pokemon(id_attaque),
  position_attaque INTEGER,
  PRIMARY KEY (id_pokemon, id_attaque)
);
CREATE TABLE posseder (
  id_objet INTEGER NOT NULL REFERENCES objet(id_objet),
  id_dresseur INTEGER NOT NULL REFERENCES dresseur(id_dresseur),
  quantite INTEGER,
  PRIMARY KEY (id_objet, id_dresseur)
);
CREATE TABLE gagner (
  id_dresseur INTEGER NOT NULL REFERENCES dresseur(id_dresseur),
  id_badge INTEGER NOT NULL REFERENCES badge(id_badge),
  PRIMARY KEY (id_dresseur, id_badge)
);
CREATE TABLE apparition (
  id_zone INTEGER NOT NULL REFERENCES zone(id_zone),
  id_espece INTEGER NOT NULL REFERENCES espece_pokemon(id_espece),
  taux_d_apparition INTEGER,
  methode TEXT,
  PRIMARY KEY (id_zone, id_espece)
);
CREATE TABLE etre_proche_de_ (
  id_ville INTEGER NOT NULL REFERENCES ville(id_ville),
  id_zone INTEGER NOT NULL REFERENCES zone(id_zone),
  PRIMARY KEY (id_ville, id_zone)
);
CREATE TABLE efficacite (
  id_type INTEGER NOT NULL REFERENCES type_pokemon(id_type),
  id_type_1 INTEGER NOT NULL REFERENCES type_pokemon(id_type),
  multiplicateur REAL,
  PRIMARY KEY (id_type, id_type_1)
);
