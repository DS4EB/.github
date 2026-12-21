#' @title Find the website style sheet in the workspace
#' @description
#' A folder counts as the website when its `_quarto.yml` declares a website
#' project and it holds `styles.scss`.
#' @param workspace_root
#' Folder that holds the DS4EB checkouts.
#' @return
#' Path to `styles.scss` of the first matching folder, or `NA_character_` if
#' there is none.
find_website_style <- function(workspace_root) {
  candidates <- list.dirs(
    workspace_root,
    full.names = TRUE,
    recursive = FALSE
  )
  for (candidate in candidates) {
    config_path <- file.path(candidate, "_quarto.yml")
    style_path <- file.path(candidate, "styles.scss")
    if (!file.exists(config_path) || !file.exists(style_path)) {
      next
    }
    config <- readLines(config_path, warn = FALSE)
    if (any(grepl("^\\s*type:\\s*website\\s*$", config))) {
      return(style_path)
    }
  }
  NA_character_
}
