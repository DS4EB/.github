#' Run the validation from the command line
#'
#' @param script_directory Folder of the validation script, used for the
#'   default roots.
#' @return The value of [test_agent_instructions()].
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
