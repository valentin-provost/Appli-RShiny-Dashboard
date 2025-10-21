#### ----------------------------
#### CONTENU DU FICHIER global.R 
#### ----------------------------

## PACKAGES UTILES
library(shiny)
library(tidyverse)
library(shinythemes)
library(shinydashboard)
## FONCTIONS UTILES

## IMPORT et PREPARATION DES DONNEES
jodonnees<- read.csv("Data/olympicGames_1998-2016.csv", sep=";", stringsAsFactors=TRUE)


jodonnees$Sex = as.factor(jodonnees$Sex )