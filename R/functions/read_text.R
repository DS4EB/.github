#' @title Read a file as one string
#' @description
#' Reads the raw bytes of a file, so that line endings and encoding are kept as
#' they are on disk.
#' @param path
#' Path to the file.
#' @return
#' A character string with the file content, or `""` for an empty or unreadable
#' file.
read_text <- function(path) {
  size <- file.info(path)$size
  if (is.na(size) || size == 0L) {
    return("")
  }
  connection <- file(path, open = "rb")
  on.exit(close(connection), add = TRUE)
  rawToChar(readBin(connection, what = "raw", n = size))
}
