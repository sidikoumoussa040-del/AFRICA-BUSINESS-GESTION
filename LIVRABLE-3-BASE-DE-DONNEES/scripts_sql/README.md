# Scripts SQL — AFRICA BUSINESS SARL

Ces scripts permettent de créer le schéma relationnel de la base AFRICA_BUSINESS et de lancer des requêtes de consultation.

## Ordre d'exécution

1. `01_creation_base.sql`
2. `02_creation_tables.sql`
3. `03_contraintes_et_relations.sql`
4. `04_vues_et_declencheurs.sql`
5. `05_requetes_gestion.sql` (requêtes à lancer individuellement selon le besoin)
6. `06_compte_lecture_seule_modele.sql` (modèle à adapter et exécuter uniquement sur le serveur cloud)

## Prérequis

- MySQL 8.0.16 ou version ultérieure recommandée.
- Moteur InnoDB.
- Jeu de caractères utf8mb4.

Sur un hébergeur cloud qui crée automatiquement la base, sélectionner la base fournie et ignorer les instructions CREATE DATABASE et USE du premier script si nécessaire.

## Données

Aucune donnée de démonstration n'est insérée. Les tables sont initialement vides et attendent les données réelles de l'entreprise.

## Règle de paiement

Une facture peut ne pas être payée ou avoir un seul paiement. Si le paiement existe, son montant doit être égal au montant total de la facture. Le paiement fractionné n'est pas prévu.

## Compte collaborateur

Le compte distant de consultation doit être créé sur le serveur cloud avec des droits SELECT uniquement. Ne jamais placer son mot de passe dans ce dépôt GitHub.

## Important

Le schéma doit être comparé au document MCD/MLD de référence et testé sur la version exacte de MySQL/MariaDB avant mise en production. Les scripts de création des tables et des relations sont destinés à une installation neuve ; ne pas les rejouer sur une base déjà initialisée.
