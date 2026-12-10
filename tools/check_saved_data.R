# Re-run the requests recorded in a tutorial's setup chunk and compare each
# result with the file saved in data/. Needs a Census API key.
#
#   Rscript tools/check_saved_data.R inst/tutorials/<slug>           # compare
#   Rscript tools/check_saved_data.R inst/tutorials/<slug> --write   # refresh
#
# The setup chunk records each request as a commented block that ends in a
# commented write_rds() line, directly above the read_rds() line that loads
# the saved file. This script runs those commented lines.

args <- commandArgs(trailingOnly = TRUE)
dir <- args[1]
write <- "--write" %in% args

suppressPackageStartupMessages(library(tidyverse))
qmd <- list.files(dir, pattern = "\\.qmd$", full.names = TRUE)[1]
lines <- readLines(qmd, warn = FALSE)
start <- which(lines == "#| label: setup")[1]
end <- start + which(lines[start:length(lines)] == "```")[1] - 2
setup <- lines[start:end]

# Load the libraries the setup chunk loads, then run its commented code.
eval(parse(text = grep("^library\\(", setup, value = TRUE)))
code <- sub("^# ?", "", grep("^#( |$)", setup, value = TRUE))
code <- code[cumsum(grepl("<-|write_rds", code)) > 0]   # skip the opening prose
first <- min(grep("<-", code))
code <- code[first:max(grep("write_rds\\(", code))]

setwd(dir)
readr_write <- readr::write_rds
write_rds <- function(x, file, ...) {
  if (write) {
    readr_write(x, file, ...)
    cat("wrote   ", file, "\n")
  } else if (!file.exists(file)) {
    cat("MISSING ", file, "\n")
  } else {
    same <- isTRUE(all.equal(x, readr::read_rds(file), check.attributes = FALSE))
    cat(if (same) "same    " else "DIFFERS ", file, "\n")
  }
  invisible(x)
}
suppressMessages(eval(parse(text = code)))
