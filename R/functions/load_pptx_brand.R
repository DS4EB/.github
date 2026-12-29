#' @title Load the brand elements of a PowerPoint deck
#' @description
#' Reads the colours and fonts of the theme named `theme_name` and the names
#' of the slide layouts from a PPTX file. It uses base R only, because this
#' repository has no package library.
#' @param path_pptx
#' Path to the PPTX file.
#' @param theme_name
#' Name of the theme inside the deck.
#' @return
#' A list with `colors` (upper-case hex values with `#`, named by theme slot
#' such as `dk1`), `fonts` (named `major` and `minor`) and `layouts` (the
#' layout names, in no particular order). `colors` and `fonts` are empty when
#' the deck has no theme with that name.
#' @details
#' The XML is matched as text. This works for files written by PowerPoint and
#' by the theme generator of the lecture template, which both use the prefixes
#' `a:` and `p:`.
load_pptx_brand <- function(
  path_pptx,
  theme_name = "DS4EB 2027"
) {
  if (!file.exists(path_pptx)) {
    stop("PowerPoint deck not found: ", path_pptx, call. = FALSE)
  }

  deck_directory <- tempfile("pptx_brand_")
  on.exit(unlink(deck_directory, recursive = TRUE), add = TRUE)

  deck_files <- utils::unzip(path_pptx, list = TRUE)$Name
  theme_files <- grep(
    "^ppt/theme/theme[0-9]+[.]xml$",
    deck_files,
    value = TRUE
  )
  layout_files <- grep(
    "^ppt/slideLayouts/slideLayout[0-9]+[.]xml$",
    deck_files,
    value = TRUE
  )
  utils::unzip(
    path_pptx,
    files = c(theme_files, layout_files),
    exdir = deck_directory
  )

  colors <- character()
  fonts <- character()
  theme_texts <- vapply(
    file.path(deck_directory, theme_files),
    read_text,
    character(1L)
  )
  is_brand_theme <- grepl(
    paste0("<a:theme\\s[^>]*name=\"", theme_name, "\""),
    theme_texts,
    perl = TRUE
  )

  if (any(is_brand_theme)) {
    theme_text <- theme_texts[is_brand_theme][[1L]]

    # A slot holds an RGB value, or a system colour with its last value
    slot_pattern <- paste0(
      "(?s)<a:(dk1|lt1|dk2|lt2|accent[1-6]|hlink|folHlink)>",
      "\\s*<a:(?:srgbClr\\s[^>]*?val|sysClr\\s[^>]*?lastClr)",
      "=\"([0-9A-Fa-f]{6})\""
    )
    slots <- regmatches(
      theme_text,
      gregexpr(slot_pattern, theme_text, perl = TRUE)
    )[[1L]]
    colors <- paste0(
      rep("#", length(slots)),
      toupper(sub(slot_pattern, "\\2", slots, perl = TRUE))
    )
    names(colors) <- sub(slot_pattern, "\\1", slots, perl = TRUE)

    for (role in c("major", "minor")) {
      font_pattern <- paste0(
        "(?s)^.*<a:", role, "Font>\\s*<a:latin\\s[^>]*?",
        "typeface=\"([^\"]*)\".*$"
      )
      if (grepl(font_pattern, theme_text, perl = TRUE)) {
        fonts[[role]] <- sub(font_pattern, "\\1", theme_text, perl = TRUE)
      }
    }
  }

  layout_pattern <- "(?s)^.*<p:cSld\\s[^>]*?name=\"([^\"]*)\".*$"
  layouts <- vapply(
    file.path(deck_directory, layout_files),
    function(path) {
      sub(layout_pattern, "\\1", read_text(path), perl = TRUE)
    },
    character(1L),
    USE.NAMES = FALSE
  )

  list(
    colors = colors,
    fonts = fonts,
    layouts = layouts
  )
}
