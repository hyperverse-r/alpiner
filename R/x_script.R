#' Alpine.js script tag
#'
#' Returns a `<script defer>` tag pointing to the Alpine.js library,
#' either from the bundled local copy or from jsDelivr CDN.
#'
#' @param local If `TRUE` (default), serves bundled copy via [x_serve_assets()].
#'   If `FALSE`, loads from jsDelivr CDN.
#'
#' @return An [htmltools::tags] object (`<script>`).
#'
#' @examples
#' x_script()       # local
#' x_script(FALSE)  # CDN
#'
#' @importFrom htmltools tags
#' @export
x_script <- function(local = TRUE) {
  if (local) {
    tags$script(defer = NA, src = "/alpiner/assets/alpinejs/3.15.8/alpine.min.js")
  } else {
    tags$script(
      defer = NA,
      src = "https://cdn.jsdelivr.net/npm/alpinejs@3.15.8/dist/cdn.min.js"
    )
  }
}
