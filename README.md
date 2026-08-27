# EcoTrack

EcoTrack est une plateforme SaaS B2B dédiée à l’analyse, la mesure et la réduction de l’empreinte carbone de l’infrastructure informatique des entreprises. Elle cible les DSI, les directions RSE et les équipes de pilotage environnemental qui doivent répondre aux obligations réglementaires (ex. CSRD) et améliorer leurs pratiques de Green IT.

Le projet est construit comme un MVP fonctionnel avec :

- une architecture documentaire claire,
- un modèle relationnel SQL Server pour les entreprises, employés, assets IT et historique de consommation,
- un front-end de démonstration orienté dashboard,
- un système d’orchestration multi-agents pour le suivi des tâches et la spécialisation fonctionnelle,
- des workflows CI/CD et des conventions de sécurité / qualité.

## Objectif du produit

EcoTrack permet de :

- agréger les données de consommation énergétique des serveurs, postes de travail et équipements réseau,
- suivre l’usage des actifs IT sur la base d’unités et d’historiques journaliers,
- visualiser des KPI environnementaux et énergétiques,
- identifier des leviers d’optimisation pour réduire l’empreinte numérique,
- fournir une base de données structurée pour le reporting interne/externe et les obligations réglementaires.

## Architecture du dépôt

```text
formation_copilot/
├── .copilotignore
├── .github/
│   ├── agents/
│   │   ├── DevExpertJava.agent.md
│   │   ├── Security Agent Review.agent.md
│   │   ├── api-contract.agent.md
│   │   ├── cicd-agent.md
│   │   ├── orchestrator.agent.md
│   │   ├── orchestrator_instructions.md
│   │   ├── refactor.agent.md
│   │   └── unit-tester.agent.md
│   ├── skills/
│   │   ├── devops-engineer/
│   │   │   ├── README.md
│   │   │   ├── SKILL.md
│   │   │   └── supporting-files/
│   │   ├── frontend-ui/
│   │   │   └── SKILL.md
│   │   └── sql-optimization/
│   │       └── SKILL.md
│   └── workflows/
│       └── ci.yml
├── backend/
│   ├── EcoTrack_DDL.sql
│   ├── EcoTrack_sample_data.sql
│   └── other SQL-related assets
├── db/
│   └── database project or SQL assets
├── design/
│   ├── DESIGN.md
│   ├── code.html
│   └── visual references
├── docs/
│   ├── EcoTrack_Project_Information.md
│   ├── EcoTrack_ERD.mmd
│   └── supporting project documentation
├── frontend/
│   ├── index.html
│   ├── reports.html
│   ├── settings.html
│   ├── app.js
│   └── sample_data.json
├── reports/
│   └── runtime generated reports / validation outputs
├── README.md
└── package or app-specific metadata
```

## Dossiers clés

### .github/

Contient la configuration d’orchestration de l’agent, les skills spécialisés et les workflows GitHub Actions.

- `agents/` : définitions des agents spécialisés (orchestrateur, Java, tests, sécurité, refactor, CI/CD, API, etc.).
- `skills/` : compétences réutilisables et règles de conception / optimisation.
- `workflows/` : pipeline CI continus.

### backend/

Contient le modèle de données SQL Server et les scripts d’initialisation.

- `EcoTrack_DDL.sql` : script complet de création du schéma relationnel.
- `EcoTrack_sample_data.sql` : données d’exemple pour peupler le système.

### design/

Contient la référence visuelle et le système de design du produit.

- `DESIGN.md` : tokens de design, style, palette, composants, grille.
- `code.html` : maquette décorative / référence visuelle.

### frontend/

Contient le front de démonstration sur lequel le dashboard EcoTrack a été construit.

- `index.html` : dashboard principal
- `reports.html` : vue reporting / analyse
- `settings.html` : configuration / paramètres
- `app.js` : logique de rendu et données d’exemple
- `sample_data.json` : jeu de données mock pour le démonstration

### docs/

Documentation du projet et schéma Mermaid.

- `EcoTrack_Project_Information.md` : résumé du produit, fonctionnalités et plan de suivi
- `EcoTrack_ERD.mmd` : diagramme entité-association Mermaid

### reports/

Emplacement prévu pour les exports et rapports de validation, tests, exports, ou captures de résultats.

## Modèle relationnel

Le MVP EcoTrack repose sur un modèle SQL Server orienté entité. Les objets principaux sont :

- `Company` : entreprise cliente
- `Employee` : employé lié à une entreprise
- `Asset` : bien IT (ordinateur portable, serveur, routeur, poste de travail, etc.)
- `AssetAssignment` : historique d’affectation des assets aux employés / unités / sites
- `DailyConsumption` : historique journalier de consommation énergétique

Le schéma a été pensé pour :

- garantir l’intégrité référentielle,
- supporter les historiques d’affectation,
- tracer la consommation sur base journalière,
- optimiser les lectures fréquentes par des index non clusterisés.

## Principales fonctionnalités MVP

### Gestion des entreprises clientes

- enregistrement des sociétés clientes,
- suivi des informations de base et du périmètre d’activité,
- gestion des ressources/SaaS associées.

### Gestion des employés

- association des employés aux entreprises,
- historique des affectations,
- support des rôles et des responsabilités vis-à-vis des actifs IT.

### Gestion des assets IT

- typologie des actifs (laptop, serveur, périphérique réseau, poste de travail, etc.),
- métadonnées de référence (nom, type, modèle, emplacement, date d’acquisition),
- historique de rattachement ou d’assignation.

### Historique de consommation quotidienne

- capture journalière des consommations énergétiques,
- suivi par asset et par entreprise,
- prise en charge du reporting de performance et de tendances.

## Frontend

Le front est organisé en pages cohérentes sur le même design système :

- Dashboard principal avec bilan et KPI,
- page Reports pour les tendances de performance,
- page Settings pour les paramètres internes,
- navigation commune inspirée du design fourni dans `design/`.

L’objectif est de rester aligné avec la charte visuelle Rooted Growth :

- palette verte / sage / mint,
- cartes arrondies,
- sidebar latérale,
- header sticky,
- composants cohérents,
- style inspiré de la maquette de référence.

## CI/CD

Le dépôt inclut un workflow GitHub Actions :

- `.github/workflows/ci.yml`

Ce workflow est conçu pour :

- checkout du code,
- setup Java,
- cache Maven / Gradle,
- build du projet Java,
- exécution des tests,
- collecte des artefacts SQL et de build,
- publication des artefacts pour la suite de pipeline.

## Sécurité et qualité

Le dépôt inclut également un fichier `.copilotignore` pour empêcher l’indexation de fichiers sensibles ou non pertinents par l’agent Copilot :

- .env, secrets et credentials,
- build outputs,
- logs et caches,
- métadonnées IDE,
- fichiers de dépendances générés.

## Stack et outils attendus

Le projet a été conçu avec une logique multi-techno et multi-agent :

- SQL Server / scripts DDL
- Java / Maven ou Gradle selon le projet réel
- front-end maîtrisé via HTML, JS, Tailwind (ou intégration front design-driven)
- GitHub Actions pour CI/CD
- agents spécialisés sous `.github/agents`

## Démarrage rapide

1. Cloner le dépôt.
2. Vérifier la structure dans `backend/` et `frontend/`.
3. Importer le script SQL dans un environnement SQL Server ou compatible.
4. Ouvrir le front-end localement pour visualiser le dashboard.
5. Vérifier le workflow GitHub Actions pour les validations automatiques.

## Évolutions possibles

Le projet peut évoluer vers :

- intégration de sources de données réelles (API, capteurs, outils de monitoring),
- ajout de rôle / permission / sécurité applicative,
- flux de reporting avancé,
- tableaux de bord multi-entreprises et multi-sites,
- intégration de données de consommation plus fines (temps réel / horaire),
- scénarios d’optimisation Green IT, recommandations automatisées.

## Contributeurs et responsabilités

Le dépôt est pensé pour une organisation de travail multi-agent :

- orchestrateur : planification et coordination,
- DevExpertJava : code métier et Java,
- Unit-Tester-Agent : tests,
- Refactor-Agent : qualité logicielle,
- Security-Review-Agent : revue de sécurité,
- API-Contract-Agent : contrats et API,
- CICD-Agent : pipelines et automatisation,
- spécialisés Frontend / SQL / DevOps selon les tâches.

## Licence et conventions

Le dépôt et ses scripts doivent être utilisés dans le cadre de la gouvernance interne du projet. Les règles de secrets, de sécurité et de production doivent être respectées avant tout déploiement.

---

EcoTrack est un MVP orienté démonstration, architecture technique et design produit. Il est conçu pour évoluer vers une plateforme SaaS plus complète avec reporting réglementaire, analyse carbone, diagnostics Green IT et gestion de flotte informatique.
