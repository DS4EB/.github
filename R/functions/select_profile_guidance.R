#' @title Select the rule that belongs to a repository profile
#' @param repository_profile
#' Profile as returned by [resolve_repository_profile()].
#' @return
#' A Markdown list item. Stops when the profile is unknown.
select_profile_guidance <- function(repository_profile) {
  switch(
    repository_profile,
    "quarto-website" = bullet(
      "Render from the root Quarto website project into its configured ",
      "`docs/` directory. Edit source pages and source SCSS, never ",
      "rendered site files."
    ),
    "template-lecture" = bullet(
      "Render the presentation through the repository wrapper, normally ",
      "`R/render.R`. Edit theme JSON and run `R/generate_theme.R`; do not ",
      "hand-edit generated theme or publication files."
    ),
    "mixed-legacy-r" = bullet(
      "Preserve the repository's established R/Quarto entry points. Do not ",
      "migrate it to the current lecture template without an explicit ",
      "migration task."
    ),
    "content-binary" = bullet(
      "Preserve source and binary ownership. Do not convert or hand-edit ",
      "generated office, image, PDF, or site artifacts without an explicit ",
      "workflow."
    ),
    stop(
      "Unsupported repository profile: ",
      repository_profile,
      call. = FALSE
    )
  )
}
