# Livrable 3 — Conception et mise en œuvre de la base de données

Ce livrable couvre la conception Merise, l'implémentation MySQL, les requêtes SQL et l'administration sécurisée.

## Étapes
1. Dictionnaire des données et règles de gestion.
2. MCD (modèle conceptuel de données).
3. MLD (modèle logique de données).
4. MPD (modèle physique de données MySQL).
5. Création de la base et des tables avec contraintes.
6. Jeu de données de test.
7. Réalisation et validation des requêtes SQL demandées.
8. Comptes, privilèges, sauvegarde et restauration.

## Répertoires
- `documentation/` : document LaTeX et PDF du livrable.
- `merise/MCD`, `merise/MLD`, `merise/MPD` : modèles et exports.
- `sql/creation` : scripts de création de la base et des tables.
- `sql/donnees_test` : données de démonstration.
- `sql/requetes` : requêtes d'exploitation.
- `sql/administration` : comptes, privilèges et maintenance.
- `sauvegardes/` : documentation des procédures (ne pas versionner de données réelles ni de secrets).

## Choix de conception à valider
Les cardinalités et contraintes devront être confirmées avant l'implémentation, notamment les réceptions partielles, l'unicité du paiement intégral par facture et la traçabilité des mouvements de stock.
