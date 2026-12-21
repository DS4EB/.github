#' @title Check that a file is UTF-8 without a byte-order mark
#' @description
#' Flags a UTF-8 byte-order mark, invalid UTF-8 and the Unicode replacement
#' character.
#' @param path
#' Path to the file.
#' @param failures
#' Character vector of failure messages so far.
#' @return
#' `failures`, with a message added for each problem found.
check_encoding <- function(path, failures) {
  size <- file.info(path)$size
  connection <- file(path, open = "rb")
  on.exit(close(connection), add = TRUE)
  bytes <- readBin(connection, what = "raw", n = size)

  if (
    length(bytes) >= 3L &&
      identical(as.integer(bytes[1:3]), c(239L, 187L, 191L))
  ) {
    failures <- add_failure(failures, paste("UTF-8 BOM found:", path))
  }
  text <- rawToChar(bytes)
  valid_text <- iconv(text, from = "UTF-8", to = "UTF-8", sub = NA)
  if (is.na(valid_text)) {
    failures <- add_failure(
      failures,
      paste("Invalid UTF-8 found:", path)
    )
  }
  if (grepl("\uFFFD", text, fixed = TRUE)) {
    failures <- add_failure(
      failures,
      paste("Unicode replacement character found:", path)
    )
  }

  failures
}
