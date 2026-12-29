#' @title Check or write the instruction adapters of repositories
#' @param repository_paths
#' Character vector of paths to local Git repositories.
#' @param canonical_revision
#' Full commit SHA of the shared instructions.
#' @param mode
#' `"check"` compares the adapters with the expected text; `"write"` writes
#' those that differ.
#' @param profile
#' Profile for all repositories, or `"auto"` to derive it from the files.
#' @param canonical_repository
#' Address of the repository with the shared instructions.
#' @return
#' `TRUE`, invisibly. Stops with every problem found: adapters that differ in
#' `"check"` mode, and files written by hand in both modes.
#' @details
#' The repository with the shared instructions itself is skipped.
sync_agent_instructions <- function(
  repository_paths,
  canonical_revision,
  mode,
  profile = "auto",
  canonical_repository = "https://github.com/DS4EB/.github"
) {
  valid_profiles <- c(
    "auto",
    "quarto-website",
    "template-lecture",
    "mixed-legacy-r",
    "content-binary"
  )
  if (!mode %in% c("check", "write")) {
    stop("mode must be check or write", call. = FALSE)
  }
  if (!profile %in% valid_profiles) {
    stop("Unsupported profile: ", profile, call. = FALSE)
  }
  if (!grepl("^[0-9a-fA-F]{40}$", canonical_revision)) {
    stop("Canonical revision must be a 40-character SHA", call. = FALSE)
  }

  problems <- character()
  for (repository in repository_paths) {
    root <- normalizePath(repository, winslash = "/", mustWork = TRUE)
    if (!file.exists(file.path(root, ".git"))) {
      stop("Not a Git repository: ", root, call. = FALSE)
    }

    is_canonical <- file.exists(file.path(root, ".ai", "core.md")) &&
      file.exists(
        file.path(root, "R", "sync_agent_instructions.R")
      )
    if (is_canonical) {
      cat("canonical\tcanonical-source\t", root, "\n", sep = "")
      next
    }

    repository_profile <- if (identical(profile, "auto")) {
      resolve_repository_profile(root)
    } else {
      profile
    }
    files <- build_adapter_files(
      repository_profile = repository_profile,
      canonical_revision = canonical_revision,
      canonical_repository = canonical_repository
    )

    for (relative_path in names(files)) {
      path <- file.path(root, relative_path)
      expected <- files[[relative_path]]
      if (!is_managed_file(path)) {
        problems <- c(
          problems,
          paste0(root, ": refusing to overwrite unmanaged ", relative_path)
        )
        next
      }

      matches <- file.exists(path) && identical(
        normalize_text(read_text(path)),
        expected
      )
      if (identical(mode, "check")) {
        if (!matches) {
          problems <- c(
            problems,
            paste0(root, ": adapter drift in ", relative_path)
          )
        }
        next
      }

      if (!matches) {
        write_text(path, expected)
        cat("updated\t", repository_profile, "\t", path, "\n", sep = "")
      } else {
        cat("current\t", repository_profile, "\t", path, "\n", sep = "")
      }
    }
  }

  if (length(problems) > 0L) {
    stop(paste(problems, collapse = "\n"), call. = FALSE)
  }
  invisible(TRUE)
}
