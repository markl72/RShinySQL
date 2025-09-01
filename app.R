#https://shiny.posit.co/r/articles/build/sql-injections/
# "A More Challenging Example"

library(shiny)
library(DBI)

ui <- fluidPage(
  textInput("ID", "Enter your ID:", "5"),
  tableOutput("tbl")
)

server <- function(input, output, session) {
  output$tbl <- renderTable({
    conn <- dbConnect(
      drv = RMySQL::MySQL(),
      dbname = "world",
      host = "localhost",
      username = "guest",
      password = "guest")
    on.exit(dbDisconnect(conn), add = TRUE)
    query <- paste0("SELECT * FROM City WHERE ID = '", input$ID, "';")
    dbGetQuery(conn, query)
  })
}

shinyApp(ui, server)