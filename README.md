# AFRICA BUSINESS SARL — Système informatisé de gestion

![Statut](https://img.shields.io/badge/statut-en%20cours-blue)
![Visibilité](https://img.shields.io/badge/dépôt-public-brightgreen)
![Base de données](https://img.shields.io/badge/BD-MySQL-blue)

## Présentation

Ce dépôt regroupe les livrables du projet de conception et de développement d'un dispositif informatisé de gestion pour **AFRICA BUSINESS SARL**, entreprise de vente de matériels informatiques et de fournitures de bureau.

Le projet vise à centraliser les données et les opérations relatives aux clients, ventes, stocks, fournisseurs, approvisionnements, factures, paiements et utilisateurs.

## Accès aux diagrammes

Les diagrammes UML et les modèles réalisés dans Lucidchart sont accessibles dans le dossier partagé du projet :

**[Ouvrir le dossier Gestion_entreprise dans Lucidchart](https://lucid.app/folder/invitations/accept?invitationId=inv_2ec6dcf5-fb95-42f5-983f-96ce4a450ac7)**

## Organisation des livrables

| Répertoire | Contenu |
|---|---|
| [LIVRABLE-1-ANALYSE-FONCTIONNELLE](./LIVRABLE-1-ANALYSE-FONCTIONNELLE/) | Analyse de l'existant, acteurs, besoins, règles et spécifications fonctionnelles |
| [LIVRABLE-2-MODELISATION-UML](./LIVRABLE-2-MODELISATION-UML/) | Documentation UML et références vers les diagrammes Lucidchart |
| [LIVRABLE-3-BASE-DE-DONNEES](./LIVRABLE-3-BASE-DE-DONNEES/) | Conception Merise, scripts MySQL, requêtes, administration et sauvegardes |
| [ressources](./ressources/) | Ressources générales et références du projet |

## Règles métier essentielles

- Une vente validée décrémente automatiquement le stock.
- Une vente validée génère exactement une facture, sans TVA.
- Une facture est réglée par un paiement unique et intégral.
- Un produit peut être proposé par plusieurs fournisseurs.
- Une réception validée augmente le stock.
- Les mots de passe sont stockés sous forme de hash, jamais en clair.

## Technologies et méthodes

- **Analyse et modélisation :** UML 2.x, Merise
- **Base de données :** MySQL
- **Documentation :** LaTeX, Markdown
- **Diagrammes :** Lucidchart

## État d'avancement

Le dépôt est organisé autour des trois livrables. Les documents, modèles et scripts seront ajoutés et validés progressivement. Un fichier de suivi est disponible dans chaque livrable.

## Arborescence

```text
AFRICA-BUSINESS-GESTION/
├── LIVRABLE-1-ANALYSE-FONCTIONNELLE/
├── LIVRABLE-2-MODELISATION-UML/
├── LIVRABLE-3-BASE-DE-DONNEES/
└── ressources/
```

## Licence

Aucune licence de réutilisation n'est définie pour le moment.
