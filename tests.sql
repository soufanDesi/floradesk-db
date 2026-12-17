SELECT TABLE_NAME
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'floradesk_test';

INSERT INTO floradesk_test.categorie (nom)
VALUES ('Intérieur');

SELECT * FROM floradesk_test.categorie;

INSERT INTO floradesk_test.plante (
    nom,
    prix_vente ,
    stock ,
    seuil_alerte,
    categorie_id
)
VALUES (
    'Menthe',
    15,
    -5,
    2,
    1
);


INSERT INTO floradesk_test.plante (
    nom,
    prix_vente ,
    stock ,
    seuil_alerte,
    categorie_id
)
VALUES (
    'Rose',
    35,
    10,
    2,
    999
);

INSERT INTO floradesk_test.client (
    nom,
    ville,
    telephone,
    email
)
VALUES
    ('Ahmed', 'Agadir', '0611111111', 'test@gmail.com'),
    ('Omar', 'Rabat', '0622222222', 'test@gmail.com');


SELECT * FROM floradesk_test.client;

INSERT INTO floradesk_test.client
(nom, ville, telephone, email)
VALUES ('Ahmed', 'Agadir', '0611111111', 'test@gmail.com');


INSERT INTO floradesk_test.commande
(date_commande, statut, client_id)
VALUES ('2026-12-17', 'en attente', 3);

INSERT INTO floradesk_test.plante
(nom, prix_vente, stock, seuil_alerte, categorie_id)
VALUES ('Basilic', 25, 10, 2, 1);

SELECT * FROM floradesk_test.commande;
SELECT * FROM floradesk_test.plante;

INSERT INTO floradesk_test.commande_plante (
commande_id,
plante_id,
quantite,
prix_unitaire
)

VALUES (1, 2, 0, 25);

DELETE FROM floradesk_test.categorie
WHERE id = 1;