-- AFRICA BUSINESS SARL
-- 05 - Requêtes de consultation et de gestion
-- Ces requêtes ne créent aucune donnée.
-- Les paramètres entre commentaires sont à remplacer par des valeurs réelles.

USE AFRICA_BUSINESS;

-- 1. Catalogue des produits et état du stock.
SELECT id_produit, reference_produit, designation, prix_vente,
       stock_actuel, seuil_critique
FROM produit
WHERE actif = TRUE
ORDER BY designation;

-- 2. Produits ayant atteint leur seuil critique.
SELECT id_produit, reference_produit, designation,
       stock_actuel, seuil_critique
FROM produit
WHERE actif = TRUE AND stock_actuel <= seuil_critique
ORDER BY stock_actuel ASC;

-- 3. Historique des ventes avec le client et le commercial.
SELECT v.numero_vente, v.date_vente, v.statut,
       c.nom_client,
       CONCAT(e.nom, ' ', e.prenoms) AS commercial
FROM vente v
JOIN client c ON c.id_client = v.id_client
JOIN employe e ON e.id_employe = v.id_employe
ORDER BY v.date_vente DESC;

-- 4. Détail des lignes d'une vente.
-- Remplacer :numero_vente par le numéro de vente recherché.
SELECT v.numero_vente, p.reference_produit, p.designation,
       lv.quantite, lv.prix_unitaire,
       (lv.quantite * lv.prix_unitaire) AS sous_total
FROM ligne_vente lv
JOIN vente v ON v.id_vente = lv.id_vente
JOIN produit p ON p.id_produit = lv.id_produit
WHERE v.numero_vente = 'NUMERO-VENTE-A-REMPLACER';

-- 5. Factures et état de paiement.
SELECT numero_facture, date_facture, nom_client,
       montant_total, etat_paiement, date_paiement, mode_paiement
FROM v_factures_etat
ORDER BY date_facture DESC;

-- 6. Factures non encore réglées.
SELECT numero_facture, date_facture, nom_client, montant_total
FROM v_factures_etat
WHERE etat_paiement = 'NON_PAYEE'
ORDER BY date_facture;

-- 7. Chiffre d'affaires facturé sur une période.
-- Remplacer les deux dates par les bornes souhaitées.
SELECT SUM(montant_total) AS total_facture
FROM facture
WHERE date_facture >= 'AAAA-MM-JJ 00:00:00'
  AND date_facture <  'AAAA-MM-JJ 00:00:00';

-- 8. Total des paiements encaissés par mode.
SELECT mode_paiement, COUNT(*) AS nombre_paiements,
       SUM(montant_paye) AS total_encaisse
FROM paiement
GROUP BY mode_paiement
ORDER BY total_encaisse DESC;

-- 9. Produits jamais vendus.
SELECT p.id_produit, p.reference_produit, p.designation
FROM produit p
WHERE NOT EXISTS (
  SELECT 1
  FROM ligne_vente lv
  WHERE lv.id_produit = p.id_produit
);

-- 10. Fournisseurs associés à chaque produit.
SELECT p.reference_produit, p.designation,
       f.raison_sociale, pf.reference_fournisseur,
       pf.prix_achat_indicatif
FROM produit_fournisseur pf
JOIN produit p ON p.id_produit = pf.id_produit
JOIN fournisseur f ON f.id_fournisseur = pf.id_fournisseur
ORDER BY p.designation, f.raison_sociale;
