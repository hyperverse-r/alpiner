test_that("x_attrs() without args returns empty list", {
  result <- x_attrs()
  expect_length(result, 0)
  expect_type(result, "list")
})

test_that("x_attrs() maps R params to x-* attributes", {
  expect_equal(
    x_attrs(data = "{ open: false }"),
    list(`x-data` = "{ open: false }")
  )
  expect_equal(
    x_attrs(text = "count"),
    list(`x-text` = "count")
  )
  expect_equal(
    x_attrs(show = "isVisible"),
    list(`x-show` = "isVisible")
  )
})

test_that("x_attrs() drops NULL values", {
  result <- x_attrs(data = "{ n: 0 }", text = NULL, show = "active")
  expect_equal(result, list(`x-data` = "{ n: 0 }", `x-show` = "active"))
  expect_false("x-text" %in% names(result))
})

test_that("x_attrs() with all params returns all attributes", {
  result <- x_attrs(
    data = "{ count: 0 }",
    text = "count",
    show = "count > 0"
  )
  expect_length(result, 3)
  expect_named(result, c("x-data", "x-text", "x-show"))
})

test_that("x_attrs() maps on to x-on:* attributes", {
  result <- x_attrs(on = list(click = "count++"))
  expect_equal(result[["x-on:click"]], "count++")
})

test_that("x_attrs() maps multiple on entries", {
  result <- x_attrs(on = list(click = "open = true", mouseenter = "hover = true"))
  expect_equal(result[["x-on:click"]], "open = true")
  expect_equal(result[["x-on:mouseenter"]], "hover = true")
})

test_that("x_attrs() supports on with modifiers", {
  result <- x_attrs(on = list("submit.prevent" = "send()"))
  expect_equal(result[["x-on:submit.prevent"]], "send()")
})

test_that("x_attrs() maps bind to x-bind:* attributes", {
  result <- x_attrs(bind = list(class = "{ active: open }"))
  expect_equal(result[["x-bind:class"]], "{ active: open }")
})

test_that("x_attrs() maps multiple bind entries", {
  result <- x_attrs(bind = list(class = "{ active: open }", href = "url"))
  expect_equal(result[["x-bind:class"]], "{ active: open }")
  expect_equal(result[["x-bind:href"]], "url")
})

test_that("x_attrs() combines all directive types", {
  result <- x_attrs(
    data = "{ open: false }",
    on = list(click = "open = !open"),
    bind = list(class = "{ open: open }")
  )
  expect_equal(result[["x-data"]], "{ open: false }")
  expect_equal(result[["x-on:click"]], "open = !open")
  expect_equal(result[["x-bind:class"]], "{ open: open }")
})
