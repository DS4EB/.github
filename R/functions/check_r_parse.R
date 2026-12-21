#' @title Check that an R file parses
#' @description
#' Parses the file and records the parser's message if it fails.
#' @param path
#' Path to the R file.
#' @param failures
#' Character vector of failure messages so far.
#' @return
#' `failures`, with a message added if parsing fails.
check_r_parse <- function(path, failures) {
  error <- tryCatch(
    {
      parse(file = path, keep.source = TRUE)
      NULL
    },
    error = identity
  )
  if (!is.null(error)) {
    failures <- add_failure(
      failures,
      paste0("R parse error in ", path, ": ", conditionMessage(error))
    )
  }

  failures
}
