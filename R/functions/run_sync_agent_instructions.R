#' @title Run the sync from the command line
#' @description
#' Reads the command-line arguments and runs [sync_agent_instructions()].
#' @return
#' The value of [sync_agent_instructions()].
run_sync_agent_instructions <- function() {
  arguments <- parse_sync_arguments(commandArgs(trailingOnly = TRUE))
  sync_agent_instructions(
    repository_paths = arguments$repository_paths,
    canonical_revision = arguments$canonical_revision,
    mode = arguments$mode,
    profile = arguments$profile,
    canonical_repository = arguments$canonical_repository
  )
}
