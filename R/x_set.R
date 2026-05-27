#' Add Alpine.js directives to any HTML tag
#'
#' A generic modifier that appends Alpine.js attributes to an existing
#' [htmltools::tags] object. Works with any HTML element.
#'
#' @param tag An [htmltools::tags] object to modify.
#' @param data JS object string for `x-data`.
#' @param text JS expression for `x-text`.
#' @param show JS expression for `x-show`.
#' @param on Named list of event handlers, mapped to `x-on:<event>` attributes.
#'   For example, `on = list(click = "count++")` produces `x-on:click="count++"`.
#'   Modifiers are supported: `on = list("click.prevent" = "submit()")`.
#' @param bind Named list of attribute bindings, mapped to `x-bind:<attr>`.
#'   For example, `bind = list(class = "{ active: open }")` produces
#'   `x-bind:class="{ active: open }"`.
#'
#' @return The input `tag` with Alpine.js attributes appended.
#'
#' @examples
#' tags$div() |> x_set(data = "{ open: false }")
#' tags$span() |> x_set(text = "message")
#' tags$button() |> x_set(on = list(click = "count++"))
#' tags$div() |> x_set(bind = list(class = "{ active: open }"))
#'
#' @importFrom htmltools tagAppendAttributes
#' @export
x_set <- function(tag, data = NULL, text = NULL, show = NULL,
                  on = NULL, bind = NULL) {
  xa <- x_attrs(data = data, text = text, show = show, on = on, bind = bind)
  do.call(tagAppendAttributes, c(list(tag), xa))
}
