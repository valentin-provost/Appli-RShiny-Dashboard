#### ------------------------------------
#### Fichier ui.R : interface utilisateur
#### ------------------------------------

dashboardPage(
  skin = "blue",
  dashboardHeader( title = "Jeux Olympiques", titleWidth = 400 ), #titre du dashboard
  dashboardSidebar(#création de la side barre du dashboard
    h2("Choix des filtres"),
    sidebarMenu(menuItem("Table",tabName = "Table",icon = icon("table")), #création de l'onglet Table dans la sidebar
                menuItem("Stat",tabName = "Stat",icon = icon("database")),#création de l'onglet Stat dans la sidebar
                menuItem("Graph",tabName = "Graph",icon = icon("chart-simple"))),#création de l'onglet Graph dans la sidebar
    
    radioButtons("choix_saison", label = h3("Saison"),choices = list("Hiver"= "W", "Été"="S"),selected = "S"), 
    #affichage du choix entre hiver et été pour choisir si on veut analyser les jo d'hiver ou été
    checkboxGroupInput("sexe", label = h3("Sexe"),choices = list("F"=1, "H"=2),inline=TRUE,selected = 1),
    # affichage du choix entre homme et femme
    actionButton("run",label=" Valider",icon("rotate-right")),
    #création d'un bouton de rafraichissement des données
    
    
    # Si choix = nuage de point
    conditionalPanel(
      condition = "input.plotType == 'Nuage de point'"
      ),
      # Si choix = boxplot
      conditionalPanel(
        condition = "input.plotType == 'Boxplot'"
    ),
    #Affichage de la variable 2 = oui
    conditionalPanel(
      condition = "input.affi_var2 == 'Oui'"
    ),
    # Si choix = Non
    conditionalPanel(
      condition = "input.affi_var2 == 'Non'"
    )

  ), #slidebar fermeture

  dashboardBody(
    tabItems(
      tabItem(tabName ="Graph",
              box(selectInput("var", label = "Variable:", choices = list("Age", "Taille" = "Height","Poids"="Weight"), selected = "Age"),width = 12,background ="blue" ),
              conditionalPanel(
                condition = "input.bivar_bouton == '1'",box(selectInput("var2", label = "2ème Variable :", choices = list("Année"= "Year", "Médaille" = "Medal"), selected = "Year"),width = 12,background ="blue" ),
              ),
              
              box(radioButtons(inputId = "plotType", label = "Type de graphique:",
                          choices = c("Histogramme", "Boxplot"),selected = "Histogramme"
              ),width = 12,background ="blue" ),
              
      conditionalPanel(
        condition = "input.plotType == 'Boxplot'",box(checkboxInput("bivar_bouton", label = "Analyse bivarié", value = FALSE),width = 12,background ="blue")),
      box(plotOutput("choixplot"),width = 12,background ="blue" ),
      #affichage du graphique ( box-plot) avec 3 filtres possibles
      ),
      tabItem(tabName ="Stat", 
               box(verbatimTextOutput("summary"),width = 12,background ="blue" ), #affichage du résumé
              fluidRow(
                 valueBox(textOutput("age_moyenne_box"), "Âge moyen", icon = icon("calendar-days"),width = 5,color="blue"),
                 valueBoxOutput("AgeBox"),), #ajout de 2 icônes calendrier avec l'âge moyen des athlètes et des athlètes Américains
              fluidRow(
                   valueBox(textOutput("age_moyenne_usa_box"), "Âge moyen des Américains", icon = icon("calendar-days"),color="blue",width = 5),
                   valueBoxOutput("AgeBox2"),)),
              
      tabItem(tabName ="Table",box(sliderInput("nb_ligne", label = h3("Choix du nombre de lignes"), min = 2, max = 10, value = 5 ),width = 12,background ="blue" ), 
               box(tableOutput("tableau"),width = 12,background ="blue" ),) #slider permettant de choisir le nombre de lignes du tableau à afficher
      ),
    )
  )

