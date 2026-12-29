#' @title Join pieces of text into one paragraph
#' @description
#' Joins the pieces without a separator, so that a long paragraph can be
#' written over several source lines.
#' @param ...
#' Pieces of text.
#' @return
#' A character string.
paragraph <- function(...) {
  paste0(...)
}
