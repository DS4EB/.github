#' @title Test whether JSON text holds a given string value
#' @description
#' A plain-text match on `"name": "value"`, as written by the lecture template;
#' it does not parse the JSON.
#' @param text
#' JSON text.
#' @param name
#' Key name.
#' @param value
#' Expected string value.
#' @return
#' `TRUE` if the pair is present, otherwise `FALSE`.
contains_json_value <- function(text, name, value) {
  expected <- paste0('"', name, '": "', value, '"')
  grepl(expected, text, fixed = TRUE)
}
