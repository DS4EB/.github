#' @title Check that R lines are at most 80 characters wide
#' @description
#' Records every line wider than 80 characters, with its line number.
#' @param path
#' Path to the R file.
#' @param failures
#' Character vector of failure messages so far.
#' @return
#' `failures`, with a message added for each long line.
check_r_line_length <- function(path, failures) {
  lines <- readLines(path, warn = FALSE)
  long_lines <- which(nchar(lines, type = "width") > 80L)
  for (line in long_lines) {
    failures <- add_failure(
      failures,
      paste0("R line exceeds 80 characters in ", path, ":", line)
    )
  }
  failures
}
