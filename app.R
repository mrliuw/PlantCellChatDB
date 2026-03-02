library(shiny)
library(shinythemes)
library(shinydashboard)
library(DT)
library(tidyverse)

##########################################

interaction_list <- list()
interaction_list <- lapply(list.files(path = "data/", pattern = "\\.csv$", full.names = TRUE), read.csv, stringsAsFactors = FALSE)
names(interaction_list) <- gsub("\\.csv$", "", basename(list.files(path = "data/", pattern = "\\.csv$", full.names = TRUE)))

##########################################

ui <- fluidPage(
  tags$style("
    .navbar-nav {
      float: right;
    }
    /* 可选：调整导航栏的垂直对齐 */
    .navbar-nav > li > a {
      padding-top: 15px;
      padding-bottom: 15px;
    }
    /* 可选：自定义分割线样式 */
    .custom-hr {
      border: 0;
      height: 1px;
      background: #cccccc;
      margin: 20px 0;
    }
    /* 设置Show和Search栏的字体为Arial */
    .dataTables_wrapper .dataTables_length,
    .dataTables_wrapper .dataTables_filter,
    .dataTables_wrapper .dataTables_paginate .paginate_button,
    .dataTables_wrapper .dataTables_info{
      font-family: 'Arial', sans-serif;
      font-size: 14px;
    }
  "),
  imageOutput("headerImage", height = "auto"),
  navbarPage(
    title = NULL,
    theme = shinytheme("simplex"),
    tabPanel(title = h3("Home"),
             h3("Welcome to PlantCellChatDB!", style = "color: #000000;"),
             h4("PlantCellChatDB contain 12708 LR-pairs for 5 species", style = "color: #000000;"),
             # tags$hr(class = "custom-hr"),
             tags$div(style = "text-align: center;", imageOutput("PCCworkflow", height = "auto")),
             tags$hr(class = "custom-hr"),
             tags$div(style = "text-align: center;", imageOutput("p.species", height = "auto")),
             tags$hr(class = "custom-hr"),
             h5("email: jdluttzxr@gmail.com",style = "color: #000000;", align = "center")),
    tabPanel(h3("Download")),
    tabPanel(h3("Search"),
             fluidPage(
               fluidRow(
                 column(4, uiOutput("species")),
                 column(4, uiOutput("signal")),
                 column(4, uiOutput("type"))
               ),
               fluidRow(
                 column(12, DT::DTOutput("table"))
               )
             )
    ),
    tabPanel(h3("Explore")),
    tabPanel(h3("Document")),
    tabPanel(h3("Contact"))
  )
)

server <- function(input, output, session) {
  output$headerImage <- renderImage({
    list(
      src = "www/PlantCellChatlogo.png",
      contentType = 'image/png',
      width = 450,
      alt = "Header Image"
    )
  }, deleteFile = FALSE)
  # output$PCCworkflow <- renderImage({
  #   list(
  #     src = "www/PlantCellChatworkfllow.png",
  #     contentType = 'image/png',
  #     width = 800,
  #     alt = "PCCworkflow Image"
  #   )
  # }, deleteFile = FALSE)

  output$p.species <- renderImage({
    list(
      src = "www/species.png",
      contentType = 'image/png',
      width = 800,
      alt = "species Image"
    )
  }, deleteFile = FALSE)

  output$species <- renderUI({
    tagList(
      tags$style(HTML("
      #species {
        font-family: 'Arial', monospace;
        font-size: 14px;
        color: #000000;
      }
    ")),
      selectInput("species", "Species:",
                  choices = names(interaction_list),
                  selected = names(interaction_list)[1])
    )
  })

  output$signal <- renderUI({
    req(input$species)
    selected_data <- interaction_list[[input$species]]

    tagList(
      tags$style(HTML("
      #signal {
        font-family: 'Arial', monospace;
        font-size: 14px;
        color: #000000;
      }
    ")),
      selectInput("signal", "Signal:", choices = unique(selected_data$Signal), selected = unique(selected_data$Signal)[1])
    )
  })

  output$type <- renderUI({
    req(input$species)
    selected_data <- interaction_list[[input$species]]

    tagList(
      tags$style(HTML("
      #type {
        font-family: 'Arial', monospace;
        font-size: 14px;
        color: #000000;
      }
    ")),
      selectInput("type", "Interaction Type:", choices = unique(selected_data$Interaction_type), selected = unique(selected_data$Interaction_type)[1])
    )
  })

  output$table <- renderDT({
    req(input$species, input$signal, input$type)
    selected_data <- interaction_list[[input$species]]
    filtered_data <- selected_data %>%
      filter(Signal == input$signal, Interaction_type == input$type)
    datatable(filtered_data,
              selection = "single",
              options = list(pageLength = 10)) %>%
      formatStyle(columns = names(filtered_data),
                  fontFamily = 'Arial',
                  fontSize = '14px')
  })
}

shinyApp(ui, server)
