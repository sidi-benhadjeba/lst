--
-- Base de données: LST
--
--
-- Structure de la table copropriete
--

CREATE TABLE IF NOT EXISTS copropriete (
  id_copro int(10) NOT NULL,
  nom_copro varchar(30) NOT NULL,
  rue_corpo varchar(50) NOT NULL,
  cp_copro varchar(5) NOT NULL,
  ville_copro varchar(20) NOT NULL,
  PRIMARY KEY (id_copro)
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Contenu de la table copropriete
--

INSERT INTO copropriete (id_copro, nom_copro, rue_copro, cp_copro, ville_copro) VALUES
(1, 'Résidence des Pins ', '18, avenue des Pins', '08000', 'Charleville'),
(2, 'Résidence des Balsamiers', '5, pl de la résidence', '08000', 'Charleville');

--
-- Structure de la table coproprietaire
--

CREATE TABLE IF NOT EXISTS coproprietaire (
  id_proprio int(11) NOT NULL,
  civilite_proprio varchar(10) NOT NULL,
  nom_proprio varchar(20) NOT NULL,
  prenom_proprio varchar(20) NOT NULL,
  rue_proprio varchar(50) NOT NULL,
  cp_proprio varchar(5) NOT NULL,
  ville_proprio varchar(20) NOT NULL,
  tel_proprio varchar(11) NOT NULL,
  PRIMARY KEY (id_proprio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Contenu de la table coproprietaire
--
INSERT INTO coproprietaire (id_proprio, civilite_proprio, nom_proprio, prenom_proprio, rue_proprio, cp_proprio, ville_proprio, tel_proprio) VALUES
(1, 'Monsieur', 'MULLER', 'Jean-Marie', '18, avenue des Pins', '08000', 'Charleville', '0952561926'),
(2, 'Monsieur', 'VIVIAN', 'Christian', '18, avenue des Pins', '08000', 'Charleville', '0952324920'),
(3, 'Monsieur', 'SAIDJ', 'Saïd', '49, rue des Gens', '08000', 'Charleville', '0952375642'),
(4, 'Mlle', 'BEIRUT', 'Virginie', '18, avenue des Pins', '08000', 'Charleville', '0952528960'),
(5, 'Monsieur', 'HAFID', 'Karim', '18, avenue des Pins', '08000', 'Charleville', '0952554645');

--
-- Structure de la table travaux
--

CREATE TABLE IF NOT EXISTS travaux (
  id_tra int(11) NOT NULL,
  libelle_tra varchar(50) NOT NULL,
  PRIMARY KEY (id_tra)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
--
-- Contenu de la table travaux
--
INSERT INTO travaux (id_tra, libelle_tra) VALUES
(10, 'Rénovation parking'),
(20, 'Réfection toiture'),
(30, 'Ravalement façade');

--
-- Structure de la table prestataire
--
CREATE TABLE IF NOT EXISTS prestataire (
  id_prestataire int(11) NOT NULL,
  nom_prestataire varchar(50) NOT NULL,
  PRIMARY KEY (id_prestataire)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
		
--
-- Contenu de la table prestataire
--
INSERT INTO prestataire (id_prestatire, nom_prestataire) VALUES
(1, 'Perthuis'),
(2, 'SMBTP'),
(3, 'ARDEN BTP'),
(4, 'Heiss SARL'),
(5, 'MURANO SA'),
(6, 'Rénov façade');


--
-- Structure de la table devis
--

CREATE TABLE IF NOT EXISTS devis (
  id_devis int(11) NOT NULL,
  date_devis date NOT NULL,
  id_prestataire int(11) NOT NULL,
  id_tra int(11) NOT NULL,
  id_corpro int(11) NOT NULL,
  montant decimal(9,2) NOT NULL,
  vote tinyint NOT NULL,
  PRIMARY KEY (id_devis),
  CONSTRAINT FK1 FOREIGN KEY (id_prestataire) REFERENCES prestataire(id_prestataire),
  CONSTRAINT FK2 FOREIGN KEY (id_tra) REFERENCES travaux(id_tra),
  CONSTRAINT FK3 FOREIGN KEY (id_copro) REFERENCES copropriete(id_copro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Contenu de la table devis
--
INSERT INTO devis (id_devis, date_devis, id_prestataire, id_tra, id_corpro, montant, vote) VALUES
(1479, '2025-05-30', 1, 10, 1, 14500.00, true),
(1480, '2025-05-15', 2, 10, 1, 15000.00, false),
(1481, '2025-05-31', 3, 10, 1, 0.00, false),
(1482, '2025-06-15', 4, 20, 2, 246000.00, true),
(1483, '2025-06-30', 5, 20, 2, 271000.00, false),
(1484, '2025-06-10', 3, 20, 2, 223000.00, false),
(1485, '2025-10-12', 6, 30, 1, 25000.00, true),
(1486, '2025-10-15', 2, 30, 1, 27000.00, false),
(1487, '2025-10-28', 3, 30, 1, 22000.00, false); 




--
-- Structure de la table lot
--
CREATE TABLE IF NOT EXISTS lot (
  id_lot int(11) NOT NULL, 
  localisation varchar(50) NOT NULL,
  tantieme int(11) NOT NULL,
  id_proprio int(11) NOT NULL,
  PRIMARY KEY (id),
  FOREIGN KEY (id_copro) REFERENCES coproprietaire(id_proprio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
	 
--
-- Contenu de la table lot
--
INSERT INTO lot (id_lot, localisation, tantieme, id_proprio) VALUES
(1101, 'RDC côté AV des', 2097, 1),
(1102, 'REZ-DE-JARDIN', 1422, 2),
(1103, 'ETAGE AV DE LA', 1659, 3),
(1104, 'ETAGE JARDIN', 2222, 4),
(1105, 'COMBLE', 1400, 2),
(1106, 'ETAGE JARDIN', 1200, 5);

--
-- Structure de la table posseder
--
CREATE TABLE IF NOT EXISTS posseder (
  id_proprio int(11) NOT NULL,
  id_copro int(11) NOT NULL,
  PRIMARY KEY (id_proprio, id_copro),
  FOREIGN KEY (id_proprio) REFERENCES coproprietaire(id_proprio),
  FOREIGN KEY (id_copro) REFERENCES copropriete(id_copro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
--
-- Contenu de la table posseder
--
INSERT INTO posseder (id_proprio, id_copro) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(4, 2),
(5, 1);

ALERT TABlE coproprietaire
ADD COLUMN mot_de_passe_poprio = hash VARCHAR(100) NOT NULL;



