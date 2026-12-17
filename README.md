#  Gestion de Catalogue d'Articles

##  Description

Ce projet consiste à concevoir et développer une base de données relationnelle permettant de gérer le catalogue d'articles d'une entreprise spécialisée dans la vente de produits.

L'objectif est de centraliser les informations relatives aux articles et aux catégories afin d'éviter les doublons, de réduire les erreurs de saisie et de faciliter la consultation et la gestion des données.

##  Objectifs du projet

- Analyser les besoins de l'entreprise.
- Identifier les entités, les attributs et les relations.
- Réaliser la modélisation avec MERISE et un diagramme ERD.
- Créer une base de données relationnelle.
- Garantir l'intégrité et la cohérence des données.
- Manipuler les données avec les opérations CRUD.
- Réaliser des requêtes SQL pour exploiter les informations.

##  Modélisation de la base de données

Le projet contient deux entités principales :

### 1. CATÉGORIE
- `id` : Identifiant unique (PK).
- `nom` : Nom de la catégorie (Unique).
- `description` : Description de la catégorie.

### 2. ARTICLE
- `id` : Identifiant unique (PK).
- `reference` : Référence unique de l'article.
- `nom` : Nom de l'article.
- `description` : Description de l'article.
- `prix_unitaire` : Prix unitaire.
- `quantite_stock` : Quantité disponible en stock.
- `date_creation` : Date de création.
- `id_categorie` : Clé étrangère (FK).

###  Relation entre les entités

Une catégorie peut contenir zéro ou plusieurs articles (0,N).

Un article appartient obligatoirement à une seule catégorie (1,1).

La relation entre CATÉGORIE et ARTICLE est de type **One-to-Many (1:N)**.

##  Technologies utilisées

- MySQL / MariaDB
- SQL
- phpMyAdmin
- XAMPP
- MERISE
- ERD

##  Fonctionnalités

### Gestion des catégories
- Ajouter une catégorie.
- Consulter une catégorie par son identifiant.
- Modifier le nom et la description.
- Supprimer une catégorie sans articles associés.

### Gestion des articles
- Ajouter un article et l'associer à une catégorie existante.
- Consulter un article par son identifiant.
- Modifier les informations d'un article.
- Modifier son prix, sa quantité ou sa catégorie.
- Supprimer un article par son identifiant.

### Requêtes SQL
- Afficher les articles avec leurs catégories.
- Filtrer les articles par catégorie.
- Rechercher les articles par prix.
- Identifier les articles en rupture de stock.
- Rechercher un article par mot-clé.
- Afficher les 5 articles les plus chers.
- Compter les articles par catégorie, y compris les catégories vides.
- Calculer le prix moyen par catégorie.
- Calculer la valeur totale du stock par catégorie.
- Afficher les catégories contenant plus de 3 articles.

##  Contraintes et intégrité des données

- Clés primaires (PRIMARY KEY).
- Clés étrangères (FOREIGN KEY).
- Références des articles uniques (UNIQUE).
- Noms des catégories uniques (UNIQUE).
- Prix et quantités obligatoirement positifs ou nuls (CHECK).
- Respect de l'intégrité référentielle.

##  Installation et utilisation

1. Installer XAMPP.
2. Démarrer Apache et MySQL.
3. Ouvrir phpMyAdmin.
4. Créer la base de données.
5. Exécuter le script SQL de création des tables.
6. Insérer les catégories et les articles.
7. Exécuter les différentes requêtes SQL pour tester la base de données.

##  Auteur

**Junior Web Developer**

Projet réalisé dans le cadre de la formation YouCode.