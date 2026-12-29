#' @title Normalize line endings and the end of a text
#' @description
#' Converts all line endings to line feeds, and ends the text with exactly one
#' of them.
#' @param text
#' Text to normalize.
#' @return
#' The normalized text.
normalize_text <- function(text) {
  text <- gsub("\r\n?", "\n", text)
  text <- sub("[[:space:]]+$", "", text)
  paste0(text, "\n")
}
