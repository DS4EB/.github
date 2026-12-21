#' @title Find the lecture-template checkout in the workspace
#' @description
#' A folder counts as the lecture template when it holds
#' `Presentation/colors.json`, `Presentation/fonts.json` and
#' `R/generate_theme.R`.
#' @param workspace_root
#' Folder that holds the DS4EB checkouts.
#' @return
#' Path to the first matching folder, or `NA` if there is none.
find_lecture_template <- function(workspace_root) {
  candidates <- list.dirs(
    workspace_root,
    full.names = TRUE,
    recursive = FALSE
  )
  matches <- vapply(
    candidates,
    function(candidate) {
      file.exists(
        file.path(candidate, "Presentation", "colors.json")
      ) &&
        file.exists(
          file.path(candidate, "Presentation", "fonts.json")
        ) &&
        file.exists(file.path(candidate, "R", "generate_theme.R"))
    },
    logical(1L)
  )
  candidates[matches][1L]
}
