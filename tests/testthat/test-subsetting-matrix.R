test_that("[.tbl_df supports subsetting with a logical matrix (#649)", {
  foo <- tibble(x = 1:10, y = 1:10, z = letters[1:10])

  m <- matrix(c(rep(FALSE, 8), rep(TRUE, 3), rep(FALSE, 19)), ncol = 3)
  expect_equal(foo[m], c(9, 10, 1))

  m <- matrix(c(rep(FALSE, 18), rep(TRUE, 3), rep(FALSE, 9)), ncol = 3)
  expect_error(foo[m], class = "vctrs_error_incompatible_type")
})

test_that("[<-.tbl_df supports subsetting with a logical matrix (#649)", {
  foo <- tibble(x = 1:10, y = 1:10, z = letters[1:10])

  m <- matrix(c(rep(FALSE, 8), rep(TRUE, 3), rep(FALSE, 19)), ncol = 3)
  foo[m] <- 1
  expect_equal(foo[m], c(1, 1, 1))

  expect_error(foo[m] <- 1:3)

  m <- matrix(c(rep(FALSE, 18), rep(TRUE, 3), rep(FALSE, 9)), ncol = 3)
  expect_snapshot(error = TRUE, {
    foo[m] <- 1
  })
})

test_that("[<-.tbl_df with logical matrix keeps class and attributes", {
  x <- new_tibble(
    list(a = c(1, NA), b = c(NA, 2), c = c("x", "y")),
    nrow = 2,
    foo = "bar",
    class = "my_tbl"
  )
  expected <- new_tibble(
    list(a = c(1, 0), b = c(0, 2), c = c("x", "y")),
    nrow = 2,
    foo = "bar",
    class = "my_tbl"
  )

  y <- x
  y[is.na(y)] <- 0
  expect_identical(y, expected)

  # No cell selected
  y[is.na(y)] <- 1
  expect_identical(y, expected)
})

test_that("[<-.tbl_df with logical matrix keeps row names if no cell is selected", {
  x <- tibble(a = 1:2)
  attr(x, "row.names") <- c("r1", "r2")

  y <- x
  y[matrix(FALSE, 2, 1)] <- 0L
  expect_identical(y, x)
})
