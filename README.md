# FloraDesk DB
# FloraDesk – Base de données

## 1. Présentation du projet

FloraDesk est une application de gestion de pépinière permettant de gérer les plantes, les catégories, les fournisseurs, les clients et les commandes.

L'objectif de ce projet est de concevoir une base de données relationnelle avec MySQL afin de stocker et organiser les informations de manière structurée.

## 2. Modèle de données (ERD)

La base de données contient 7 tables :

- `categorie`
- `plante`
- `fournisseur`
- `client`
- `commande`
- `fournisseur_plante`
- `commande_plante`

### Diagramme ERD

```mermaid
erDiagram
    CATEGORIE ||--o{ PLANTE : contient
    PLANTE ||--o{ FOURNISSEUR_PLANTE : associe
    FOURNISSEUR ||--o{ FOURNISSEUR_PLANTE : fournit
    CLIENT ||--o{ COMMANDE : passe
    COMMANDE ||--o{ COMMANDE_PLANTE : contient
    PLANTE ||--o{ COMMANDE_PLANTE : concerne
```

### Relations entre les tables

- Une catégorie peut contenir plusieurs plantes.
- Une plante appartient à une seule catégorie.
- Un fournisseur peut fournir plusieurs plantes.
- Une plante peut être fournie par plusieurs fournisseurs.
- Un client peut passer plusieurs commandes.
- Une commande appartient à un seul client.
- Une commande peut contenir plusieurs plantes.
- Une plante peut apparaître dans plusieurs commandes.

## 3. Choix de conception

- Utilisation de `INT AUTO_INCREMENT` pour générer automatiquement les identifiants.
- Utilisation de `PRIMARY KEY` pour identifier chaque enregistrement.
- Utilisation de `FOREIGN KEY` pour garantir les relations entre les tables.
- Utilisation de `VARCHAR` pour les noms, les villes, les emails et les numéros de téléphone.
- Utilisation de `DECIMAL` pour les prix afin de conserver la précision des valeurs monétaires.
- Utilisation de `CHECK` pour contrôler les valeurs des prix, des stocks et des quantités.
- Utilisation de `UNIQUE` pour éviter les catégories et les emails en double.
- Utilisation des tables intermédiaires `fournisseur_plante` et `commande_plante` pour gérer les relations plusieurs-à-plusieurs (N-N).

## 4. Structure du projet

```text
floradesk-db/
│
├── docker-compose.yml
├── schema.sql
├── data.sql
├── README.md
└── docs/
```

## 5. Installation et importation de la base de données

### Prérequis

- Docker Desktop
- Docker Compose

### Étape 1 : Démarrer les conteneurs

```bash
docker compose up -d
```

### Étape 2 : Créer la structure de la base de données

```bash
docker compose exec db run-sql schema.sql
```

### Étape 3 : Insérer les données

```bash
docker compose exec db run-sql data.sql
```

**Ordre d'importation :**

1. `schema.sql` : création des tables et des relations.
2. `data.sql` : insertion des données dans les tables.

Il faut respecter cet ordre à cause des clés étrangères (`FOREIGN KEY`).

### Importation complète après une réinitialisation

```bash
docker compose exec db reset-db
docker compose exec db run-sql schema.sql data.sql
```

Attention : la commande `reset-db` réinitialise la base de données et supprime les données existantes.

### Étape 4 : Vérifier les tables

```bash
docker compose exec db sql -e "SHOW TABLES;"
```

### Accès à phpMyAdmin

URL : http://localhost:8080

- Utilisateur : `root`
- Mot de passe : `root`

## 6. Technologies utilisées

- MySQL 8.4
- Docker
- Docker Compose
- phpMyAdmin
- SQL
