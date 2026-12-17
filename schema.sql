USE floradesk;; 

DROP TABLE IF EXISTS commande_plante;
DROP TABLE IF EXISTS fournisseur_plante;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS plante;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS fournisseur;
DROP TABLE IF EXISTS categorie;

CREATE TABLE categorie (
    id INT PRIMARY KEY AUTO_INCREMENT,

    nom VARCHAR (100) NOT NULL UNIQUE 
);

CREATE TABLE  fournisseur (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR (100) NOT NULL,
    ville VARCHAR (100)  NOT NULL,
    telephone VARCHAR(20) NOT NULL 
);
CREATE TABLE client (
    id int PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR (100) NOT NULL ,
    ville VARCHAR (100)  NOT NULL,  
    telephone VARCHAR (20) NOT NULL, 
    email VARCHAR (100) NOT NULL UNIQUE
);

CREATE TABLE plante (
    id int PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR (100)   NOT NULL ,
    prix_vente decimal(10,1) NOT NULL check (prix_vente > 0),
   stock int NOT NULL check (stock>=0),
    seuil_alerte int NOT NULL check (seuil_alerte>=0), 
    categorie_id int NOT NULL,
     FOREIGN KEY (categorie_id) references categorie(id)
);

CREATE TABLE commande (
    id int PRIMARY KEY AUTO_INCREMENT,
    date_commande date not NULL ,
    statut VARCHAR(20) not NULL CHECK (statut IN ('pending', 'delivered', 'cancelled')) ,
    client_id int not NULL ,
    FOREIGN KEY (client_id) references client(id)
);

CREATE  TABLE fournisseur_plante (
    fournisseur_id int not NULL,
    plante_id INT NOT NULL,
    prix_achat decimal (10,2) NOT NULL check (prix_achat> 0),
    PRIMARY KEY  (fournisseur_id, plante_id),
    FOREIGN key (fournisseur_id) references fournisseur(id),
    FOREIGN key (plante_id) references plante(id)
);

CREATE TABLE commande_plante (
 commande_id int NOT NULL ,
 plante_id int not NULL ,
 quantite int NOT NULL check (quantite >= 1),
 prix_unitaire decimal(10,1) NOT NULL,
 PRIMARY key (commande_id, plante_id),
 FOREIGN key (commande_id) references commande(id),
 FOREIGN key (plante_id) references plante(id)
);