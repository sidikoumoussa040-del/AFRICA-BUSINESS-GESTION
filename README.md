# AFRICA BUSINESS SARL — Système informatisé de gestion

![Statut](https://img.shields.io/badge/statut-en%20cours-blue)
![Visibilité](https://img.shields.io/badge/dépôt-public-brightgreen)
![Base de données](https://img.shields.io/badge/BD-MySQL-blue)

## Présentation

Ce dépôt regroupe les trois livrables du projet de conception d'un dispositif informatisé de gestion pour **AFRICA BUSINESS SARL**, entreprise de vente de matériels informatiques et de fournitures de bureau.

Le système vise à centraliser la gestion des clients, ventes, stocks, fournisseurs, approvisionnements, factures, paiements et utilisateurs.

## Livrables

| Livrable | Contenu |
|---|---|
| [Livrable 1 — Analyse fonctionnelle](./LIVRABLE-1-ANALYSE-FONCTIONNELLE/analyse_fonctionnelle.pdf) | Rapport complet d'analyse fonctionnelle au format PDF |
| [Livrable 2 — Modélisation UML](./LIVRABLE-2-MODELISATION-UML/liens_lucidchart.md) | Fichier Markdown donnant accès au dossier des diagrammes UML dans Lucidchart |
| [Livrable 3 — Base de données](./LIVRABLE-3-BASE-DE-DONNEES/) | PDF de modélisation MCD/MLD et PDF du MPD, des scripts SQL et des réponses aux requêtes |

## Accès aux diagrammes UML

[Ouvrir le dossier Gestion_entreprise dans Lucidchart](https://lucid.app/folder/invitations/accept?invitationId=inv_2ec6dcf5-fb95-42f5-983f-96ce4a450ac7)

## Principales règles métier

- Une vente validée décrémente automatiquement le stock.
- Une vente validée génère exactement une facture, sans TVA.
- Une facture est réglée par un paiement unique et intégral.
- Un produit peut être proposé par plusieurs fournisseurs.
- Une réception validée augmente le stock.
- Les mots de passe sont stockés sous forme de hash, jamais en clair.

## Technologies et méthodes

- **Analyse et modélisation :** UML 2.x et Merise
- **Base de données :** MySQL
- **Documentation :** PDF, LaTeX et Markdown
- **Diagrammes :** Lucidchart

## Arborescence cible

```text
AFRICA-BUSINESS-GESTION/
├── README.md
├── .gitignore
├── LIVRABLE-1-ANALYSE-FONCTIONNELLE/
│   └── analyse_fonctionnelle.pdf
├── LIVRABLE-2-MODELISATION-UML/
│   └── liens_lucidchart.md
└── LIVRABLE-3-BASE-DE-DONNEES/
    ├── modelisation_MCD_MLD.pdf
    └── MPD_et_requetes_SQL.pdf
```

Les fichiers PDF seront ajoutés une fois les documents finalisés.
