# data_warehouse_project

## 🚀 Exigences du Projet

### Construction du Data Warehouse (Ingénierie des Données)

#### Objectif
Développer un entrepôt de données moderne avec SQL Server pour consolider les données de ventes, permettant la production de rapports analytiques et une prise de décision éclairée.

#### Spécifications
- **Sources de données** : Importation des données depuis deux systèmes sources (ERP et CRM) fournis sous forme de fichiers CSV.
- **Qualité des données** : Nettoyage et résolution des problèmes de qualité des données avant l'analyse.
- **Intégration** : Fusion des deux sources dans un modèle de données unique et convivial, conçu pour les requêtes analytiques.
- **Périmètre** : Focus sur les données les plus récentes uniquement ; l'historisation des données n'est pas requise.
- **Documentation** : Fournir une documentation claire du modèle de données pour les équipes métier et analytique.

---

## 📌 Aperçu du Projet
Ce projet consiste en la conception et l'implémentation d'un Data Warehouse (DWH) moderne et scalable en utilisant SQL Server. L'objectif est de consolider des données provenant de deux systèmes sources différents (ERP et CRM) pour fournir une source de vérité unique ("Single Source of Truth") permettant une analyse décisionnelle avancée.

## 🏗️ Architecture & Méthodologie
Le projet suit l'**Architecture Medallion**, garantissant une séparation claire des préoccupations (SoC) et une traçabilité totale des données :

- **Couche Bronze (Brute)** : Ingestion des données brutes depuis des fichiers CSV (ERP & CRM) via des processus de chargement complet ("Full Load").
- **Couche Silver (Nettoyée)** : Nettoyage, normalisation et enrichissement des données pour garantir leur qualité et leur intégrité.
- **Couche Gold (Raffinée)** : Modélisation dimensionnelle (Schéma en étoile) optimisée pour le reporting et la visualisation de données.

## 📋 Spécifications du Projet
D'après l'analyse des besoins, le système respecte les contraintes suivantes :

- **Sources de données** : Importation de fichiers CSV depuis les systèmes ERP et CRM.
- **Qualité des données** : Nettoyage et résolution des incohérences avant l'analyse.
- **Intégration** : Fusion des sources dans un modèle de données unique et convivial.
- **Périmètre** : Focus sur les données les plus récentes (pas d'historisation complexe requise pour cette phase).
- **Documentation** : Documentation claire du modèle pour supporter les équipes métier et analytique.

## 🛠️ Stack Technique

| Outil                               | Utilisation                       |
| Microsoft SQL Server (2025)         | Base de données                   |
| SQL Server Management Studio (SSMS) | Gestion de la base de données     |
| Git & GitHub                        | Contrôle de version               |
| Notion                              | Gestion de projet (Méthode Agile) |

## 🎯 Objectifs Clés
- Intégration de données multi-sources.
- Mise en place de processus ETL (Extraction, Transformation, Chargement).
- Modélisation de données orientée métier.
- Garantie de la scalabilité et de la maintenabilité du système.
