#' @title Join pieces of text into one Markdown list item
#' @param ...
#' Pieces of text, joined without a separator.
#' @return
#' A character string that starts with `- `.
bullet <- function(...) {
  paste0("- ", paragraph(...))
}
