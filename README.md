# Projet R Shiny : Dashboard des Jeux Olympiques (1998-2016)

Cette application [Shiny](https://shiny.rstudio.com/) (construite avec `shinydashboard`) est un tableau de bord interactif pour l'exploration des données des athlètes des Jeux Olympiques d'hiver et d'été, de 1998 à 2016.

Ce projet a été réalisé dans le cadre du cours SAE 402.

## 🚀 Fonctionnalités

L'application permet aux utilisateurs de filtrer et de visualiser les données des JO à travers trois onglets principaux :

### Filtres principaux
* **Saison** : Choix entre les Jeux d'Hiver ("W") ou d'Été ("S").
* **Sexe** : Sélection de "F" (Femme) ou "H" (Homme).
* **Valider** : Un bouton d'action pour appliquer les filtres et mettre à jour les visualisations.

### Onglets de l'application
1.  **Table (Tableau)**
    * Affiche un aperçu des données brutes filtrées.
    * Un curseur (`sliderInput`) permet de choisir le nombre de lignes à afficher (de 2 à 10).

2.  **Stat (Statistiques)**
    * Affiche un résumé statistique complet (`summary()`) des données filtrées.
    * Présente des indicateurs clés (`valueBox`) :
        * L'âge moyen de tous les athlètes sélectionnés.
        * L'âge moyen spécifique des athlètes de l'équipe "United States".

3.  **Graph (Graphique)**
    * Permet de visualiser les données sous forme d'**Histogramme** ou de **Boxplot**.
    * L'utilisateur peut choisir la variable à analyser (`input$var`).
    * Une case à cocher "Analyse bivarié" est disponible pour le Boxplot.

## 🛠️ Structure du Projet et Technologies

Cette application est construite en R et Shiny, en utilisant une structure de fichiers séparés :

* **`global.R`** : Charge les bibliothèques (`shiny`, `tidyverse`, `shinythemes`, `shinydashboard`) et importe le jeu de données principal (`olympicGames_1998-2016.csv`).
* **`ui.R`** : Définit l'interface utilisateur à l'aide de `shinydashboard`, incluant la barre latérale, les onglets et les widgets interactifs.
* **`server.R`** : Contient la logique serveur, les éléments réactifs (`reactive()`) pour filtrer les données et les fonctions `render()` pour générer les sorties (tableaux, graphiques, etc.).

## 📂 Données

Pour que l'application fonctionne, le fichier `olympicGames_1998-2016.csv` doit être placé dans un sous-dossier nommé `Data/`.

## ▶️ Comment Lancer l'Application

1.  Assurez-vous que toutes les bibliothèques listées dans `global.R` sont installées.
2.  Placez le fichier de données CSV dans le dossier `Data/`.
3.  Ouvrez R dans le répertoire principal du projet.
4.  Exécutez la commande :
    ```R
    shiny::runApp()
    ```
