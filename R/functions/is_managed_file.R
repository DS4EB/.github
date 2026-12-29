#' @title Check whether an adapter file may be written
#' @param path
#' Path to the adapter file.
#' @param managed_marker
#' Text that marks a file as generated. It keeps the former school name,
#' because adapters already written into lesson repositories carry it.
#' @return
#' `TRUE` when the file does not exist or carries the marker, so that files
#' written by hand are never replaced.
is_managed_file <- function(
  path,
  managed_marker = "SSOQE-GENERATED-AGENT-ADAPTER"
) {
  !file.exists(path) || grepl(
    managed_marker,
    read_text(path),
    fixed = TRUE
  )
}
