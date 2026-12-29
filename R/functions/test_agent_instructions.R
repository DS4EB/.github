#' @title Check the shared agent instructions and brand tokens
#' @description
#' Checks that the required reference files exist; their encoding; local links
#' and wrapping in Markdown; parsing and line length in R files, including
#' every file in `R/functions/`; the 2027 tokens and fonts in the lecture
#' template; the theme colours, theme fonts and layout names of its PowerPoint
#' deck; the 2027 tokens, fonts and logo assets of the website; and that
#' neither still uses a previous (SSoQE) token; and that the slides, the
#' exercises and the website share one code-highlighting theme; and that the
#' adapter written into other repositories names the 2027 colours and fonts.
#' Optionally checks that no private repository name appears in the reference
#' files, which needs the GitHub CLI.
#' @param canonical_root
#' Root of the `.github` checkout that holds the reference files.
#' @param workspace_root
#' Folder that holds the other DS4EB checkouts.
#' @param check_private_names
#' Logical. If `TRUE`, also check for private repository names.
#' @return
#' `TRUE`, invisibly, when all checks pass. Otherwise stops with every failure
#' message. Warns when the lecture template or the website is not found in
#' `workspace_root` and skips its check.
test_agent_instructions <- function(
  canonical_root,
  workspace_root,
  check_private_names = FALSE
) {
  required_files <- c(
    "AGENTS.md",
    ".ai/core.md",
    ".ai/r-style.md",
    ".ai/quarto-style.md",
    ".ai/presentation-authoring.md",
    ".ai/agents/presentation-reviewer.md",
    ".ai/branding.md",
    ".ai/repository-profiles.md",
    ".ai/repository.md",
    ".github/copilot-instructions.md",
    "copilot-instructions.md",
    "CLAUDE.md",
    "GEMINI.md",
    ".cursor/rules/ssoqe-agent-instructions.mdc",
    "R/sync_agent_instructions.R",
    "R/get_active_ssoqe_repositories.R",
    "R/test_agent_instructions.R"
  )
  # The functions of this script are checked like the listed R files.
  function_files <- file.path(
    "R",
    "functions",
    list.files(
      file.path(canonical_root, "R", "functions"),
      pattern = "\\.R$"
    )
  )
  required_files <- c(required_files, function_files)
  paths <- file.path(canonical_root, required_files)
  failures <- character()
  missing <- required_files[!file.exists(paths)]
  for (path in missing) {
    failures <- add_failure(
      failures,
      paste("Missing required file:", path)
    )
  }
  paths <- paths[file.exists(paths)]

  for (path in paths) {
    failures <- check_encoding(path, failures)
  }

  markdown_paths <- paths[grepl("\\.(md|mdc)$", paths)]
  for (path in markdown_paths) {
    failures <- check_markdown_links(path, failures)
    failures <- check_markdown_wrapping(path, failures)
  }

  r_paths <- paths[grepl("\\.R$", paths)]
  for (path in r_paths) {
    failures <- check_r_parse(path, failures)
    failures <- check_r_line_length(path, failures)
  }

  # Previous (SSoQE) tokens: neither the lecture template nor the website
  #   may still use them; see .ai/branding.md.
  previous_colors <- c(
    white = "#F2F4F2",
    black = "#1F2937",
    midnightGreen = "#155560",
    persianGreen = "#509A8E",
    cambridgeBlue = "#A1C3B3",
    satinSheenGold = "#C2A337"
  )
  previous_fonts <- c(
    body = "Plus Jakarta Sans",
    heading = "Space Grotesk",
    monospace = "JetBrains Mono"
  )

  # The lecture template and the website carry the 2027 tokens, under the
  #   same names; the website also carries the exported logo assets.
  brand_colors <- c(
    paper = "#F6F9F8",
    surface = "#FFFFFF",
    ink = "#182729",
    muted = "#5A696A",
    petrol = "#0F4C5C",
    seaGreen = "#4FA3A0",
    brass = "#BFA33A",
    mint = "#D3E9E6",
    link = "#1F6E7E",
    tip = "#E4F2EF",
    crimson = "#B3263A",
    codeBackground = "#EAF4F1",
    logoTile = "#0A1316"
  )
  brand_fonts <- c(
    body = "IBM Plex Sans",
    heading = "IBM Plex Sans Condensed",
    monospace = "IBM Plex Mono"
  )
  # Theme slots of the PowerPoint deck. Accents 1 to 4 are the categorical
  #   data palette, whose third colour (olive) has no token of its own.
  pptx_colors <- c(
    dk1 = brand_colors[["ink"]],
    lt1 = brand_colors[["paper"]],
    dk2 = brand_colors[["muted"]],
    lt2 = brand_colors[["mint"]],
    accent1 = brand_colors[["petrol"]],
    accent2 = brand_colors[["seaGreen"]],
    accent3 = "#8DB36F",
    accent4 = brand_colors[["brass"]],
    accent5 = brand_colors[["crimson"]],
    accent6 = brand_colors[["link"]],
    hlink = brand_colors[["link"]],
    folHlink = brand_colors[["muted"]]
  )
  pptx_fonts <- c(
    major = brand_fonts[["heading"]],
    minor = brand_fonts[["body"]]
  )
  pptx_layouts <- c(
    "Title Slide",
    "Title and Content",
    "Section Header",
    "Two Content",
    "Title Only",
    "Blank"
  )
  website_logo_assets <- c(
    "SSOQE_logo3.png",
    "ds4eb_hex_1024.png",
    "ds4eb_hex_512.png",
    "ds4eb_hex_180.png",
    "ds4eb_favicon_32.png",
    "ds4eb_favicon_16.png",
    "ds4eb_lockup_light.png",
    "ds4eb_lockup_dark.png",
    "ds4eb_hex_sticker.png"
  )

  # The adapter text repeats the main colours and all fonts; surface, tip,
  #   code background and logo tile are only in .ai/branding.md.
  adapter_text <- build_adapter_markdown(
    repository_profile = "template-lecture",
    canonical_revision = strrep("0", 40L),
    canonical_repository = "https://github.com/DS4EB/.github"
  )
  adapter_colors <- brand_colors[c(
    "paper", "ink", "muted", "petrol", "seaGreen", "brass", "mint", "link",
    "crimson"
  )]
  # With its role, because "IBM Plex Sans" is also part of the heading font
  adapter_fonts <- paste0(
    brand_fonts[c("heading", "body", "monospace")],
    c(" (headings)", " (body)", " (code)")
  )
  for (value in c(adapter_colors, adapter_fonts)) {
    if (!grepl(value, adapter_text, fixed = TRUE)) {
      failures <- add_failure(
        failures,
        paste("Adapter text lacks the brand token:", value)
      )
    }
  }
  for (value in c(previous_colors, previous_fonts)) {
    if (grepl(value, adapter_text, fixed = TRUE)) {
      failures <- add_failure(
        failures,
        paste("Adapter text still names a previous token:", value)
      )
    }
  }

  template_root <- find_lecture_template(workspace_root)
  if (!is.na(template_root)) {
    color_text <- read_text(
      file.path(template_root, "Presentation", "colors.json")
    )
    font_text <- read_text(
      file.path(template_root, "Presentation", "fonts.json")
    )
    for (name in names(brand_colors)) {
      if (!contains_json_value(
        color_text,
        name,
        brand_colors[[name]]
      )) {
        failures <- add_failure(
          failures,
          paste("Lecture color drift:", name)
        )
      }
    }
    for (name in names(brand_fonts)) {
      if (!contains_json_value(
        font_text,
        name,
        brand_fonts[[name]]
      )) {
        failures <- add_failure(
          failures,
          paste("Lecture font drift:", name)
        )
      }
    }
    template_upper <- toupper(paste(color_text, font_text, sep = "\n"))
    for (value in c(previous_colors, previous_fonts)) {
      if (grepl(toupper(value), template_upper, fixed = TRUE)) {
        failures <- add_failure(
          failures,
          paste("Lecture template still uses a previous token:", value)
        )
      }
    }

    # The PowerPoint deck carries the same tokens in its theme, and the
    #   standard layout names, by which PowerPoint matches slides when the
    #   design is applied to an existing deck.
    path_deck <- file.path(template_root, "Presentation", "presentation.pptx")
    if (file.exists(path_deck)) {
      deck_brand <- load_pptx_brand(path_deck)
      for (slot in names(pptx_colors)) {
        if (!identical(
          unname(deck_brand$colors[slot]),
          pptx_colors[[slot]]
        )) {
          failures <- add_failure(
            failures,
            paste("PowerPoint theme color drift:", slot)
          )
        }
      }
      for (role in names(pptx_fonts)) {
        if (!identical(
          unname(deck_brand$fonts[role]),
          pptx_fonts[[role]]
        )) {
          failures <- add_failure(
            failures,
            paste("PowerPoint theme font drift:", role)
          )
        }
      }
      for (layout in setdiff(pptx_layouts, deck_brand$layouts)) {
        failures <- add_failure(
          failures,
          paste("PowerPoint layout missing:", layout)
        )
      }
    } else {
      failures <- add_failure(
        failures,
        paste("PowerPoint deck of the lecture template missing:", path_deck)
      )
    }
  } else {
    warning("Lecture template not present; skipped JSON brand check")
  }

  website_style <- find_website_style(workspace_root)
  if (!is.na(website_style)) {
    scss <- read_text(website_style)
    scss_upper <- toupper(scss)
    # Colours must be defined as SCSS variables (seaGreen -> $sea-green) on
    #   a line of their own, not commented out, and ending at the value; each
    #   font must lead its Bootstrap font variable, so that the body font is
    #   not satisfied by a heading fallback or #FFFFFF by any white.
    for (name in names(brand_colors)) {
      variable <- tolower(gsub("([a-z])([A-Z])", "\\1-\\2", name))
      pattern <- paste0(
        "(?m)^[ \\t]*\\$", variable, "\\s*:\\s*", brand_colors[[name]],
        "\\s*[;!]"
      )
      if (!grepl(pattern, scss, ignore.case = TRUE, perl = TRUE)) {
        failures <- add_failure(
          failures,
          paste0(
            "Website branding token missing: $", variable, ": ",
            brand_colors[[name]]
          )
        )
      }
    }
    font_variables <- c(
      body = "font-family-sans-serif",
      heading = "headings-font-family",
      monospace = "font-family-monospace"
    )
    for (role in names(brand_fonts)) {
      pattern <- paste0(
        "\\$", font_variables[[role]], "\\s*:\\s*\"", brand_fonts[[role]],
        "\""
      )
      if (!grepl(pattern, scss, perl = TRUE)) {
        failures <- add_failure(
          failures,
          paste0(
            "Website branding font missing: $", font_variables[[role]],
            " must start with \"", brand_fonts[[role]], "\""
          )
        )
      }
    }
    for (value in c(previous_colors, previous_fonts)) {
      if (grepl(toupper(value), scss_upper, fixed = TRUE)) {
        failures <- add_failure(
          failures,
          paste("Website still uses a previous branding token:", value)
        )
      }
    }
    photos_directory <- file.path(dirname(website_style), "photos")
    for (asset in website_logo_assets) {
      if (!file.exists(file.path(photos_directory, asset))) {
        failures <- add_failure(
          failures,
          paste("Website logo asset missing:", asset)
        )
      }
    }
  } else {
    warning("Website checkout not present; skipped SCSS brand check")
  }

  # Code highlighting: the lecture template generates ds4eb-light.theme;
  #   the website keeps an unchanged copy, and the slides, the exercises
  #   and the website all use it as their highlight-style.
  if (!is.na(template_root) && !is.na(website_style)) {
    website_root <- dirname(website_style)
    code_themes <- c(
      template = file.path(template_root, "Presentation", "ds4eb-light.theme"),
      website = file.path(website_root, "ds4eb-light.theme")
    )
    for (source in names(code_themes)) {
      if (!file.exists(code_themes[[source]])) {
        failures <- add_failure(
          failures,
          paste("Code highlighting theme missing:", code_themes[[source]])
        )
      }
    }
    if (all(file.exists(code_themes))) {
      theme_text <- gsub("\r\n", "\n", vapply(code_themes, read_text, ""))
      if (!identical(theme_text[["template"]], theme_text[["website"]])) {
        failures <- add_failure(
          failures,
          paste(
            "Website ds4eb-light.theme differs from the lecture template;",
            "copy it from the template's Presentation folder"
          )
        )
      }
    }
    quarto_configs <- c(
      file.path(template_root, "Presentation", "_quarto.yml"),
      file.path(template_root, "R", "Exercises", "_quarto.yml"),
      file.path(website_root, "_quarto.yml")
    )
    for (config in quarto_configs) {
      if (
        file.exists(config) &&
          !grepl(
            "highlight-style:\\s*\\S*ds4eb-light\\.theme",
            read_text(config),
            perl = TRUE
          )
      ) {
        failures <- add_failure(
          failures,
          paste("Quarto config does not use ds4eb-light.theme:", config)
        )
      }
    }
  }

  if (check_private_names) {
    script_directory <- file.path(canonical_root, "R")
    source(
      file.path(script_directory, "get_active_ssoqe_repositories.R"),
      local = environment()
    )
    repositories <- get_active_ssoqe_repositories()
    private_names <- repositories$name[repositories$isPrivate]
    public_text <- paste(
      vapply(paths, read_text, character(1L)),
      collapse = "\n"
    )
    if (any(vapply(
      private_names,
      grepl,
      logical(1L),
      x = public_text,
      fixed = TRUE
    ))) {
      failures <- add_failure(
        failures,
        "Private repository name found in canonical files"
      )
    }
  }

  if (length(failures) > 0L) {
    stop(paste(failures, collapse = "\n"), call. = FALSE)
  }
  message("DS4EB agent-instruction validation passed.")
  invisible(TRUE)
}
