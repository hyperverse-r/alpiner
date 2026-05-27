#' Run an alpiner example
#'
#' Launches an example API that demonstrates alpiner features. Both
#' `x_serve_assets()` and [htmxr::hx_serve_assets()] are wired up so examples
#' can combine Alpine.js with htmx out of the box. Call `x_run_example()`
#' without arguments to list available examples.
#'
#' @param example name of the example to run. If `NULL`, lists available
#'   examples.
#' @param port port to run the API on.
#'
#' @importFrom plumber2 api
#' @importFrom htmxr hx_serve_assets
#'
#' @return Called for side effects. When `example` is `NULL`, returns the
#'   available example names invisibly. Otherwise does not return (the server
#'   blocks).
#'
#' @export
x_run_example <- function(example = NULL, port = 8080) {
  examples_dir <- system.file("examples", package = "alpiner")
  available <- basename(list.dirs(examples_dir, recursive = FALSE))

  if (is.null(example)) {
    message("Available examples: ", paste(available, collapse = ", "))
    message('Run one with: x_run_example("counter")')
    return(invisible(available))
  }

  example_path <- system.file("examples", example, package = "alpiner")
  if (!nzchar(example_path)) {
    stop(
      "Example '",
      example,
      "' not found. ",
      "Available: ",
      paste(available, collapse = ", "),
      call. = FALSE
    )
  }

  api_file <- file.path(example_path, "api.R")
  pr <- api(api_file, doc_type = "") |>
    x_serve_assets() |>
    hx_serve_assets()

  message("Running example '", example, "' on http://127.0.0.1:", port)
  pr$ignite(port = port, block = TRUE)
}
