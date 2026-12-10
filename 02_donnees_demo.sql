INSERT INTO type_pokemon VALUES
(1,'Acier'),(2,'Combat'),(3,'Dragon'),(4,'Eau'),(5,'Électrik'),(6,'Feu'),(7,'Glace'),(8,'Insecte'),(9,'Normal'),(10,'Plante'),(11,'Poison'),(12,'Psy'),(13,'Roche'),(14,'Sol'),(15,'Spectre'),(16,'Vol');
INSERT INTO ville VALUES
(1,'Bourg Palette'),(2,'Jadielle'),(3,'Argenta'),(4,'Azuria'),(5,'Carmin sur Mer'),(6,'Lavanville'),(7,'Céladopole'),(8,'Safrania'),(9,'Parmanie'),(10,'Cramois''Île'),(11,'Plateau Indigo');
INSERT INTO objet VALUES
(1,'Poké Ball','Capture',1),(2,'Super Ball','Capture +',1),(4,'Potion','Soin 20PV',1),(5,'Super Potion','Soin 50PV',1),(6,'Rappel','Réanime',1),(11,'Hyper Potion','Soin 200PV',1),(12,'Guérison','Soin Total',1),(13,'Bicyclette','Vitesse',0);
INSERT INTO zone VALUES
(1,'Route 1','Ensoleillé'),(2,'Route 2','Ensoleillé'),(3,'Route 3','Ensoleillé'),(4,'Route 4','Ensoleillé'),(5,'Route 5','Ensoleillé'),(6,'Route 6','Ensoleillé'),(10,'Route 10','Pluvieux'),(11,'Route 11','Ensoleillé'),(12,'Route 12','Ensoleillé'),(13,'Route 13','Ensoleillé'),(14,'Route 14','Ensoleillé'),(15,'Route 15','Ensoleillé'),(24,'Route 24','Ensoleillé'),(25,'Route 25','Ensoleillé'),(26,'Forêt de Jade','Tempéré'),(27,'Mont Sélénite','Obscur'),(29,'Cave Taupiqueur','Souterrain'),(30,'Tunnel de Lavanville','Obscur'),(31,'Parc Safari','Tropical'),(32,'Îles Écume','Glacial'),(33,'Manoir Pokémon','Ruines'),(34,'Centrale Électrique','Orageux'),(35,'Victoire en Route','Épique'),(36,'Tour Pokémon','Brumeux');
INSERT INTO dresseur VALUES
(1,'Red',1),(2,'Blue',1),(3,'Pierre',3),(4,'Ondine',4),(5,'Major Bob',5),(6,'Erika',7),(7,'Koga',9),(8,'Morgane',8),(9,'Auguste',10),(10,'Giovanni',2);
INSERT INTO badge VALUES
(1,'Badge Roche',3),(2,'Badge Cascade',4),(3,'Badge Foudre',5),(4,'Badge Prisme',7),(5,'Badge Âme',9),(6,'Badge Marais',8),(7,'Badge Volcan',10),(8,'Badge Terre',2);
INSERT INTO espece_pokemon VALUES
(1,'Bulbizarre',0.7,6.9,45,49,65,49,65,45,NULL),(25,'Pikachu',0.4,6.0,35,55,50,40,50,90,NULL),(150,'Mewtwo',2.0,122.0,106,110,154,90,90,130,NULL),(16,'Roucool',0.3,1.8,40,45,35,40,35,56,NULL),(19,'Rattata',0.3,3.5,30,56,25,35,35,72,NULL),(72,'Ptitard',0.5,9.0,40,50,40,40,40,90,NULL),(129,'Magikarp',0.9,10.0,20,10,15,55,20,80,NULL),(147,'Minidraco',1.8,3.3,41,64,45,45,45,50,NULL);
INSERT INTO attaque_pokemon VALUES
(1,'Écras''Face',40,100,35,1),(11,'Charge',40,100,35,9),(23,'Rugissement',0,100,40,9),(31,'Lance-Flammes',90,100,15,6),(34,'Hydrocanon',110,80,5,4),(35,'Surf',90,100,15,4),(59,'Tonnerre',90,100,15,5),(63,'Séisme',100,100,10,14),(67,'Choc Mental',50,100,25,12),(68,'Psyko',90,100,10,12),(92,'Métronome',0,100,10,9),(111,'Dévorêve',100,100,15,12),(117,'Morphing',0,100,10,9),(126,'Vol',90,95,15,16);
INSERT INTO pokemon_individu VALUES
(1,'Bulbi',12,'Calme',2000,60,60,55,70,50,70,50,1,NULL,1),(2,'Pika',10,'Jovial',1500,45,45,60,55,45,55,100,25,NULL,1),(151,'Mewtwo',70,'Timide',99999,200,200,120,180,100,100,140,150,NULL,NULL),(152,'Roucou',5,'Brave',500,30,30,50,40,45,40,60,16,NULL,2),(153,'Ratta',7,'Docile',800,35,35,60,30,40,40,80,19,NULL,3);
INSERT INTO etre VALUES (10,1),(11,1),(5,25),(12,150),(16,16),(9,16),(9,19),(4,72),(4,129),(3,147);
INSERT INTO apprendre VALUES (1,11,1),(1,23,2),(2,11,1),(2,59,2),(151,67,1),(151,68,2),(151,117,3),(151,111,4),(152,126,1),(153,11,1);
INSERT INTO posseder VALUES (1,1,20),(4,1,10),(13,1,1),(2,2,10),(5,2,5),(12,10,3),(11,10,5);
INSERT INTO gagner VALUES (1,1),(1,2),(1,3),(2,1),(2,2),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8);
INSERT INTO apparition VALUES (1,16,50,'Herbe'),(1,19,50,'Herbe'),(3,16,45,'Herbe'),(15,72,95,'Surf'),(12,147,25,'Pêche'),(12,129,10,'Pêche');
INSERT INTO etre_proche_de_ VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,10),(8,11),(9,12),(10,13);
INSERT INTO efficacite VALUES (4,10,2.0),(6,10,0.5),(10,4,0.5),(10,6,2.0);
