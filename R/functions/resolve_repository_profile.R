#' @title Resolve the profile of a repository
#' @description
#' Derives the instruction profile of a repository from its files.
#' @param root
#' Path to the root of a Git repository.
#' @return
#' `"quarto-website"`, `"template-lecture"`, `"mixed-legacy-r"` or
#' `"content-binary"`.
resolve_repository_profile <- function(root) {
  quarto_config <- file.path(root, "_quarto.yml")
  if (file.exists(quarto_config)) {
    config <- readLines(quarto_config, warn = FALSE)
    website_pattern <- paste0(
      "^\\s*type:\\s*['\"]?website['\"]?\\s*$"
    )
    if (any(grepl(website_pattern, config, perl = TRUE))) {
      return("quarto-website")
    }
  }

  presentation <- file.path(root, "Presentation", "presentation.qmd")
  render_wrapper <- file.path(root, "R", "render.R")
  if (file.exists(presentation) && file.exists(render_wrapper)) {
    return("template-lecture")
  }

  tracked_files <- run_command(
    command = "git",
    arguments = c("-C", shQuote(root), "ls-files")
  )
  source_pattern <- "\\.(R|r|Rmd|rmd|qmd)$"
  if (any(grepl(source_pattern, tracked_files, perl = TRUE))) {
    return("mixed-legacy-r")
  }

  "content-binary"
}
