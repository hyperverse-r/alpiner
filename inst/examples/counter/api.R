library(htmxr)
library(alpiner)

#* @get /
#* @parser none
#* @serializer html
function() {
  hx_page(
    hx_head(
      x_script(), 
      title = "Alpine.js Counter"
    ),
    tags$div(
      style = "max-width: 400px; margin: 4rem auto; font-family: sans-serif; text-align: center;",
      tags$h1("Counter"),
      tags$div(
        tags$p(
          tags$span("0") |> 
            x_set(
              text = "count"
            ),
          style = "font-size: 3rem; font-weight: bold; margin: 1rem 0;"
        ),
        tags$button(
          `@click` = "count++",
          style = "margin: 0.5rem; padding: 0.5rem 1.5rem; font-size: 1.2rem; cursor: pointer;",
          "+"
        ),
        tags$button(
          `@click` = "count--",
          style = "margin: 0.5rem; padding: 0.5rem 1.5rem; font-size: 1.2rem; cursor: pointer;",
          "-"
        )
      ) |> 
        x_set(
          data = "{ count: 0 }"
        )
    )
  )
}
