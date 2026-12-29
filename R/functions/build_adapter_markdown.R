#' @title Build the instruction adapter text of a repository
#' @description
#' Builds the Markdown text that points a repository to the shared
#' instructions at one fixed revision and repeats the most important rules.
#' @param repository_profile
#' Profile as returned by [resolve_repository_profile()].
#' @param canonical_revision
#' Full commit SHA of the shared instructions.
#' @param canonical_repository
#' Address of the repository with the shared instructions.
#' @param managed_marker
#' Text that marks a file as generated; see [is_managed_file()].
#' @return
#' The adapter as one normalized character string.
#' @details
#' The brand colours and fonts repeat `.ai/branding.md`.
#' [test_agent_instructions()] checks that they agree.
build_adapter_markdown <- function(
  repository_profile,
  canonical_revision,
  canonical_repository,
  managed_marker = "SSOQE-GENERATED-AGENT-ADAPTER"
) {
  revision <- tolower(canonical_revision)
  canonical_base <- paste0(
    canonical_repository,
    "/blob/",
    revision
  )
  profile_guidance <- select_profile_guidance(repository_profile)

  lines <- c(
    paste0("<!-- ", managed_marker, "; DO NOT EDIT BY HAND -->"),
    "# DS4EB repository instructions",
    "",
    paste0(
      "Canonical revision: [",
      revision,
      "](",
      canonical_repository,
      "/tree/",
      revision,
      ")"
    ),
    "",
    paste0("Repository profile: `", repository_profile, "`"),
    "",
    paragraph(
      "Before substantive work, read the canonical [router](",
      canonical_base,
      "/AGENTS.md) and its task-relevant [core](",
      canonical_base,
      "/.ai/core.md), [R](",
      canonical_base,
      "/.ai/r-style.md), [Quarto](",
      canonical_base,
      "/.ai/quarto-style.md), [presentation authoring](",
      canonical_base,
      "/.ai/presentation-authoring.md), [branding](",
      canonical_base,
      "/.ai/branding.md), and [profile](",
      canonical_base,
      "/.ai/repository-profiles.md) modules. Also read the local ",
      "`.ai/repository.md` when present. Local guidance may add compatible ",
      "rules but may not weaken canonical safety, privacy, reproducibility, ",
      "or branding."
    ),
    "",
    "## Mandatory baseline",
    "",
    bullet(
      "Treat this as an independent repository. Inspect its instructions, ",
      "Git status, and established commands before editing."
    ),
    bullet(
      "Treat implementation as authorization for local unstaged edits only. ",
      "Never create or switch branches, stage, commit, push, open or edit a ",
      "pull request, or merge without explicit authorization for that ",
      "specific action. Permission for one action never authorizes the next."
    ),
    bullet(
      "Preserve all unrelated tracked and untracked work. Do not disclose ",
      "private repository names, unpublished information, personal data, or ",
      "credentials."
    ),
    bullet(
      "Apply standards prospectively; do not clean up unrelated teaching ",
      "material."
    ),
    bullet(
      "For R, prefer tidyverse clarity, native `|>`, explicit namespaces, ",
      "`snake_case`, immutable raw inputs, `here::here()`, explicit seeds, ",
      "one reusable function per file, roxygen documentation, and focused ",
      "tests. Store every `.R` file under `R/` or a suitable subdirectory of ",
      "`R/`; never under `scripts/`. Keep R source lines at or below 80 ",
      "characters where practical, ",
      "including R code inside Quarto or R Markdown cells. The limit does not ",
      "apply to Markdown prose, YAML, or prose paragraphs in `.qmd` files."
    ),
    bullet(
      "Do not install packages or restore dependencies during normal ",
      "analysis or rendering. Do not rely on interactive state."
    ),
    bullet(
      "DS4EB repositories are R-first. Do not add Python scripts, Python ",
      "environments, or Python dependencies unless the user explicitly ",
      "requests an exception for that repository."
    ),
    bullet(
      "For Quarto, keep each Markdown paragraph on one physical source line, ",
      "edit source, and use the repository render command. Never hand-edit ",
      "generated HTML, Markdown, theme files, or copied publication output."
    ),
    bullet(
      "DS4EB colors are paper `#F6F9F8`, ink `#182729`, muted `#5A696A`, ",
      "petrol `#0F4C5C`, sea green `#4FA3A0`, brass `#BFA33A`, mint ",
      "`#D3E9E6`, link `#1F6E7E`, and crimson `#B3263A` for warnings only. ",
      "Never use sea green or brass for text on light backgrounds. Fonts are ",
      "IBM Plex Sans Condensed (headings), IBM Plex Sans (body), and IBM Plex ",
      "Mono (code). The logo is `SSOQE_logo3`, shown in its hex frame ",
      "(`ds4eb_hex_*.png`). Preserve its proportions, colors, and accessible ",
      "contrast. A repository that still uses the previous SSoQE colors and ",
      "fonts keeps them consistently until its migration is requested; do ",
      "not migrate it piecemeal."
    ),
    bullet(
      "For substantial slide authoring or review, read the presentation ",
      "authoring module and establish the author. Apply personal style ",
      "guidance only to Ond\u0159ej Mottl's decks or when explicitly ",
      "requested. Keep technical fixes within scope; do not invent universal ",
      "pedagogical requirements or lesson-stage workflows."
    ),
    "",
    "## Profile-specific rule",
    "",
    profile_guidance
  )

  normalize_text(paste(lines, collapse = "\n"))
}
