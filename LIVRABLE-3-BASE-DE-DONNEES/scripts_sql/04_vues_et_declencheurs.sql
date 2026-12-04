-- AFRICA BUSINESS SARL
-- 04 - Vue de suivi des factures et déclencheurs de paiement
-- Compatible MySQL 8.0.16+.
-- Le paiement est unique et intégral : aucun acompte ni paiement fractionné.

USE AFRICA_BUSINESS;

CREATE OR REPLACE VIEW v_factures_etat AS
SELECT
  f.id_facture,
  f.numero_facture,
  f.date_facture,
  f.montant_total,
  v.numero_vente,
  c.nom_client,
  p.id_paiement,
  p.date_paiement,
  p.montant_paye,
  p.mode_paiement,
  CASE
    WHEN p.id_paiement IS NULL THEN 'NON_PAYEE'
    ELSE 'PAYEE'
  END AS etat_paiement
FROM facture AS f
INNER JOIN vente AS v ON v.id_vente = f.id_vente
INNER JOIN client AS c ON c.id_client = v.id_client
LEFT JOIN paiement AS p ON p.id_facture = f.id_facture;

DELIMITER $$

CREATE TRIGGER trg_paiement_integral_bi
BEFORE INSERT ON paiement
FOR EACH ROW
BEGIN
  DECLARE v_total DECIMAL(15,2);
  SELECT montant_total INTO v_total
  FROM facture
  WHERE id_facture = NEW.id_facture;

  IF v_total IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Facture inexistante.';
  END IF;

  IF NEW.montant_paye <> v_total THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Le paiement doit être égal au montant total de la facture.';
  END IF;
END$$

CREATE TRIGGER trg_paiement_integral_bu
BEFORE UPDATE ON paiement
FOR EACH ROW
BEGIN
  DECLARE v_total DECIMAL(15,2);
  SELECT montant_total INTO v_total
  FROM facture
  WHERE id_facture = NEW.id_facture;

  IF v_total IS NULL OR NEW.montant_paye <> v_total THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Le paiement doit être égal au montant total de la facture.';
  END IF;
END$$

DELIMITER ;
