# SkillNest — Base de données

Base de données MySQL 8.4 pour la plateforme de cours en ligne **SkillNest**.
Créée dans un conteneur Docker, 100 % ligne de commande.

## Technologies

- **MySQL 8.4** (image officielle `mysql:8.4`)
- **Docker** (conteneur `skillnest-db`, volume `skillnest_data`)
- **SQL** : DDL (CREATE), DML (INSERT, UPDATE, DELETE), DQL (SELECT)
- **Outils** : terminal (Git Bash / PowerShell), dbdiagram.io pour l'ERD, Git/GitHub

## Structure du dépôt

```
skillnest/
├── schema.sql # DROP + CREATE DATABASE + CREATE TABLE (categories, courses)
├── seed.sql # INSERT : 6 catégories + 25 cours
├── crud.sql # INSERT, UPDATE, DELETE + 3 erreurs testées
├── queries.sql # Recherche, tris, statistiques
├── erd.png # ERD (draw.io / dbdiagram.io)
├── captures/ # SHOW TABLES, DESCRIBE, résultats
└── README.md
```

## Base de données

### Table `categories`

| Colonne | Type | Contrainte |
|---|---|---|
| `id` | `INT` | PK, AUTO_INCREMENT |
| `nom` | `VARCHAR(100)` | NOT NULL, UNIQUE |
| `description` | `TEXT` | NULL (facultative) |
| `cree_le` | `DATETIME` | NOT NULL, DEFAULT CURRENT_TIMESTAMP |

### Table `courses`

| Colonne | Type | Contrainte |
|---|---|---|
| `id` | `INT` | PK, AUTO_INCREMENT |
| `titre` | `VARCHAR(50)` | NOT NULL |
| `description` | `VARCHAR(255)` | NOT NULL |
| `formateur` | `VARCHAR(50)` | NOT NULL |
| `niveau` | `ENUM('debutant','intermediaire','avance')` | NOT NULL |
| `langue` | `ENUM('fr','ar','en')` | NOT NULL, DEFAULT 'fr' |
| `duree` | `INT` | NOT NULL, CHECK (`duree > 0`) |
| `prix` | `DECIMAL(8,2)` | NOT NULL, DEFAULT 0, CHECK (`prix >= 0`) |
| `note` | `DECIMAL(2,1)` | NULL, CHECK (`note` entre 0 et 5) |
| `inscrits` | `INT` | NOT NULL, DEFAULT 0, CHECK (`inscrits >= 0`) |
| `etat` | `ENUM('publie','brouillon')` | NOT NULL, DEFAULT 'brouillon' |
| `publie_le` | `DATE` | NULL (facultative) |
| `categorie_id` | `INT` | NOT NULL, FK → `categories(id)` |

**Relation** : 1 catégorie → N cours (`courses.categorie_id` → `categories.id`), avec `ON DELETE RESTRICT` et `ON UPDATE CASCADE`.

## Commandes Docker & MySQL utilisées

```bash
# Créer et démarrer le conteneur (une seule fois)
docker run --name skillnest-db -e MYSQL_ROOT_PASSWORD=root -p 3306:3306 -v skillnest_data:/var/lib/mysql -d mysql:8.4

# Vérifier que le conteneur tourne
docker ps

# Redémarrer le conteneur (jours suivants)
docker start skillnest-db

# Ouvrir MySQL en interactif
docker exec -it skillnest-db mysql -u root -p --default-character-set=utf8mb4

# Exécuter un fichier SQL (Git Bash)
docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < schema.sql 
```

## Ordre d'exécution des scripts

Les 4 fichiers s'exécutent **dans cet ordre** sur une base vide :

```bash

docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < schema.sql
docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < seed.sql
docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < crud.sql
docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < queries.sql
```

- `schema.sql` : crée la base et les tables (repart de zéro avec DROP DATABASE IF EXISTS)

- `seed.sql` : insère 6 catégories et 25 cours

- `crud.sql` : INSERT, UPDATE, DELETE + 3 erreurs testées (en commentaire)

- `queries.sql` : toutes les requêtes de consultation et de statistiques

## Contraintes traduites

- `PRIMARY KEY` / `AUTO_INCREMENT` : identifiants
- `NOT NULL` / `NULL` : champs obligatoires / facultatifs
- `UNIQUE` : nom de catégorie unique
- `DEFAULT` : `langue='fr'`, `prix=0`, `inscrits=0`, `etat='brouillon'`, `cree_le=CURRENT_TIMESTAMP`
- `CHECK` : durée > 0, prix ≥ 0, note 0-5, inscrits ≥ 0
- `FOREIGN KEY` : `categorie_id` → `categories(id)`
- `ON DELETE RESTRICT` : impossible de supprimer une catégorie avec des cours
- `ON UPDATE CASCADE` : les cours suivent si l'id de catégorie change