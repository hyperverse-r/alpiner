test_that("x_script() local=TRUE uses local asset path", {
  result <- x_script()
  expect_equal(
    result$attribs$src,
    "/alpiner/assets/alpinejs/3.15.8/alpine.min.js"
  )
})

test_that("x_script() local=FALSE uses jsDelivr CDN", {
  result <- x_script(local = FALSE)
  expect_equal(
    result$attribs$src,
    "https://cdn.jsdelivr.net/npm/alpinejs@3.15.8/dist/cdn.min.js"
  )
})

test_that("x_script() both variants have defer attribute", {
  local_html <- as.character(x_script(local = TRUE))
  cdn_html <- as.character(x_script(local = FALSE))
  expect_match(local_html, "defer")
  expect_match(cdn_html, "defer")
})
