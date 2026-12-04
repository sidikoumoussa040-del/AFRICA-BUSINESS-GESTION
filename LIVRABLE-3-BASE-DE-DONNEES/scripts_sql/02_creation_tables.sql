-- AFRICA BUSINESS SARL
-- 02 - Création des tables
-- Exécuter après 01_creation_base.sql.
-- Aucune donnée fictive n'est insérée.

USE AFRICA_BUSINESS;

CREATE TABLE IF NOT EXISTS profil_acces (
  id_profil INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  libelle VARCHAR(80) NOT NULL UNIQUE,
  description VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS employe (
  id_employe INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  matricule VARCHAR(30) NOT NULL UNIQUE,
  nom VARCHAR(80) NOT NULL,
  prenoms VARCHAR(120) NOT NULL,
  adresse VARCHAR(255) NULL,
  telephone VARCHAR(30) NULL,
  fonction VARCHAR(100) NOT NULL,
  actif BOOLEAN NOT NULL DEFAULT TRUE,
  date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS compte_utilisateur (
  id_compte INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  id_employe INT UNSIGNED NOT NULL UNIQUE,
  id_profil INT UNSIGNED NOT NULL,
  nom_utilisateur VARCHAR(80) NOT NULL UNIQUE,
  mot_de_passe_hash VARCHAR(255) NOT NULL,
  actif BOOLEAN NOT NULL DEFAULT TRUE,
  derniere_connexion DATETIME NULL,
  date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS client (
  id_client INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom_client VARCHAR(160) NOT NULL,
  telephone VARCHAR(30) NULL,
  email VARCHAR(160) NULL,
  adresse VARCHAR(255) NULL,
  date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS produit (
  id_produit INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  reference_produit VARCHAR(50) NOT NULL UNIQUE,
  designation VARCHAR(180) NOT NULL,
  description TEXT NULL,
  prix_vente DECIMAL(15,2) NOT NULL,
  stock_actuel INT UNSIGNED NOT NULL DEFAULT 0,
  seuil_critique INT UNSIGNED NOT NULL DEFAULT 0,
  actif BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT chk_produit_prix CHECK (prix_vente >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS fournisseur (
  id_fournisseur INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  raison_sociale VARCHAR(180) NOT NULL,
  telephone VARCHAR(30) NULL,
  email VARCHAR(160) NULL,
  adresse VARCHAR(255) NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS produit_fournisseur (
  id_produit INT UNSIGNED NOT NULL,
  id_fournisseur INT UNSIGNED NOT NULL,
  reference_fournisseur VARCHAR(80) NULL,
  prix_achat_indicatif DECIMAL(15,2) NULL,
  PRIMARY KEY (id_produit, id_fournisseur),
  CONSTRAINT chk_pf_prix CHECK (prix_achat_indicatif IS NULL OR prix_achat_indicatif >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS commande_approvisionnement (
  id_commande INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  numero_commande VARCHAR(40) NOT NULL UNIQUE,
  id_fournisseur INT UNSIGNED NOT NULL,
  id_employe INT UNSIGNED NOT NULL,
  date_commande DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  statut VARCHAR(30) NOT NULL DEFAULT 'EN_ATTENTE',
  observations TEXT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ligne_commande (
  id_commande INT UNSIGNED NOT NULL,
  id_produit INT UNSIGNED NOT NULL,
  quantite_commandee INT UNSIGNED NOT NULL,
  prix_unitaire_achat DECIMAL(15,2) NOT NULL,
  PRIMARY KEY (id_commande, id_produit),
  CONSTRAINT chk_lc_quantite CHECK (quantite_commandee > 0),
  CONSTRAINT chk_lc_prix CHECK (prix_unitaire_achat >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS vente (
  id_vente INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  numero_vente VARCHAR(40) NOT NULL UNIQUE,
  id_client INT UNSIGNED NOT NULL,
  id_employe INT UNSIGNED NOT NULL,
  date_vente DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  statut VARCHAR(30) NOT NULL DEFAULT 'EN_COURS',
  observations TEXT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ligne_vente (
  id_vente INT UNSIGNED NOT NULL,
  id_produit INT UNSIGNED NOT NULL,
  quantite INT UNSIGNED NOT NULL,
  prix_unitaire DECIMAL(15,2) NOT NULL,
  PRIMARY KEY (id_vente, id_produit),
  CONSTRAINT chk_lv_quantite CHECK (quantite > 0),
  CONSTRAINT chk_lv_prix CHECK (prix_unitaire >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS facture (
  id_facture INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  numero_facture VARCHAR(40) NOT NULL UNIQUE,
  id_vente INT UNSIGNED NOT NULL UNIQUE,
  date_facture DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  montant_total DECIMAL(15,2) NOT NULL,
  CONSTRAINT chk_facture_montant CHECK (montant_total >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS paiement (
  id_paiement INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  id_facture INT UNSIGNED NOT NULL UNIQUE,
  date_paiement DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  montant_paye DECIMAL(15,2) NOT NULL,
  mode_paiement VARCHAR(40) NOT NULL,
  reference_paiement VARCHAR(100) NULL,
  CONSTRAINT chk_paiement_montant CHECK (montant_paye > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS reception (
  id_reception INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  numero_reception VARCHAR(40) NOT NULL UNIQUE,
  id_commande INT UNSIGNED NOT NULL,
  id_employe INT UNSIGNED NOT NULL,
  date_reception DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  observations TEXT NULL,
  UNIQUE KEY uq_reception_commande (id_reception, id_commande)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ligne_reception (
  id_reception INT UNSIGNED NOT NULL,
  id_commande INT UNSIGNED NOT NULL,
  id_produit INT UNSIGNED NOT NULL,
  quantite_recue INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_reception, id_produit),
  CONSTRAINT chk_lr_quantite CHECK (quantite_recue > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS mouvement_stock (
  id_mouvement BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  id_produit INT UNSIGNED NOT NULL,
  id_employe INT UNSIGNED NOT NULL,
  type_mouvement VARCHAR(10) NOT NULL,
  quantite INT UNSIGNED NOT NULL,
  date_mouvement DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  motif VARCHAR(255) NULL,
  CONSTRAINT chk_ms_type CHECK (type_mouvement IN ('ENTREE','SORTIE')),
  CONSTRAINT chk_ms_quantite CHECK (quantite > 0)
) ENGINE=InnoDB;
