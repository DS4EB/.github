#' @title Test whether a Markdown line starts a block
#' @description
#' Headings, HTML comments, list items and table rows count as block lines, so
#' two of them in a row are not a hard-wrapped paragraph.
#' @param line
#' A single line of Markdown.
#' @return
#' `TRUE` if the line starts a block element, otherwise `FALSE`.
is_markdown_block_line <- function(line) {
  grepl(
    "^(#|<!--|\\s*[-*+]\\s|\\s*[0-9]+\\.\\s|\\|)",
    line,
    perl = TRUE
  )
}
