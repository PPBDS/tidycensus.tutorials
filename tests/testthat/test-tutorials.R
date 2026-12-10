test_that("tutorials can be found", {
  expect_gt(nrow(learnr2::available_tutorials(package = "tidycensus.tutorials")), 0)
})

# Each test skips rather than fails if, for some reason, no tutorials are
# installed (for example, an incomplete build).

tutorial_names <- function() {
  learnr2::available_tutorials(package = "tidycensus.tutorials")$name
}

test_that("every tutorial directory holds a .qmd", {
  tutorials <- learnr2::available_tutorials(package = "tidycensus.tutorials")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")
  expect_true(all(tutorials$format == "quarto"))
})

# CLAUDE.md requires each tutorial's .qmd file name and its download-answers
# filename_prefix to equal the directory name.
test_that("each tutorial's file name and download prefix match its directory", {
  tutorials <- learnr2::available_tutorials(package = "tidycensus.tutorials")
  skip_if(nrow(tutorials) == 0, "No tutorials yet")

  for (i in seq_len(nrow(tutorials))) {
    name <- tutorials$name[i]
    expect_equal(basename(tutorials$path[i]), paste0(name, ".qmd"), label = name)
    contents <- paste(readLines(tutorials$path[i], warn = FALSE), collapse = "\n")
    expect_match(contents, paste0('filename_prefix = "', name, '"'),
                 fixed = TRUE, label = name)
  }
})

# learnr2's one-call check for a content package: check_tutorial()'s static
# checks on every tutorial, a real render of each, and a check that each
# rendered page's download names this package, its version, and the tutorial.
test_that("every tutorial passes learnr2's checks", {
  testthat::skip_on_cran() # Rendering needs the Quarto CLI.
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  expect_no_error(learnr2::check_tutorials(
    "tidycensus.tutorials", render = !is.null(quarto::quarto_path())
  ))
})

# R CMD check gives a NOTE for any package path over 100 bytes, the limit for
# portable tarballs. Long tutorial slugs plus long figure names reach it easily
# (see CLAUDE.md, "One tutorial per chapter" and "Use the book's figures").
test_that("every tutorial file has a portable path", {
  root <- system.file("tutorials", package = "tidycensus.tutorials")
  skip_if(!nzchar(root), "No tutorials installed")
  files <- list.files(root, recursive = TRUE)
  paths <- file.path("tidycensus.tutorials", "inst", "tutorials", files)
  long <- paths[nchar(paths, type = "bytes") > 100]
  expect_equal(long, character(0))
})

tutorial_lines <- function(name) {
  dir <- system.file("tutorials", name, package = "tidycensus.tutorials")
  qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
  readLines(qmd, warn = FALSE)
}

# Quarto renders a missing image as a broken link without failing, so check
# here that every image a tutorial references exists and that every file in
# its images/ directory is used.
test_that("tutorial images exist and are used", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "tidycensus.tutorials")
    lines <- tutorial_lines(name)
    refs <- unlist(regmatches(lines, gregexpr("images/[^)\"' ]+", lines)))
    files <- list.files(file.path(dir, "images"))

    for (ref in refs) {
      expect_true(file.exists(file.path(dir, ref)), label = paste(name, ref))
    }
    for (file in files) {
      expect_true(paste0("images/", file) %in% refs,
                  label = paste(name, file, "is used"))
    }
  }
})

# Every tutorial credits the book's license for the sentences and figures it
# copies (CLAUDE.md, "Use the book's own words").
test_that("tutorials acknowledge the book's license", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    expect_true(any(grepl("CC BY-NC-ND 4.0 license", tutorial_lines(name),
                          fixed = TRUE)),
                label = paste(name, "acknowledges the book's license"))
  }
})

# A tutorial must render without the Census API (CLAUDE.md, "Saved data").
# Its setup chunk reads saved results from data/, and the request that made
# each one appears only as a comment or inside a display block. So: every
# file a tutorial reads from data/ exists, every data file is read, and each
# has a README recording where it came from.
test_that("tutorial data files exist, are used, and are documented", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "tidycensus.tutorials")
    lines <- tutorial_lines(name)
    refs <- unique(unlist(regmatches(lines, gregexpr("data/[A-Za-z0-9_.-]+\\.rds", lines))))
    files <- list.files(file.path(dir, "data"), pattern = "\\.rds$")

    for (ref in refs) {
      expect_true(file.exists(file.path(dir, ref)), label = paste(name, ref))
    }
    for (file in files) {
      expect_true(paste0("data/", file) %in% refs,
                  label = paste(name, file, "is used"))
    }
  }
})

# The API key is a student's own. No tutorial may contain one: a Census key
# is 40 hexadecimal characters.
test_that("no tutorial contains an API key", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    expect_false(any(grepl("[0-9a-f]{40}", tutorial_lines(name))),
                 label = paste(name, "contains no key"))
  }
})

# The learnr2 equivalent of tutorial.helpers::check_tutorial_defaults(): the
# student-information chunk at the top and the download button at the bottom.
test_that("tutorials have default components", {
  skip_if(length(tutorial_names()) == 0, "No tutorials yet")

  for (name in tutorial_names()) {
    dir <- system.file("tutorials", name, package = "tidycensus.tutorials")
    qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
    contents <- paste(readLines(qmd), collapse = "\n")
    expect_match(contents, "learnr2::student_info()", fixed = TRUE, label = name)
    expect_match(contents, "learnr2::download_answers_button(", fixed = TRUE, label = name)
  }
})
