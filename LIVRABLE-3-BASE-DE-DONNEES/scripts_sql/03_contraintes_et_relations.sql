-- AFRICA BUSINESS SARL
-- 03 - Clés étrangères et index
-- Exécuter une seule fois après 02_creation_tables.sql.

USE AFRICA_BUSINESS;

ALTER TABLE compte_utilisateur
  ADD CONSTRAINT fk_compte_employe FOREIGN KEY (id_employe)
    REFERENCES employe(id_employe) ON UPDATE CASCADE ON DELETE RESTRICT,
  ADD CONSTRAINT fk_compte_profil FOREIGN KEY (id_profil)
    REFERENCES profil_acces(id_profil) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE produit_fournisseur
  ADD CONSTRAINT fk_pf_produit FOREIGN KEY (id_produit)
    REFERENCES produit(id_produit) ON UPDATE CASCADE ON DELETE RESTRICT,
  ADD CONSTRAINT fk_pf_fournisseur FOREIGN KEY (id_fournisseur)
    REFERENCES fournisseur(id_fournisseur) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE commande_approvisionnement
  ADD CONSTRAINT fk_commande_fournisseur FOREIGN KEY (id_fournisseur)
    REFERENCES fournisseur(id_fournisseur) ON UPDATE CASCADE ON DELETE RESTRICT,
  ADD CONSTRAINT fk_commande_employe FOREIGN KEY (id_employe)
    REFERENCES employe(id_employe) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE ligne_commande
  ADD CONSTRAINT fk_lc_commande FOREIGN KEY (id_commande)
    REFERENCES commande_approvisionnement(id_commande) ON UPDATE CASCADE ON DELETE RESTRICT,
  ADD CONSTRAINT fk_lc_produit FOREIGN KEY (id_produit)
    REFERENCES produit(id_produit) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE vente
  ADD CONSTRAINT fk_vente_client FOREIGN KEY (id_client)
    REFERENCES client(id_client) ON UPDATE CASCADE ON DELETE RESTRICT,
  ADD CONSTRAINT fk_vente_employe FOREIGN KEY (id_employe)
    REFERENCES employe(id_employe) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE ligne_vente
  ADD CONSTRAINT fk_lv_vente FOREIGN KEY (id_vente)
    REFERENCES vente(id_vente) ON UPDATE CASCADE ON DELETE RESTRICT,
  ADD CONSTRAINT fk_lv_produit FOREIGN KEY (id_produit)
    REFERENCES produit(id_produit) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE facture
  ADD CONSTRAINT fk_facture_vente FOREIGN KEY (id_vente)
    REFERENCES vente(id_vente) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE paiement
  ADD CONSTRAINT fk_paiement_facture FOREIGN KEY (id_facture)
    REFERENCES facture(id_facture) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE reception
  ADD CONSTRAINT fk_reception_commande FOREIGN KEY (id_commande)
    REFERENCES commande_approvisionnement(id_commande) ON UPDATE CASCADE ON DELETE RESTRICT,
  ADD CONSTRAINT fk_reception_employe FOREIGN KEY (id_employe)
    REFERENCES employe(id_employe) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE ligne_reception
  ADD CONSTRAINT fk_lr_reception_commande
    FOREIGN KEY (id_reception, id_commande)
    REFERENCES reception(id_reception, id_commande)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  ADD CONSTRAINT fk_lr_ligne_commande
    FOREIGN KEY (id_commande, id_produit)
    REFERENCES ligne_commande(id_commande, id_produit)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE mouvement_stock
  ADD CONSTRAINT fk_ms_produit FOREIGN KEY (id_produit)
    REFERENCES produit(id_produit) ON UPDATE CASCADE ON DELETE RESTRICT,
  ADD CONSTRAINT fk_ms_employe FOREIGN KEY (id_employe)
    REFERENCES employe(id_employe) ON UPDATE CASCADE ON DELETE RESTRICT;

CREATE INDEX idx_vente_date ON vente(date_vente);
CREATE INDEX idx_vente_client ON vente(id_client);
CREATE INDEX idx_facture_date ON facture(date_facture);
CREATE INDEX idx_paiement_date ON paiement(date_paiement);
CREATE INDEX idx_commande_date ON commande_approvisionnement(date_commande);
CREATE INDEX idx_mouvement_produit_date ON mouvement_stock(id_produit, date_mouvement);
