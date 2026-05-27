#' Internal helper: convert R parameters to x-* attributes
#'
#' Returns a named list suitable for splicing into htmltools tag functions.
#' NULL values are dropped.
#'
#' `on` takes a named list of event handlers, mapped to `x-on:<event>`.
#' `bind` takes a named list of attribute bindings, mapped to `x-bind:<attr>`.
#' 
#' @importFrom stats setNames
#'
#' @noRd
x_attrs <- function(data = NULL, text = NULL, show = NULL,
                    on = NULL, bind = NULL) {
  attrs <- list(`x-data` = data, `x-text` = text, `x-show` = show)
  attrs <- attrs[!vapply(attrs, is.null, logical(1))]

  if (!is.null(on)) {
    on_attrs <- setNames(as.list(on), paste0("x-on:", names(on)))
    attrs <- c(attrs, on_attrs)
  }

  if (!is.null(bind)) {
    bind_attrs <- setNames(as.list(bind), paste0("x-bind:", names(bind)))
    attrs <- c(attrs, bind_attrs)
  }

  attrs
}
