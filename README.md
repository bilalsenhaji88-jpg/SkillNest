# SkillNest — Documentation de la base de données

## 1. Présentation du projet

**SkillNest** est une plateforme de formation en ligne qui propose des cours gratuits et payants dans plusieurs domaines : développement web, Data Science, design UX/UI, DevOps & Cloud, marketing digital et langues.

Cette partie du projet concerne la conception et la gestion de la base de données relationnelle avec MySQL. Elle permet d'organiser les catégories, d'enregistrer les cours et de préparer des opérations CRUD ainsi que des requêtes de consultation et de statistiques.

## 2. Technologies utilisées

- **MySQL** : système de gestion de base de données relationnelle.
- **SQL** : langage utilisé pour créer les tables, insérer et manipuler les données et interroger la base.
- **Docker** : exécution de MySQL dans un conteneur isolé.
- **MySQL Command Line Client** : connexion et exécution des scripts depuis le terminal.

## 3. Informations et types des tables

La base de données s'appelle `skillnest` et contient deux tables : `categories` et `courses`.

### 3.1 Table `categories`

| Colonne | Type SQL | Contraintes / rôle |
|---|---|---|
| `id` | `INT` | Clé primaire (`PRIMARY KEY`), auto-incrémentée (`AUTO_INCREMENT`). |
| `nom` | `VARCHAR(100)` | Obligatoire (`NOT NULL`) et unique (`UNIQUE`). |
| `description_` | `TEXT` | Description de la catégorie ; nullable. |
| `date_creation` | `DATE` | Obligatoire ; valeur par défaut : `CURRENT_DATE`. |

### 3.2 Table `courses`

| Colonne | Type SQL | Contraintes / rôle |
|---|---|---|
| `id` | `INT` | Clé primaire (`PRIMARY KEY`), auto-incrémentée (`AUTO_INCREMENT`). |
| `titre` | `VARCHAR(150)` | Obligatoire (`NOT NULL`). |
| `description_courte` | `TEXT` | Obligatoire (`NOT NULL`). |
| `formateur` | `VARCHAR(100)` | Obligatoire (`NOT NULL`). |
| `niveau` | `ENUM('debutant', 'intermediaire', 'avance')` | Obligatoire ; limite le niveau aux trois valeurs indiquées. |
| `langue` | `ENUM('fr', 'ar', 'en')` | Obligatoire ; valeur par défaut : `'fr'`. |
| `duree_heures` | `DECIMAL(5,2)` | Obligatoire ; `CHECK (duree_heures > 0)`. |
| `prix` | `DECIMAL(10,2)` | Obligatoire ; défaut `0.00` ; `CHECK (prix >= 0)`. |
| `note` | `DECIMAL(2,1)` | Nullable ; `CHECK (note >= 0 AND note <= 5)`. |
| `nbr_inscrits` | `INT` | Obligatoire ; défaut `0` ; `CHECK (nbr_inscrits >= 0)`. |
| `etat` | `ENUM('publie', 'brouillon')` | Obligatoire ; défaut `'brouillon'`. |
| `date_publication` | `DATE` | Nullable. |
| `categorie_id` | `INT` | Obligatoire ; clé étrangère vers `categories(id)`. |

### 3.3 Relation entre les tables

La relation entre `categories` et `courses` est de type **1:N (un-à-plusieurs)** :

- Une catégorie peut contenir plusieurs cours.
- Un cours appartient à une seule catégorie.

La clé étrangère `fk_course_category` référence `categories(id)` avec `ON DELETE RESTRICT` et `ON UPDATE CASCADE`. La suppression d'une catégorie encore utilisée est ainsi empêchée, tandis que la modification de son identifiant est répercutée sur les cours associés.

## 4. Commandes Docker et MySQL utilisées

### 4.1 Vérifier et démarrer le conteneur

```bash
docker ps
docker ps -a
docker start skillnest-db
```

`docker start` est utilisé si le conteneur existe déjà mais qu'il est arrêté.

Si le conteneur n'a pas encore été créé, voici un exemple de création. Remplacer `VOTRE_MOT_DE_PASSE` par le mot de passe choisi :

```bash
docker run --name skillnest-db \
  -e MYSQL_ROOT_PASSWORD=VOTRE_MOT_DE_PASSE \
  -d mysql:8.0
```

### 4.2 Copier les scripts SQL dans le conteneur

Depuis le dossier contenant les fichiers, en adaptant les noms si les fichiers ont été renommés :

```bash
docker cp schema(3).sql skillnest-db:/tmp/schema.sql
docker cp seed(3).sql skillnest-db:/tmp/seed.sql
docker cp queries(2).sql skillnest-db:/tmp/queries.sql
docker cp crud(3).sql skillnest-db:/tmp/crud.sql
```

### 4.3 Se connecter à MySQL

```bash
docker exec -it skillnest-db mysql -u root -p
```

Saisir le mot de passe MySQL lorsque le client le demande.

### 4.4 Commandes MySQL de vérification

```sql
SHOW DATABASES;
USE skillnest;
SHOW TABLES;
DESCRIBE categories;
DESCRIBE courses;
SELECT * FROM categories;
SELECT * FROM courses;
```

Pour quitter le client :

```sql
EXIT;
```

## 5. Ordre d'exécution des scripts

Exécuter les scripts dans l'ordre suivant :

| Ordre | Fichier | Rôle |
|---:|---|---|
| 1 | `schema.sql` | Supprime puis recrée la base `skillnest` et crée les deux tables. |
| 2 | `seed.sql` | Insère les catégories et les cours de démonstration. |
| 3 | `queries.sql` | Contient les requêtes de sélection, filtrage, tri et statistiques. |
| 4 | `crud.sql` | Contient les exemples d'insertion, de modification et de suppression. |

Après avoir copié les fichiers dans `/tmp`, exécuter depuis le client MySQL :

```sql
SOURCE /tmp/schema.sql;
SOURCE /tmp/seed.sql;
SOURCE /tmp/queries.sql;
SOURCE /tmp/crud.sql;
```

**Attention :** `schema.sql` commence par `DROP DATABASE IF EXISTS skillnest;`. Son exécution supprime la base existante et toutes les données qu'elle contient avant de la recréer.

## 6. Contenu des scripts SQL

- **`schema.sql`** : création de la base, des tables, des clés et des contraintes.
- **`seed.sql`** : insertion des six catégories et des cours de démonstration.
- **`queries.sql`** : exemples de `SELECT`, `WHERE`, `BETWEEN`, `LIKE`, `IN`, `ORDER BY`, `LIMIT`, `IS NULL`, fonctions d'agrégation (`COUNT`, `AVG`, `ROUND`, `MAX`, `MIN`, `SUM`), `GROUP BY` et `HAVING`.
- **`crud.sql`** : exemples d'opérations `INSERT`, `UPDATE` et `DELETE`.

**État actuel des fichiers :** dans `queries.sql` et `crud.sql`, les instructions SQL sont précédées de `--`. Elles sont donc commentées et ne sont pas exécutées par `SOURCE`. Pour exécuter une instruction, retirer les marqueurs de commentaire de cette instruction, puis relancer le script ou exécuter la requête directement dans le client MySQL.
