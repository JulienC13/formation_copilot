# EcoTrack — Informations projet et suivi des fonctionnalités

## 1. Informations du projet

### 1.1 Présentation du projet

EcoTrack est une plateforme SaaS B2B dédiée à la mesure, l’analyse et la réduction de l’empreinte carbone des infrastructures informatiques des entreprises. Elle vise à aider les DSI et les directions RSE à piloter la sobriété numérique et à se conformer aux exigences réglementaires environnementales.

La solution suit la consommation énergétique des serveurs, postes de travail, équipements réseau et autres actifs IT pour produire des tableaux de bord décisionnels, mesurer les émissions et proposer des actions de réduction.

### 1.2 Objectif fonctionnel du MVP

Le MVP EcoTrack est conçu pour gérer :

- les entreprises clientes,
- les employés associés à ces sociétés,
- les actifs IT (laptops, serveurs, postes de travail, équipements réseau),
- l’historique de consommation énergétique journalière,
- et la traçabilité des affectations de matériel.

### 1.3 Fonctionnalités du produit

#### Gestion des entreprises

- Enregistrement des sociétés clientes.
- Identification par code société et pays.
- Statut actif / inactif.

Bénéfice : segmentation logique des données par client.

#### Gestion des employés

- Rattachement des collaborateurs à une entreprise.
- Numéro interne, email, date d’embauche et de départ.
- Suivi de l’état actif/inactif.

Bénéfice : association des utilisateurs aux matériels qu’ils utilisent.

#### Gestion des actifs IT

- Inventaire des serveurs, laptops, postes de travail, switchs et autres équipements.
- Informations techniques : fabricant, modèle, numéro de série, statut, localisation.

Bénéfice : centralisation du patrimoine informatique du client.

#### Historique d’affectation

- Suivi des périodes d’affectation d’un actif à un employé.
- Connaissance du matériel principal et des usages historiques.

Bénéfice : analyse de l’usage réel par employé et par équipement.

#### Consommation journalière

- Consommation électrique par jour.
- Usage CPU / mémoire.
- Flux réseau entrant / sortant.
- Estimation d’émissions CO2.

Bénéfice : base de calcul pour le reporting environnemental.

#### Dashboard et reporting

- Vue d’ensemble des KPIs de consommation.
- Analyse par entreprise, équipement et période.
- Évolution temporelle de la consommation et des émissions.

Bénéfice : pilotage de la Green IT par les décideurs.

#### Recommandations Green IT

- Identification des actifs les plus énergivores.
- Suggestions d’optimisation technique ou de gestion.

Bénéfice : transformation des données en actions concrètes.

### 1.4 Modèle relationnel

Le modèle principal repose sur :

- Company : entreprises clientes
- Employee : employés rattachés à une entreprise
- AssetType : type d’actif (serveur, laptop, poste de travail, réseau)
- Asset : actifs informatiques
- AssetAssignment : historique d’affectation entre un asset et un employé
- EnergyConsumptionDaily : consommation journalière de chaque actif

#### ERD Mermaid

```mermaid
erDiagram
    COMPANY ||--o{ EMPLOYEE : employs
    COMPANY ||--o{ ASSET : owns
    ASSET_TYPE ||--o{ ASSET : classifies
    EMPLOYEE ||--o{ ASSET_ASSIGNMENT : receives
    ASSET ||--o{ ASSET_ASSIGNMENT : assigned_to
    ASSET ||--o{ ENERGY_CONSUMPTION_DAILY : records

    COMPANY {
        int company_id PK
        nvarchar company_name
        nvarchar legal_name
        nvarchar company_code UK
        char country_code
        datetime2 created_at
        bit is_active
    }

    EMPLOYEE {
        bigint employee_id PK
        int company_id FK
        nvarchar employee_number
        nvarchar first_name
        nvarchar last_name
        nvarchar email
        date hire_date
        date termination_date
        bit is_active
        datetime2 created_at
    }

    ASSET_TYPE {
        tinyint asset_type_id PK
        nvarchar asset_type_code UK
        nvarchar asset_type_name
    }

    ASSET {
        bigint asset_id PK
        int company_id FK
        tinyint asset_type_id FK
        nvarchar manufacturer
        nvarchar model
        nvarchar serial_number
        nvarchar asset_name
        date purchase_date
        date warranty_end_date
        nvarchar status
        nvarchar location
        datetime2 created_at
    }

    ASSET_ASSIGNMENT {
        bigint assignment_id PK
        bigint asset_id FK
        bigint employee_id FK
        datetime2 assigned_from
        datetime2 assigned_to
        bit is_primary
        nvarchar notes
        datetime2 created_at
    }

    ENERGY_CONSUMPTION_DAILY {
        bigint consumption_id PK
        bigint asset_id FK
        date consumption_date
        decimal electricity_kwh
        decimal cpu_usage_pct
        decimal memory_usage_pct
        decimal network_rx_gb
        decimal network_tx_gb
        decimal estimated_co2_kg
        nvarchar source_system
        datetime2 created_at
    }
```

### 1.5 Données techniques de référence

Les éléments suivants sont associés au projet :

- Script DDL SQL Server : `backend/EcoTrack_DDL.sql`
- Visualisation ERD HTML : `docs/ERD_view.html`
- Données d’exemple : `backend/EcoTrack_sample_data.sql` (aussi dans EcoTrack_Data/)
- Fichiers associés : base SQL + données + documentation

### 1.6 Valeur métier du produit

EcoTrack permet de :

- réduire la consommation énergétique IT ;
- améliorer la traçabilité environnementale ;
- piloter un programme de Green IT avec des données fiables ;
- soutenir les DSI et les directions RSE dans les décisions de modernisation ;
- préparer la conformité aux réglementations environnementales ;
- réduire les coûts opérationnels liés à la consommation énergétique.

---

(Le document est conservé en version unique sous docs/EcoTrack_Project_Information.md)
