#' @title Check that local Markdown links resolve
#' @description
#' Skips web, anchor-only and `mailto:` links. For a local link, removes the
#' anchor and resolves the path against the folder of the Markdown file.
#' @param path
#' Path to the Markdown file.
#' @param failures
#' Character vector of failure messages so far.
#' @return
#' `failures`, with a message added for each broken link.
check_markdown_links <- function(path, failures) {
  text <- read_text(path)
  locations <- gregexpr(
    "\\[[^]]+\\]\\([^)]+\\)",
    text,
    perl = TRUE
  )
  links <- regmatches(text, locations)[[1L]]
  if (identical(links, character())) {
    return(failures)
  }

  for (link in links) {
    target <- sub("^.*\\(([^)]+)\\)$", "\\1", link, perl = TRUE)
    if (grepl("^(https?://|#|mailto:)", target, perl = TRUE)) {
      next
    }
    target_path <- strsplit(target, "#", fixed = TRUE)[[1L]][[1L]]
    resolved <- file.path(dirname(path), target_path)
    if (!file.exists(resolved)) {
      failures <- add_failure(
        failures,
        paste0("Broken local Markdown link in ", path, ": ", target)
      )
    }
  }

  failures
}
