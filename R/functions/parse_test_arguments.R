#' @title Parse the command-line arguments of the check script
#' @description
#' Accepts `--canonical-root <path>`, `--workspace-root <path>` and
#' `--check-private-names`. By default the `.github` root is the parent of the
#' script folder and the workspace root its parent.
#' @param arguments
#' Character vector of trailing command-line arguments.
#' @param script_directory
#' Folder of the check script.
#' @return
#' A list with `canonical_root`, `workspace_root` and `check_private_names`.
parse_test_arguments <- function(
  arguments,
  script_directory
) {
  result <- list(
    canonical_root = dirname(script_directory),
    workspace_root = dirname(dirname(script_directory)),
    check_private_names = FALSE
  )
  index <- 1L
  while (index <= length(arguments)) {
    argument <- arguments[[index]]
    if (identical(argument, "--check-private-names")) {
      result$check_private_names <- TRUE
      index <- index + 1L
      next
    }
    if (argument %in% c("--canonical-root", "--workspace-root")) {
      if (index == length(arguments)) {
        stop(argument, " requires a value", call. = FALSE)
      }
      key <- gsub("-", "_", sub("^--", "", argument))
      result[[key]] <- arguments[[index + 1L]]
      index <- index + 2L
      next
    }
    stop("Unknown argument: ", argument, call. = FALSE)
  }

  result
}
