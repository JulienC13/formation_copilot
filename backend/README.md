# EcoTrack Carbon Engine

## Présentation

Le module `ecotrack-carbon` est un moteur Java dédié au calcul de l’empreinte carbone de l’infrastructure IT d’une entreprise. Il sert de base logicielle pour estimer la consommation et les émissions associées aux équipements, en particulier les serveurs et les laptops.

L’objectif est de calculer une estimation CO2e (kg CO2e) à partir des caractéristiques technologiques et des paramètres d’usage, puis d’agréger ces valeurs pour obtenir des indicateurs globaux utiles au reporting Green IT.

## Objectif métier

Ce moteur est conçu pour :

- calculer l’empreinte carbone annuelle d’un équipement ;
- comparer les actifs selon leur intensité carbone ;
- agréger les données pour une vue globale d’entreprise ;
- fournir les bases d’un reporting SaaS EcoTrack orienté décisionnel.

## Structure du projet

```text
ecotrack-carbon/
├── src/
│   └── main/
│       └── java/
│           └── com/
│               └── ecotrack/
│                   └── carbon/
│                       ├── demo/
│                       │   └── EcoTrackCarbonDemo.java
│                       ├── model/
│                       │   ├── Device.java
│                       │   ├── Laptop.java
│                       │   └── Server.java
│                       └── service/
│                           ├── CarbonCalculable.java
│                           └── CarbonAggregationService.java
└── README.md
```

## Classes et responsabilités

### `CarbonCalculable`
Interface de base qui impose le calcul de l’empreinte carbone pour n’importe quel équipement.

### `Device`
Classe abstraite commune à tous les appareils, contenant les données techniques partagées :

- identifiant,
- nom,
- heures d’usage annuelles,
- puissance en watts,
- facteur d’émission.

Elle centralise aussi la logique de calcul de base de la consommation électrique annuelle.

### `Server`
Modélise un serveur avec un facteur d’ajustement lié à la charge CPU. Le calcul tient compte d’un surcoût lorsque le serveur fonctionne sous charge élevée.

### `Laptop`
Modélise un laptop avec un facteur d’ajustement lié à la taille d’écran. Plus l’écran est grand, plus l’empreinte augmente légèrement.

### `CarbonAggregationService`
Service d’agrégation utilisé pour calculer :

- le total CO2e sur une liste d’équipements,
- la moyenne par appareil,
- le regroupement par type,
- le top des plus gros émetteurs.

## Calcul de base

La relation de calcul repose sur :

- puissance (W) x heures d’usage / 1000 = kWh
- kWh x facteur d’émission = kg CO2e

Les sous-classes Server et Laptop appliquent ensuite un coefficient d’ajustement spécifique à leur comportement.

## Exemple d’utilisation

Le projet contient une démo dans :

`src/main/java/com/ecotrack/carbon/demo/EcoTrackCarbonDemo.java`

Cette démo simule une liste fictive de serveurs et laptops, puis appelle les méthodes d’agrégation pour afficher :

- le total CO2e,
- la moyenne par appareil,
- les résultats groupés par type,
- les équipements les plus émetteurs.

## Prérequis

- Java 8+
- Un terminal ou IDE Java (IntelliJ, Eclipse, VS Code)

## Compilation Maven

Depuis le dossier `ecotrack-carbon` :

```bash
mvn clean package
```

## Exécution

### Option 1 : via Maven

```bash
mvn exec:java
```

### Option 2 : via le JAR généré

```bash
java -cp target/classes com.ecotrack.carbon.demo.EcoTrackCarbonDemo
```

### Option 3 : lancer le JAR final

```bash
java -jar target/ecotrack-carbon-1.0.0.jar
```

## Résultat attendu

Le programme produit un résumé du total et des agrégations, par exemple :

```text
=== EcoTrack - Carbon footprint summary ===
Total CO2e kg : 2,31
Average CO2e kg per asset : 0,46
```

## Cas d’usage actuel

Le moteur est actuellement orienté MVP et couvre les besoins suivants :

- estimation de la consommation d’un asset IT,
- agrégation de plusieurs actifs,
- comparaison par type de matériel,
- export vers un reporting ou un dashboard futur.

## Évolution possible

Ce module peut être étendu avec :

- un modèle d’utilisateur / entreprise,
- des facteurs d’émission par pays,
- des écrans de dashboard,
- un stockage SQL via JPA ou JDBC,
- un service REST pour exposer les résultats à l’application SaaS.
