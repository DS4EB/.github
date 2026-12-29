#!/usr/bin/env Rscript

# Check or write the instruction adapters in other DS4EB repositories.
#   Run from the repository root:
#   Rscript R/sync_agent_instructions.R --check|--write
#     --canonical-revision <full commit SHA> --repository-path <path>
#     [--repository-path <path>] [--profile <profile>]
#   The functions live in R/functions/, one function per file; this script
#   only loads them and runs the sync.

if (sys.nframe() == 0L) {
  file_argument <- grep(
    "^--file=",
    commandArgs(trailingOnly = FALSE),
    value = TRUE
  )
  if (length(file_argument) == 0L) {
    message("Error: Cannot determine the script directory")
    quit(status = 1L)
  }
  script_directory <- dirname(
    normalizePath(
      sub("^--file=", "", file_argument[[1L]]),
      winslash = "/",
      mustWork = TRUE
    )
  )
  function_paths <- list.files(
    file.path(script_directory, "functions"),
    pattern = "\\.R$",
    full.names = TRUE
  )
  for (function_path in function_paths) {
    source(function_path)
  }
  tryCatch(
    run_sync_agent_instructions(),
    error = function(error) {
      message("Error: ", conditionMessage(error))
      quit(status = 1L)
    }
  )
}
