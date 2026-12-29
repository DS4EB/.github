#' @title Write text to a file as UTF-8
#' @description
#' Writes the raw bytes of a string, so that line endings stay as given.
#' Creates the folder of the file when it is missing.
#' @param path
#' Path to the file. An existing file is replaced.
#' @param text
#' Text to write.
#' @return
#' `NULL`, invisibly. Called for its side effect.
write_text <- function(path, text) {
  directory <- dirname(path)
  if (!dir.exists(directory)) {
    dir.create(directory, recursive = TRUE, showWarnings = FALSE)
  }
  connection <- file(path, open = "wb")
  on.exit(close(connection), add = TRUE)
  writeBin(charToRaw(enc2utf8(text)), connection)
}
