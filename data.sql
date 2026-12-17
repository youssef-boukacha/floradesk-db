INSERT INTO categorie (nom)
VALUES('Arbres'),
('Fleurs'),
('Plantes aromatiques'),
('Plantes fruitieres'),
('Cactus');

INSERT INTO fournisseur (nom, ville, telephone)
VALUES ('Green Maroc', 'Casablanca', '0612345678'),
('Jardin Plus', 'Rabat', '0623456789'),
('Nature Pro', 'Marrakech', '0634567890'),
('Flora Supply', 'Agadir', '0645678901');

INSERT INTO client (nom, ville, telephone, email) VALUES
('Ahmed Benali', 'Casablanca', '0611111111', 'ahmed@gmail.com'),
('Sara Amrani', 'Rabat', '0622222222', 'sara@gmail.com'),
('Yassine Alaoui', 'Marrakech', '0633333333', 'yassine@gmail.com'),
('Salma Idrissi', 'Agadir', '0644444444', 'salma@gmail.com'),
('Omar Fassi', 'Fes', '0655555555', 'omar@gmail.com'),
('Lina Tazi', 'Tanger', '0666666666', 'lina@gmail.com'),
('Mehdi Karim', 'Kenitra', '0677777777', 'mehdi@gmail.com'),
('Nour Bennis', 'Oujda', '0688888888', 'nour@gmail.com');

INSERT INTO plante  (nom, prix_vente, stock, seuil_alerte, categorie_id)

VALUES

('Olivier', 250.0, 20, 5, 1),
('Palmier', 500.0, 10, 3, 1),
('Citronnier', 180.0, 15, 5, 1),
('Rose', 25.0, 50, 10, 2),
('Jasmin', 35.0, 30, 8, 2),
('Tulipe', 20.0, 40, 10, 2),
('Menthe', 12.0, 60, 10, 3),
('Romarin', 15.0, 45, 10, 3),
('Lavande', 30.0, 25, 5, 3),
('Oranger', 200.0, 12, 4, 4),
('Figuier', 150.0, 18, 5, 4),
('Grenadier', 170.0, 14, 5, 4),
('Cactus boule', 45.0, 35, 8, 5),
('Aloe Vera', 40.0, 28, 6, 5),
('Cactus colonne', 65.0, 16, 5, 5);

INSERT INTO commande (date_commande, statut, client_id) VALUES
('2026-11-01', 'delivered', 1),
('2026-11-03', 'pending', 2),
('2026-11-05', 'delivered', 3),
('2026-11-08', 'cancelled', 4),
('2026-11-10', 'pending', 5),
('2026-11-12', 'delivered', 6),
('2026-11-15', 'pending', 7),
('2026-11-18', 'delivered', 8),
('2026-11-20', 'pending', 1),
('2026-11-22', 'delivered', 3);

INSERT INTO fournisseur_plante
(fournisseur_id, plante_id, prix_achat)
VALUES
(1, 1, 150.00),
(1, 2, 350.00),
(1, 4, 12.00),
(1, 7, 5.00),
(1, 13, 25.00),
(2, 3, 100.00),
(2, 5, 20.00),
(2, 8, 8.00),
(2, 10, 120.00),
(2, 14, 22.00),
(3, 6, 12.00),
(3, 9, 18.00),
(3, 11, 90.00),
(3, 12, 100.00),
(4, 1, 160.00),
(4, 7, 6.00),
(4, 10, 130.00),
(4, 15, 40.00);

INSERT INTO commande_plante
(commande_id, plante_id, quantite, prix_unitaire)
VALUES
(1, 1, 2, 250.0),
(1, 4, 5, 25.0),
(2, 7, 3, 12.0),
(2, 8, 2, 15.0),
(3, 2, 1, 500.0),
(3, 10, 2, 200.0),
(4, 5, 4, 35.0),
(5, 3, 2, 180.0),
(5, 11, 1, 150.0),
(6, 9, 3, 30.0),
(6, 13, 2, 45.0),
(7, 6, 5, 20.0),
(7, 14, 2, 40.0),
(8, 12, 2, 170.0),
(8, 15, 1, 65.0),
(9, 1, 1, 250.0),
(9, 7, 4, 12.0),
(10, 4, 10, 25.0),
(10, 10, 1, 200.0);