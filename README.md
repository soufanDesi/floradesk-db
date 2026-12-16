# FloraDesk - Base de données

## Le projet

FloraDesk est une base de données relationnelle
pour gérer les plantes, les catégories, les fournisseurs,
les clients et les commandes d'une pépinière.

## Diagramme ERD

![ERD FloraDesk](docs/erd.png)

## Modèle des tables

- categorie (id PK, nom)

- plante (id PK, nom, prix_vente, stock,
  seuil_alerte, categorie_id FK)

- fournisseur (id PK, nom, ville, telephone)

- client (id PK, nom, ville, telephone, email)

- commande (id PK, date_commande, statut, client_id FK)

- fournisseur_plante (fournisseur_id PK/FK,
  plante_id PK/FK, prix_achat)

- commande_plante (commande_id PK/FK,
  plante_id PK/FK, quantite, prix_unitaire)

## Les clés étrangères

- plante.categorie_id → categorie.id
- commande.client_id → client.id
- fournisseur_plante.fournisseur_id → fournisseur.id
- fournisseur_plante.plante_id → plante.id
- commande_plante.commande_id → commande.id
- commande_plante.plante_id → plante.id

## Normalisation

- 1FN : chaque cellule contient une seule valeur.
- 2FN : les attributs dépendent de la clé complète.
- 3FN : aucune dépendance transitive entre les attributs.

## Légende

- PK : clé primaire.
- FK : clé étrangère.
- PK/FK : partie d'une clé primaire composée
  et clé étrangère.