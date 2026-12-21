#' @title Run the checks from the command line
#' @description
#' Reads the command-line arguments and runs [test_agent_instructions()].
#' @param script_directory
#' Folder of the check script, used for the default roots.
#' @return
#' The value of [test_agent_instructions()].
run_test_agent_instructions <- function(script_directory) {
  arguments <- parse_test_arguments(
    commandArgs(trailingOnly = TRUE),
    script_directory
  )
  test_agent_instructions(
    canonical_root = arguments$canonical_root,
    workspace_root = arguments$workspace_root,
    check_private_names = arguments$check_private_names
  )
}
