#' @title Append a failure message
#' @description
#' Adds one message to the failures collected by the checks.
#' @param failures
#' Character vector of failure messages so far.
#' @param message
#' Failure message to add.
#' @return
#' `failures` with `message` appended.
add_failure <- function(failures, message) {
  c(failures, message)
}
