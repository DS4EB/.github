#!/usr/bin/env Rscript

# Validate the canonical agent instructions and the shared brand tokens.
#   Run from the repository root:
#   Rscript R/test_agent_instructions.R [--canonical-root <path>]
#     [--workspace-root <path>] [--check-private-names]
#   The functions live in R/functions/, one function per file; this script
#   only loads them and runs the checks.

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
    run_test_agent_instructions(script_directory),
    error = function(error) {
      message("Error: ", conditionMessage(error))
      quit(status = 1L)
    }
  )
}
