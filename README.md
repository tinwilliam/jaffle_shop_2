![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=for-the-badge&logo=databricks&logoColor=white)
![dbt Fusion](https://img.shields.io/badge/dbt_Fusion-FF694B?style=for-the-badge&logo=dbt&logoColor=white)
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


## Structure du projet

```text
jaffle_shop_2/
├── analyses/
├── macros/
├── models/
├── seeds/
├── snapshots/
├── tests/
├── dbt_project.yml
├── packages.yml
└── profiles.example.yml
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
| `dbt docs generate` | Génère la documentation du projet dbt. |
| `dbt docs serve` | Lance un serveur local pour consulter la documentation. |

## Objectifs pédagogiques

- Découvrir dbt.
- Organiser un projet SQL.
- Mettre en œuvre une architecture Medallion.
- Utiliser les tests, macros et fichiers YAML.
- Connecter dbt à Databricks.
