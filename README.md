# data_warehouse_project
📌 Project Overview
Ce projet consiste en la conception et l'implémentation d'un Data Warehouse (DWH) moderne et scalable en utilisant SQL Server. L'objectif est de consolider des données provenant de deux systèmes sources différents (ERP et CRM) pour fournir une source de vérité unique ("Single Source of Truth") permettant une analyse décisionnelle avancée.

🏗️ Architecture & Methodology
Le projet suit l'Architecture Medallion, garantissant une séparation claire des préoccupations (SoC) et une traçabilité totale des données :

Bronze Layer (Raw): Ingestion des données brutes depuis des fichiers CSV (ERP & CRM) via des processus de chargement "Full Load".

Silver Layer (Cleansed): Nettoyage, normalisation et enrichissement des données pour garantir leur qualité et leur intégrité.

Gold Layer (Curated): Modélisation dimensionnelle (Star Schema) optimisée pour le reporting et la visualisation de données.

📋Project Specifications
D'après l'analyse des besoins, le système respecte les contraintes suivantes :

Data Sources : Importation de fichiers CSV depuis les systèmes ERP et CRM.

Data Quality : Nettoyage et résolution des incohérences avant l'analyse.

Integration : Fusion des sources dans un modèle de données unique et "user-friendly".

Scope : Focus sur les données les plus récentes (pas d'historisation complexe requise pour cette phase).

Documentation : Documentation claire du modèle pour supporter les équipes business et analytics.

🛠️ Tech Stack
Database: Microsoft SQL Server (2025)

Management Tools: SQL Server Management Studio (SSMS)

Version Control: Git & GitHub

Project Management: Notion (Agile Methodology)

🎯 Key Objectives
Intégration de données multi-sources.

Mise en place de processus ETL (Extract, Transform, Load).

Modélisation de données (Data Modeling) orientée business.

Garantie de la scalabilité et de la maintenabilité du système.
