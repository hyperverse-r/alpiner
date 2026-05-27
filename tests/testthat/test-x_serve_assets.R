test_that("x_serve_assets() exists and has the expected signature", {
  expect_true(is.function(x_serve_assets))
  expect_true("api" %in% names(formals(x_serve_assets)))
})

test_that("x_serve_assets() mounts alpine assets on a plumber2 api", {
  pr <- plumber2::api()
  result <- x_serve_assets(pr)
  expect_s3_class(result, class(pr))
})
