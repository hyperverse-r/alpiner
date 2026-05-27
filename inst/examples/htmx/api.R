library(htmxr)
library(alpiner)

#* @get /
#* @parser none
#* @serializer html
function() {
  hx_page(
    hx_head(
      x_script(), 
      title = "htmx + Alpine.js"
    ),
    tags$div(
      style = "max-width: 500px; margin: 4rem auto; font-family: sans-serif;",
      tags$h1("htmx + Alpine.js"),

      tags$section(
        tags$h2("Local counter (Alpine.js)"),
        tags$div(
          tags$p(
            tags$span("0") |> 
              x_set(
                text = "count"
              ),
            style = "font-size: 2rem; font-weight: bold;"
          ),
          tags$button(
            `@click` = "count++",
            style = "margin: 0.25rem; padding: 0.4rem 1rem; cursor: pointer;", "+"),
          tags$button(
            `@click` = "count--",
            style = "margin: 0.25rem; padding: 0.4rem 1rem; cursor: pointer;", "-")
        ) |> 
          x_set(
            data = "{ count: 0 }"
          )
      ),

      tags$section(
        style = "margin-top: 2rem;",
        tags$h2("Server time (htmx)"),
        tags$div(id = "time") |>
          hx_set(
            get     = "/time",
            trigger = "load, every 1s",
            target  = "#time",
            swap    = "innerHTML"
          )
      )
    )
  )
}

#* @get /time
#* @parser none
#* @serializer html
function() {
  as.character(
    tags$p(
      style = "font-size: 1.5rem; color: steelblue;",
      format(Sys.time(), "%H:%M:%S")
    )
  )
}
