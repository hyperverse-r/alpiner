test_that("x_set() returns tag unchanged when no params given", {
  tag <- tags$div(id = "foo")
  result <- x_set(tag)
  expect_equal(result$attribs$id, "foo")
  expect_null(result$attribs[["x-data"]])
  expect_null(result$attribs[["x-text"]])
  expect_null(result$attribs[["x-show"]])
})

test_that("x_set() preserves existing attributes", {
  tag <- tags$div(id = "foo", class = "bar", `data-x` = "1")
  result <- x_set(tag, data = "{ open: false }")
  expect_equal(result$attribs$id, "foo")
  expect_equal(result$attribs$class, "bar")
  expect_equal(result$attribs[["data-x"]], "1")
  expect_equal(result$attribs[["x-data"]], "{ open: false }")
})

test_that("x_set() sets x-data", {
  result <- x_set(tags$div(), data = "{ count: 0 }")
  expect_equal(result$attribs[["x-data"]], "{ count: 0 }")
})

test_that("x_set() sets x-text", {
  result <- x_set(tags$span(), text = "count")
  expect_equal(result$attribs[["x-text"]], "count")
})

test_that("x_set() sets x-show", {
  result <- x_set(tags$div(), show = "isOpen")
  expect_equal(result$attribs[["x-show"]], "isOpen")
})

test_that("x_set() sets multiple Alpine.js attributes and drops NULL", {
  result <- x_set(
    tags$div(),
    data = "{ count: 0 }",
    text = "count",
    show = NULL
  )
  expect_equal(result$attribs[["x-data"]], "{ count: 0 }")
  expect_equal(result$attribs[["x-text"]], "count")
  expect_null(result$attribs[["x-show"]])
})

test_that("x_set() works with pipe operator", {
  result <- tags$span(id = "counter") |>
    x_set(text = "count")
  expect_equal(result$attribs$id, "counter")
  expect_equal(result$attribs[["x-text"]], "count")
})

test_that("x_set() produces correct HTML output", {
  html <- as.character(
    tags$div(id = "app") |>
      x_set(data = "{ count: 0 }")
  )
  expect_match(html, 'x-data="\\{ count: 0 \\}"')
  expect_match(html, 'id="app"')
})

test_that("x_set() sets x-on:* via on param", {
  result <- x_set(tags$button(), on = list(click = "count++"))
  expect_equal(result$attribs[["x-on:click"]], "count++")
})

test_that("x_set() sets multiple x-on:* handlers", {
  result <- x_set(
    tags$button(),
    on = list(click = "open = true", mouseenter = "hover = true")
  )
  expect_equal(result$attribs[["x-on:click"]], "open = true")
  expect_equal(result$attribs[["x-on:mouseenter"]], "hover = true")
})

test_that("x_set() sets x-bind:* via bind param", {
  result <- x_set(tags$div(), bind = list(class = "{ active: open }"))
  expect_equal(result$attribs[["x-bind:class"]], "{ active: open }")
})

test_that("x_set() sets multiple x-bind:* bindings", {
  result <- x_set(
    tags$a(),
    bind = list(href = "url", class = "{ active: current }")
  )
  expect_equal(result$attribs[["x-bind:href"]], "url")
  expect_equal(result$attribs[["x-bind:class"]], "{ active: current }")
})

test_that("x_set() produces correct HTML with x-on:", {
  html <- as.character(
    tags$button() |>
      x_set(on = list(click = "count++"))
  )
  expect_match(html, 'x-on:click="count\\+\\+"')
})

test_that("x_set() produces correct HTML with x-bind:", {
  html <- as.character(
    tags$div() |>
      x_set(bind = list(class = "{ active: open }"))
  )
  expect_match(html, 'x-bind:class="\\{ active: open \\}"')
})

test_that("x_set() combines on and bind with other directives", {
  result <- tags$div() |>
    x_set(
      data = "{ open: false }",
      on = list(click = "open = !open"),
      bind = list(class = "{ open: open }")
    )
  expect_equal(result$attribs[["x-data"]], "{ open: false }")
  expect_equal(result$attribs[["x-on:click"]], "open = !open")
  expect_equal(result$attribs[["x-bind:class"]], "{ open: open }")
})
