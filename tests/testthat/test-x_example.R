test_that("x_run_example() without arg returns available examples", {
  result <- suppressMessages(x_run_example())
  expect_type(result, "character")
  expect_true(length(result) > 0)
  expect_true("counter" %in% result)
  expect_true("htmx" %in% result)
})

test_that("x_run_example() with nonexistent example errors", {
  expect_error(
    x_run_example("nonexistent_example_xyz"),
    "not found"
  )
})
