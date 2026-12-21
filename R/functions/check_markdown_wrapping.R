#' @title Check that Markdown prose is not hard-wrapped
#' @description
#' Flags two consecutive plain-text lines (a likely hard-wrapped paragraph) and
#' lines indented as continuations. Skips YAML front matter.
#' @param path
#' Path to the Markdown file.
#' @param failures
#' Character vector of failure messages so far.
#' @return
#' `failures`, with a message added for each suspect line.
check_markdown_wrapping <- function(path, failures) {
  lines <- strsplit(
    gsub("\r\n?", "\n", read_text(path)),
    "\n",
    fixed = TRUE
  )[[1L]]
  frontmatter <- integer()
  if (length(lines) > 1L && identical(lines[[1L]], "---")) {
    closing <- which(lines[-1L] == "---")
    if (length(closing) > 0L) {
      frontmatter <- seq_len(closing[[1L]] + 1L)
    }
  }

  for (index in seq.int(2L, length(lines))) {
    if (index %in% frontmatter) {
      next
    }
    previous <- lines[[index - 1L]]
    current <- lines[[index]]
    previous_plain <- nzchar(previous) &&
      !is_markdown_block_line(previous)
    current_plain <- nzchar(current) &&
      !is_markdown_block_line(current)
    if (previous_plain && current_plain) {
      failures <- add_failure(
        failures,
        paste0(
          "Possible hard-wrapped paragraph in ",
          path,
          " at line ",
          index
        )
      )
    }
    if (grepl("^\\s{2,}\\S", current, perl = TRUE)) {
      failures <- add_failure(
        failures,
        paste0(
          "Indented Markdown continuation in ",
          path,
          " at line ",
          index
        )
      )
    }
  }

  failures
}
