![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=for-the-badge&logo=databricks&logoColor=white)
![dbt](https://img.shields.io/badge/dbt_-FF694B?style=for-the-badge&logo=dbt&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![YAML](https://img.shields.io/badge/YAML-CB171E?style=for-the-badge&logo=yaml&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-Versioning-181717?logo=github&logoColor=white)

# Jaffle Shop – Projet dbt & Databricks

## Présentation

Ce projet a été réalisé dans le cadre de mon apprentissage de dbt et de la transformation de données sur Databricks.

Il s'appuie sur le jeu de données Jaffle Shop et met en œuvre une architecture de données en trois couches : Bronze, Silver et Gold.

## Architecture du projet : Medallion

Le projet suit une architecture Medallion organisée en trois couches :

- **Bronze** : données brutes issues des sources.
- **Silver** : données nettoyées et structurées.
- **Gold** : données préparées pour les besoins analytiques.

```mermaid
flowchart LR
    A[Sources de données] --> B[Bronze]
    B --> C[Silver]
    C --> D[Gold]
    D --> E[Analyses et reporting]

    subgraph Databricks
        B
        C
        D
    end

    style B fill:#CD7F32,color:#fff,stroke:#8B5A2B
    style C fill:#A7A9AC,color:#000,stroke:#707070
    style D fill:#E5B80B,color:#000,stroke:#B8860B
```

## Rôle des dossiers du projet

|Dossier |	Rôle|
|---|---|
|`models/`	| Coeur du projet dbt. Contient les fichiers SQL qui transforment les données et construisent les tables ou vues dans Databricks.|
|`models/bronze/`	|Première couche : récupération et préparation initiale des données sources.|
|`models/silver/`	|Deuxième couche : nettoyage, normalisation et contrôles des données.|
|`models/gold/` |Dernière couche : données préparées pour les analyses et les usages métier.|
|`macros/` |Contient des blocs SQL réutilisables écrits avec Jinja. Ils évitent de répéter la même logique dans plusieurs modèles.|
|`seeds/`	|Contient des fichiers CSV statiques que dbt peut charger dans Databricks, par exemple des tables de correspondance ou de référence.|
|`tests/`	|Contient les tests personnalisés en SQL permettant de vérifier des règles de qualité des données.|
|`analyses/`	|Contient des requêtes SQL exploratoires ou ponctuelles. Elles ne sont pas matérialisées comme des modèles dbt.|
|`snapshots/`	|Permet de conserver l'historique des changements de certaines données dans le temps.|


## Structure du projet


```text
jaffle_shop_2/
│
├── analyses/              # Requêtes SQL exploratoires
│
├── macros/                # Fonctions SQL/Jinja réutilisables
│
├── models/
│   ├── bronze/            # Préparation initiale
│   ├── silver/            # Nettoyage et normalisation
│   └── gold/              # Modèles métier et analytiques
│
├── seeds/                 # Données statiques CSV
│
├── snapshots/             # Historisation des données
│
├── tests/                 # Tests SQL personnalisés
│
├── dbt_project.yml        # Configuration dbt
├── packages.yml           # Dépendances dbt
├── package-lock.yml       # Versions verrouillées
├── profiles.example.yml   # Exemple de connexion
└── README.md              # Documentation du projet
```


## Configuration

1. Cloner le dépôt Git.
2. Installer dbt Fusion et disposer d'un environnement Databricks.
3. Configurer son profil dans `~/.dbt/profiles.yml`, en s'appuyant sur `profiles.example.yml`.
4. Adapter les paramètres à son workspace Databricks.

**Important :** les identifiants de connexion et les tokens ne doivent jamais être publiés dans le dépôt.

## Commandes d'exploitation dbt

Les commandes suivantes s'exécutent depuis la racine du projet dbt.

| Commande | Description |
|---|---|
| `dbt debug` | Vérifie la configuration du projet et la connexion à Databricks. |
| `dbt run` | Exécute les modèles dbt et matérialise les transformations. |
| `dbt test` | Exécute les tests définis dans le projet. |
| `dbt build`| Construire les ressources sélectionnées et exécuter les tests associés|
| `dbt docs generate` | Génère la documentation du projet dbt. |
| `dbt docs serve` | Lance un serveur local pour consulter la documentation. |

## Objectifs pédagogiques

- Découvrir dbt.
- Organiser un projet SQL.
- Mettre en œuvre une architecture Medallion.
- Utiliser les tests, macros et fichiers YAML.
- Connecter dbt à Databricks.
