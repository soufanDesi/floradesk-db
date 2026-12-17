CREATE DATABASE IF NOT EXISTS floradesk;
USE floradesk;

DROP TABLE IF EXISTS commande_plante;
DROP TABLE IF EXISTS fournisseur_plante;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS plante;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS fournisseur;
DROP TABLE IF EXISTS categorie;


CREATE TABLE categorie(
    id int PRIMARY KEY AUTO_INCREMENT,
    nom varchar(100) not null unique
);


CREATE TABLE fournisseur(
    id int primary key AUTO_INCREMENT,
    nom varchar(100) not null,
    ville varchar(100) not null,
    telephone varchar(20) not null
);


CREATE TABLE client(
    id int primary key AUTO_INCREMENT,
    nom varchar(100) not null,
    ville varchar(100) not null,
    telephone varchar(20) not null,
    email varchar(100) not null unique
);

CREATE TABLE plante(
    id int primary key AUTO_INCREMENT,
    nom varchar(100) not null,
    prix_vente decimal(8,2) not null check (prix_vente > 0),
    stock int not null default 0 check (stock >= 0) ,
    seuil_alerte int not null default 0 CHECK (seuil_alerte >= 0) ,
    categorie_id int not null ,
    FOREIGN KEY (categorie_id) references categorie(id)
);


CREATE TABLE commande (
    id int primary key AUTO_INCREMENT,
    date_commande date not null,
    statut varchar(20) not null default 'en attente' CHECK (statut IN ('en attente', 'livrée', 'annulée')),
    client_id int not null,
    FOREIGN key (client_id) references client(id)
);

create TABLE fournisseur_plante (
    fournisseur_id int not NULL,
    FOREIGN key (fournisseur_id) references fournisseur(id),

    plante_id int not null,
    FOREIGN key (plante_id) references plante(id),

    PRIMARY KEY (fournisseur_id, plante_id),

    prix_achat decimal(8,2) not null check ( prix_achat > 0)
);


create TABLE commande_plante (
    commande_id int not NULL,
    FOREIGN KEY (commande_id) REFERENCES commande(id),

    plante_id int not null,
    FOREIGN KEY (plante_id) REFERENCES plante(id),


    PRIMARY KEY (commande_id, plante_id),

    quantite int not null check (quantite >= 1),

    prix_unitaire decimal(8,2) not null check ( prix_unitaire > 0)
);