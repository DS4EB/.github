#' Append a failure message
#'
#' @param failures Character vector of failure messages so far.
#' @param message Failure message to add.
#' @return `failures` with `message` appended.
add_failure <- function(failures, message) {
  c(failures, message)
}
