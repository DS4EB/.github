#' @title Build the adapter files of a repository
#' @description
#' Builds the text of every adapter file, one for each supported AI tool.
#' @inheritParams build_adapter_markdown
#' @return
#' A list of character strings, named by the path inside the repository.
build_adapter_files <- function(
  repository_profile,
  canonical_revision,
  canonical_repository
) {
  markdown <- build_adapter_markdown(
    repository_profile = repository_profile,
    canonical_revision = canonical_revision,
    canonical_repository = canonical_repository
  )
  cursor <- normalize_text(
    paste0(
      "---\n",
      "description: DS4EB repository and authoring instructions\n",
      "alwaysApply: true\n",
      "---\n\n",
      markdown
    )
  )

  list(
    "AGENTS.md" = markdown,
    ".github/copilot-instructions.md" = markdown,
    "CLAUDE.md" = markdown,
    "GEMINI.md" = markdown,
    ".cursor/rules/ssoqe-agent-instructions.mdc" = cursor
  )
}
