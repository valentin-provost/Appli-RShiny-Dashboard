#### ------------------------------------
#### Fichier server.R : programme
#### ------------------------------------

shinyServer(function(input, output) { 
  
  # ajouter ici les éléments réactifs  exécutés coté serveur, en fonction des paramètres choisis par l'utilisateur 
  jodonnees_select <- reactive({input$run
    isolate({
    index = jodonnees$Season==input$choix_saison & jodonnees$Sex %in% input$sexe
    return(jodonnees[index,])
  })})
  
  output$summary <- renderPrint({summary(jodonnees_select())})
  output$tableau <- renderTable({ head(jodonnees_select(),n=input$nb_ligne)})
  

    
 
 
  #output$age_moyenne_text <- renderText({ paste("L'age moyen des athletes est :",round(mean(na.omit(jodonnees_select()$Age)),1), "ans")})
  #on a remplacé cette phrase par un icone avec un calendrier
  output$age_moyenne_box <- renderText({ paste(round(mean(na.omit(jodonnees_select()$Age)),1),"ans")})
  #output$age_moyenne_text_americains <- renderText({ paste("L'age moyen des athletes Américains est :",round(mean(na.omit(jodonnees_select()$Age[jodonnees_select()$Team=="United States"])),1), "ans")})
  #on a remplacé cette phrase par un icone avec un calendrier
  output$age_moyenne_usa_box <- renderText({ paste(round(mean(na.omit(jodonnees_select()$Age[jodonnees_select()$Team=="United States"])),1), "ans")})
  renderValueBox({
  output$AgeBox <- valueBox(
    )
  })
  renderValueBox({
    output$AgeBox2 <- valueBox(
    )
  })
  
  output$choixplot <- renderPlot({
    
    # histo
    if (input$plotType == "Histogramme") {
      
        hist(jodonnees_select()[,input$var],col="darkblue",xlab=input$var,main = "Histogramme")
      
      
      
      
      
    } else {
      #si boxplot
      if (input$plotType == "Boxplot") {
        if (input$bivar_bouton==FALSE){
          boxplot(jodonnees_select()[,input$var],
                  col="lightblue",
                  main="Boxplot",
                  ylab=input$var)
        }
        else {
          boxplot(jodonnees_select()[,input$var]~jodonnees_select()[,input$var2],
                  col="lightblue",
                  main="Boxplot",
                  ylab=input$var,
                  xlab = input$var2)
        }
      }
    }
    
  })

  
})
 # fin server

