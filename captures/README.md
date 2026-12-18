# SkillNest — Base de données MySQL

## Présentation

SkillNest est une plateforme de formation en ligne qui propose des cours gratuits et payants dans plusieurs domaines : développement web, data science, design UX/UI, DevOps & Cloud, marketing digital et langues.

Ce dépôt contient la partie base de données du projet. Elle est conçue avec **MySQL** et peut être exécutée depuis la ligne de commande.

## Objectifs

- Organiser les cours par catégorie.
- Enregistrer les informations principales de chaque cours.
- Gérer le niveau, la langue, le prix et l'état de publication.
- Suivre les notes et le nombre d'inscrits.
- Préparer des requêtes de consultation et des statistiques.

## Structure des fichiers

| Fichier | Rôle |
|---|---|
| `schema.sql` | Supprime et recrée la base `skillnest`, puis crée les tables. |
| `seed.sql` | Insère les catégories et les données de démonstration. |
| `queries.sql` | Regroupe les requêtes de consultation et les statistiques. |
| `crud.sql` | Regroupe des exemples d'ajout, de modification et de suppression. |

## Modèle de données

La base contient deux tables :

### `categories`

| Colonne | Description |
|---|---|
| `id` | Identifiant unique, clé primaire auto-incrémentée. |
| `nom` | Nom de la catégorie, obligatoire et unique. |
| `description_` | Description de la catégorie. |
| `date_creation` | Date de création, avec la date du jour par défaut. |

### `courses`

| Colonne | Description |
|---|---|
| `id` | Identifiant unique, clé primaire auto-incrémentée. |
| `titre` | Titre du cours. |
| `description_courte` | Présentation courte du cours. |
| `formateur` | Nom du formateur. |
| `niveau` | `debutant`, `intermediaire` ou `avance`. |
| `langue` | `fr`, `ar` ou `en` ; valeur par défaut : `fr`. |
| `duree_heures` | Durée du cours en heures. |
| `prix` | Prix du cours ; valeur par défaut : `0.00`. |
| `note` | Note comprise entre 0 et 5 ; peut être `NULL`. |
| `nbr_inscrits` | Nombre d'inscrits ; valeur par défaut : `0`. |
| `etat` | `publie` ou `brouillon` ; valeur par défaut : `brouillon`. |
| `date_publication` | Date de publication ; peut être `NULL`. |
| `categorie_id` | Clé étrangère vers `categories.id`. |

### Relation

Une catégorie peut contenir plusieurs cours, tandis qu'un cours appartient à une seule catégorie : **relation 1:N**.

La clé étrangère `fk_course_category` applique les règles suivantes :
- `ON DELETE RESTRICT` : empêche la suppression d'une catégorie encore utilisée par des cours.
- `ON UPDATE CASCADE` : répercute la modification de l'identifiant de catégorie dans les cours associés.

## Contraintes et intégrité des données

Le schéma utilise notamment :
- `PRIMARY KEY` pour identifier chaque ligne.
- `AUTO_INCREMENT` pour générer les identifiants.
- `NOT NULL` pour les champs obligatoires.
- `UNIQUE` pour empêcher les doublons de noms de catégories.
- `DEFAULT` pour définir des valeurs par défaut.
- `ENUM` pour limiter certaines colonnes à des valeurs autorisées.
- `CHECK` pour contrôler la durée, le prix, la note et le nombre d'inscrits.
- `FOREIGN KEY` pour garantir la relation entre les cours et les catégories.

## Installation et exécution

### Prérequis

- Docker avec le conteneur MySQL `skillnest-db` démarré, ou un serveur MySQL accessible.
- Le client MySQL en ligne de commande.
- Les quatre fichiers SQL du projet.

### 1. Copier les fichiers dans le conteneur

Depuis le dossier contenant les fichiers :

```bash
docker cp schema.sql skillnest-db:/tmp/schema.sql
docker cp seed.sql skillnest-db:/tmp/seed.sql
docker cp queries.sql skillnest-db:/tmp/queries.sql
docker cp crud.sql skillnest-db:/tmp/crud.sql
```

### 2. Se connecter à MySQL

```bash
docker exec -it skillnest-db mysql -u root -p
```

Saisissez le mot de passe MySQL lorsque le client le demande.

### 3. Créer la base et les tables

Dans le client MySQL :

```sql
SOURCE /tmp/schema.sql;
```

> Attention : `schema.sql` commence par `DROP DATABASE IF EXISTS skillnest`. Son exécution supprime puis recrée la base `skillnest`. Les données déjà présentes dans cette base seront donc perdues.

### 4. Insérer les données de démonstration

```sql
SOURCE /tmp/seed.sql;
```

### 5. Vérifier les données

```sql
USE skillnest;

SHOW TABLES;

SELECT * FROM categories;
SELECT * FROM courses;
```

### 6. Exécuter les fichiers de requêtes

```sql
SOURCE /tmp/queries.sql;
SOURCE /tmp/crud.sql;
```

Dans l'état actuel des fichiers fournis, les exemples SQL de `queries.sql` et `crud.sql` sont précédés de `--` : ils sont donc commentés et ne s'exécutent pas automatiquement. Pour lancer une requête, retirez les marqueurs de commentaire `--` de l'instruction concernée, puis exécutez-la.

## Requêtes prévues

Le fichier `queries.sql` contient des exemples portant notamment sur :
- l'affichage des cours ;
- le filtrage selon l'état, le prix, le niveau et la langue ;
- l'utilisation de `BETWEEN`, `LIKE` et `IN` ;
- le tri avec `ORDER BY` et la limitation avec `LIMIT` ;
- la recherche des valeurs `NULL` ;
- les agrégations avec `COUNT`, `AVG`, `ROUND`, `MAX`, `MIN` et `SUM` ;
- le regroupement avec `GROUP BY` et le filtrage des groupes avec `HAVING`.

Le fichier `crud.sql` contient des exemples commentés pour :
- ajouter un cours ;
- publier un cours ;
- incrémenter le nombre d'inscrits ;
- appliquer une réduction sur les cours d'une catégorie ;
- supprimer un cours.

## Remarques

- Les fichiers `queries.sql` et `crud.sql` sont des supports de requêtes : leurs instructions sont actuellement commentées.
- Le schéma fourni ne définit pas de contrainte `UNIQUE` sur `courses.titre`.
- Le champ `date_publication` est nullable, ce qui permet de représenter un cours en brouillon sans date de publication.
- Le chiffre d'affaires calculé dans les requêtes est une estimation théorique basée sur `prix * nbr_inscrits`.

## Technologies

- MySQL
- SQL
- Docker
- MySQL Command Line Client
