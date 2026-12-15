context("unbreak_functions")

test_that("0-row output when regex does not match", {
  df <- data.frame(
    groupvar = c("Grp a", "Grp", "b", "Grp c", "Grp d"),
    vals = c(2, 1, NA, 1, 1), stringsAsFactors = FALSE
  )
  dfub <- unbreak_vals(df,
    regex = "nothing", ogcol = groupvar,
    newcol = r_ub
  )
  expect_true(
    nrow(dfub) == 0
  )
})

test_that("newcol can be given as a string", {
  df <- data.frame(
    sciname = c("Homo", "sapiens", "Pan", "troglodytes"),
    vals = 1:4, stringsAsFactors = FALSE
  )
  expect_identical(
    unbreak_vals(df, "^[a-z]", sciname, "sciname_new"),
    unbreak_vals(df, "^[a-z]", sciname, sciname_new)
  )
  expect_identical(
    unbreak_vals(df, "^[a-z]", sciname, "sciname_new")$sciname_new,
    c("Homo sapiens", "Pan troglodytes")
  )
})

test_that("warning when slice_groups has a value", {
  df <- data.frame(
    groupvar = c("Grp a", "Grp", "b", "Grp c", "Grp d"),
    vals = c(2, 1, NA, 1, 1), stringsAsFactors = FALSE
  )

  expect_warning(
    unbreak_vals(df,
      regex = "nothing", ogcol = groupvar,
      newcol = r_ub, slice_groups = FALSE
    )
  )
})

test_that("errors for missing argument specifications", {
  df <- data.frame(
    groupvar = c("Grp a", "Grp", "b", "Grp c", "Grp d"),
    vals = c(2, 1, NA, 1, 1), stringsAsFactors = FALSE
  )

  expect_error(
    unbreak_vals(df,
      regex = "nothing", ogcol = groupvar,
      slice_groups = FALSE
    )
  )
  expect_error(
    unbreak_vals(df,
      regex = "nothing", newcol = unbrokencol,
      slice_groups = FALSE
    )
  )
  expect_error(
    unbreak_vals(df,
      ogcol = groupvar, newcol = unbroken,
      slice_groups = FALSE
    )
  )
})

test_that("unbreak_rows stops if regex does not match anything", {
  bball <-
    data.frame(
      stringsAsFactors = FALSE,
      v1 = c(
        "Player", NA, "Sleve McDichael", "Dean Wesrey",
        "Karl Dandleton"
      ),
      v2 = c("Most points", "in a game", "55", "43", "41"),
      v3 = c("Season", "(year ending)", "2001", "2000", "2010")
    )
  expect_error(unbreak_rows(bball, "many", v2))
  expect_error(unbreak_rows(bball, "many", v7))
})

test_that("grepl matches produce message", {
  bball <-
    data.frame(
      stringsAsFactors = FALSE,
      v1 = c(
        "Player", NA, "Sleve McDichael", "Dean Wesrey",
        "Karl Dandleton"
      ),
      v2 = c("Most points", "in a game", "55", "43", "41"),
      v3 = c("Season", "(year ending)", "2001", "2000", "2010")
    )
  expect_message(unbreak_rows(bball, "Most", v2))
  bb3 <- data.frame(
    stringsAsFactors = FALSE,
    v1 = c(
      "Player", NA, "Sleve McDichael", "Dean Wesrey",
      "Karl Dandleton", "Player",
      NA,
      "Mike Sernandez",
      "Glenallen Mixon",
      "Rey McSriff"
    ),
    v2 = c(
      "Most points", "in a game", "55", "43", "41", "Most varsity",
      "games played", "111", "109",
      "104"
    ),
    v3 = c(
      "Season", "(year ending)", "2001", "2000", "2010", "Season",
      "(year ending)", "2005",
      "2004", "2002"
    )
  )
  expect_message(unbreak_rows(bb3, "Most", v2))
})
