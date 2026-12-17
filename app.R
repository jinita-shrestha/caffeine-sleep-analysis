library(shiny)

coffee <- read.csv(file = "synthetic_coffee_health_10000.csv")
coffee$ID <-NULL

all_vars <- names(coffee)

ui <- fluidPage(
  titlePanel("Coffee & Sleep Analysis App"),
  
  sidebarLayout(
    sidebarPanel(
      selectInput("xvar", "Select X variable:", choices = all_vars),
      selectInput("yvar", "Select Y variable:", choices = all_vars),
      
      selectInput("plot_type", "Choose plot type:",
                  choices = c("Histogram", "Scatterplot",
                              "Boxplot", "Q-Q Plot"),
                  selected = "Histogram")
    ),
    
    mainPanel(
      h3("Plot Output"),
      plotOutput("plot"),
      h3("Summary Statistics"),
      verbatimTextOutput("summary")
    )
  )
)

server <- function(input, output) {
  
  output$summary <- renderPrint({
    cat("Summary of X variable:", input$xvar, "\n")
    print(summary(coffee[[input$xvar]]))
    cat("\n--------------------------------------\n\n")
    
    cat("Summary of Y variable:", input$yvar, "\n")
    print(summary(coffee[[input$yvar]]))
  })
  
  output$plot <- renderPlot({
    x <- coffee[[input$xvar]]
    y <- coffee[[input$yvar]]
    
    num_x <- is.numeric(x)
    num_y <- is.numeric(y)
    
    # Histogram for BOTH variables
    if(input$plot_type == "Histogram") {
      par(mfrow=c(2,1))  
      
      if(num_x){
        hist(x, main = paste("Histogram of", input$xvar),
             xlab = input$xvar, col = "lightblue", border = "black")
      } else {
        barplot(table(x),
                main = paste("Counts of", input$xvar),
                xlab = input$xvar, col = "lightblue")
      }
      
      if(num_y){
        hist(y, main = paste("Histogram of", input$yvar),
             xlab = input$yvar, col = "lightgreen", border = "black")
      } else {
        barplot(table(y),
                main = paste("Counts of", input$yvar),
                xlab = input$yvar, col = "lightgreen")
      }
      
      par(mfrow=c(1,1))  
    }
    
    
    # Scatterplot
    else if(input$plot_type == "Scatterplot") {
      if(num_x && num_y) {
        plot(x, y, pch = 19, col = "darkblue",
             xlab = input$xvar, ylab = input$yvar,
             main = paste(input$xvar, "vs", input$yvar))
      } else {
        plot.new()
        text(0.5,0.5,"Scatterplot requires both variables to be numeric.")
      }
    }
    
    # Boxplot
    else if(input$plot_type == "Boxplot") {
      if(num_x && !num_y) {
        boxplot(x ~ y, main=paste(input$xvar,"by",input$yvar),
                xlab=input$yvar, ylab=input$xvar, col="lightgreen")
      } else if(!num_x && num_y) {
        boxplot(y ~ x, main=paste(input$yvar,"by",input$xvar),
                xlab=input$xvar, ylab=input$yvar, col="lightgreen")
      } else {
        plot.new()
        text(0.5,0.5,"Boxplot requires one numeric and one categorical variable.")
      }
    }
    
    
    # Q-Q Plot
    else if(input$plot_type == "Q-Q Plot") {
      if(num_x){
        qqnorm(x, main=paste("Q-Q Plot:", input$xvar))
        qqline(x, col="blue", lwd=2)
      } else {
        plot.new()
        text(0.5,0.5,"Q-Q Plot requires numeric variable.")
      }
    }
  })
}

shinyApp(ui=ui, server=server)
