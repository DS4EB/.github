#' @title Parse the command-line arguments of the sync script
#' @param arguments
#' Character vector of trailing command-line arguments.
#' @return
#' A list with `mode`, `repository_paths`, `canonical_revision`, `profile` and
#' `canonical_repository`. Stops when a required argument is missing.
parse_sync_arguments <- function(arguments) {
  result <- list(
    mode = NULL,
    repository_paths = character(),
    canonical_revision = NULL,
    profile = "auto",
    canonical_repository = "https://github.com/DS4EB/.github"
  )
  index <- 1L
  value_flags <- c(
    "--repository-path",
    "--canonical-revision",
    "--profile",
    "--canonical-repository"
  )

  while (index <= length(arguments)) {
    argument <- arguments[[index]]
    if (argument %in% c("--check", "--write")) {
      requested_mode <- sub("^--", "", argument)
      if (!is.null(result$mode) && result$mode != requested_mode) {
        stop("Use exactly one of --check or --write", call. = FALSE)
      }
      result$mode <- requested_mode
      index <- index + 1L
      next
    }
    if (argument %in% value_flags) {
      if (index == length(arguments)) {
        stop(argument, " requires a value", call. = FALSE)
      }
      value <- arguments[[index + 1L]]
      key <- sub("^--", "", argument)
      key <- gsub("-", "_", key)
      if (identical(key, "repository_path")) {
        result$repository_paths <- c(result$repository_paths, value)
      } else {
        result[[key]] <- value
      }
      index <- index + 2L
      next
    }
    stop("Unknown argument: ", argument, call. = FALSE)
  }

  if (is.null(result$mode)) {
    stop("Use exactly one of --check or --write", call. = FALSE)
  }
  if (length(result$repository_paths) == 0L) {
    stop("At least one --repository-path is required", call. = FALSE)
  }
  if (is.null(result$canonical_revision)) {
    stop("--canonical-revision is required", call. = FALSE)
  }

  result
}
