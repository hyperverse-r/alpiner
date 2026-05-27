#' Serve alpiner static assets
#'
#' Configures a plumber2 API to serve alpiner's static assets
#' (Alpine.js JavaScript library) at `/alpiner/assets/`.
#'
#' @param api a plumber2 API object
#'
#' @importFrom plumber2 api_statics
#'
#' @return the API object (modified, for piping)
#'
#' @export
x_serve_assets <- function(api) {
  api_statics(
    api,
    at = "/alpiner/assets/",
    path = system.file("assets", package = "alpiner")
  )
}
