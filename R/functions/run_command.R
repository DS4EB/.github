#' @title Run a system command
#' @description
#' Runs a command and stops with its error output when it fails.
#' @param command
#' Name of the command.
#' @param arguments
#' Character vector of arguments, quoted for the shell where needed.
#' @return
#' Character vector with the lines of the standard output.
run_command <- function(command, arguments) {
  error_file <- tempfile("ssoqe-command-error-")
  on.exit(unlink(error_file), add = TRUE)
  output <- suppressWarnings(
    system2(
      command = command,
      args = arguments,
      stdout = TRUE,
      stderr = error_file
    )
  )
  status <- attr(output, "status")
  if (is.null(status)) {
    status <- 0L
  }
  if (status != 0L) {
    details <- readLines(error_file, warn = FALSE)
    stop(
      paste(c("Command failed:", details), collapse = "\n"),
      call. = FALSE
    )
  }
  output
}
