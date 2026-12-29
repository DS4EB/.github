# DS4EB visual identity

This document records the DS4EB visual system adopted for the 2027 school. It governs new or deliberately modified visual material; it is not authorization to redesign existing output. The look builds on the school's logo and its petrol, sea-green and brass colours, with IBM Plex type, a faint plot-grid motif and a hexagonal logo frame.

## Transition status

The 2027 identity was chosen on 2026-12-18, approved on 2026-12-21, and is being rolled out as one coordinated change. Already migrated: the [logo assets](#logo-assets) and the public website (`styles.scss`, site image, favicon and the left rail); the website brand checks in `R/test_agent_instructions.R` expect the 2027 tokens. Also migrated: the lecture template (`Presentation/colors.json`, `fonts.json`, `custom_theme.json`, its generated theme and R figure theme, and its title slide) and its PowerPoint deck (`Presentation/presentation.pptx`), checked against the 2027 tokens by `R/test_agent_instructions.R`. Still carrying the previous (SSoQE) tokens until their part of the change is merged:

- every lesson theme generated from the previous lecture template, and the lesson sources that use the previous names (see [old-to-new names](#old-to-new-names));
- the adapters in lesson repositories, until they are written again with `R/sync_agent_instructions.R`, whose brand summary already names the 2027 tokens;
- the shields.io badges in this repository's `README.md` and `profile/README.md` (`155560`, `509A8E`, `C2A337`), which belong to the organisation-profile documentation.

While a repository is not yet migrated, keep its existing tokens internally consistent and do not migrate it piecemeal. Migrate a repository only as part of the coordinated brand change or on an explicit request. The previous tokens are listed under [previous tokens](#previous-tokens-ssoqe-until-2026) for reference.

## Color tokens

These are the 2027 tokens. The lesson themes and the adapters already in lesson repositories do not use them yet; see [transition status](#transition-status).

| Token | Value | Default role |
| --- | ---: | --- |
| Paper | `#F6F9F8` | Page and slide background |
| Surface | `#FFFFFF` | Cards, panels, table bodies |
| Ink | `#182729` | Body text and dark neutral |
| Muted | `#5A696A` | Captions, metadata, footers |
| Petrol | `#0F4C5C` | Headings, primary structure, title and section slides, table headers |
| Sea green | `#4FA3A0` | Secondary emphasis, code-block rule, second data series |
| Brass | `#BFA33A` | Restrained accent: buttons with dark text, wordmark accent, key results |
| Mint | `#D3E9E6` | Light fills, tags, subtle surfaces |
| Link | `#1F6E7E` | Links |
| Tip | `#E4F2EF` | Tip and note callout background |
| Crimson | `#B3263A` | Warnings only, with white or paper text |
| Code background | `#EAF4F1` | Code blocks and inline code |
| Logo tile | `#0A1316` | Near-black ground behind the logo in the hex frame |

Title slides and the website's left rail use petrol as background with paper (`#F6F9F8`) text.

- Categorical data palette, in order: `#0F4C5C`, `#4FA3A0`, `#8DB36F`, `#BFA33A`.
- In figures, pair the categorical colours with a second cue (shape, line type or direct labels). The four colours stay apart under simulated colour-vision deficiency, but sea green, olive and brass have almost the same lightness and merge in greyscale print.
- Sequential data palette: `#0F4C5C`, `#2E7B80`, `#4FA3A0`, `#A9D3CC`, `#E4F2EF`.
- Use semantic tokens rather than introducing near-duplicate colors.
- Sea green (2.8:1 on paper) and brass (2.3:1 on paper) are never text colors on light backgrounds. Use them as fills behind ink text, underlines, rules, borders and chart marks.
- Brass is an accent, not a default body-text or heading color.
- Check text/background contrast whenever colors are combined or transparency is introduced. Readable contrast takes precedence over brand preference.

Reference contrast ratios (WCAG 2): ink on paper 14.6:1, muted on paper 5.4:1, petrol on paper 9.0:1, link on paper 5.5:1, ink on code background 13.7:1, paper on petrol 9.0:1, ink on brass 6.3:1, white on crimson 6.5:1.

## Typography

These are the 2027 fonts. The lesson themes and the adapters already in lesson repositories do not use them yet; see [transition status](#transition-status).

- Headings: **IBM Plex Sans Condensed**, weight 700, then IBM Plex Sans and system sans-serif fallbacks.
- Body: **IBM Plex Sans**, weight 400 (bold 700), followed by suitable system sans-serif fallbacks.
- Code: **IBM Plex Mono**, followed by suitable system monospace fallbacks. Turn code ligatures off (`font-variant-ligatures: none`) so that operators such as `|>` and `<-` appear as typed. Code is highlighted with the brand colours only (the generated Pandoc theme `ds4eb-light.theme`, from the `syntax` entry of the template's `colors.json`): petrol bold keywords and petrol numbers, link-teal functions, crimson strings, muted italic comments and ink for the rest, each at least 4.5:1 on the code background. The slides, the exercises and the website all use this theme as their `highlight-style`; the website keeps an unchanged copy of the file, and the brand check fails if the copies differ.
- Keep heading letter spacing near `-0.01em` and headings in sentence or title case, not uppercase.
- Do not add another web-font dependency for convenience. Retain fallbacks so content remains usable when remote fonts are unavailable.
- The lecture template downloads IBM Plex from Google Fonts while rendering: the slides and exercises link it through `Presentation/fonts-include.html` (generated from `fonts.json`, with the italic of IBM Plex Mono for code comments), and `R/set_r_theme.R` loads it for figures with `sysfonts::font_add_google()`. Offline, all three fall back to system fonts. This is a recorded exception in the header of the template's `R/generate_theme.R`.

## Motif and emphasis

- **Plot grid:** a faint square grid, as on a ggplot2 panel, is the recurring motif. On petrol title slides it is drawn in paper at about 9% opacity, on the website's left rail at about 3–4% so that it never competes with the menu; on the website's pages in ink at about 4–5% opacity, and on content slides in ink at about 3.5%, weaker because a projected slide shows it larger. In figures, use a light grey panel with white grid lines. The grid must stay faint enough never to compete with real figures; leave it out wherever it would.
- **Key-word emphasis:** mark key words with a thick underline in the role color (petrol for concepts, sea green for methods and tools, brass for results), with the word itself bold in ink. Do not set emphasized words on filled color blocks.
- **Callouts:** tips on the tip background, warnings on crimson; label them in words ("Tip", "Warning") so that meaning never rests on color alone.

## Logo and wordmark

- The logo image is `SSOQE_logo3`, kept from the school's former name (SSoQE). Preserve its aspect ratio, transparency, internal padding and original colors. Do not stretch, recolor, trace, redraw or substitute it.
- **Hex frame:** the primary presentation of the logo is the original image set inside a pointy-top hexagon (width to height 0.866) filled with the near-black logo tile `#0A1316`. The frame is a clip of the image, not a redrawn mark. Use it for title slides, the website, favicons and avatars. The unframed image remains valid where a frame does not fit.
- **Wordmark:** `{DS4EB}` in capitals, set in the heading font; the braces and the `4` in brass, the letters in petrol on light backgrounds or paper on petrol. The full name "Data Science for Ecology and Biodiversity" may follow in the body font.
- **Lockups:** hex mark followed by the wordmark (default), optionally with the full name below the wordmark; stacked hex, wordmark and full name for square formats.
- Brass on paper is below 3:1; on light backgrounds the wordmark accent relies on the logotype exception, so never repeat the brass-on-paper pairing for ordinary text.
- Third-party marks are outside the DS4EB brand system. They require their own permission and attribution and must not imply endorsement.

### Logo assets

The exported assets live in the website repository's `photos/` folder, next to the original `SSOQE_logo3.png`, and are published with the site under `photos/`. Use them instead of making new crops or frames. `SSOQE_logo3.png` stays in place because existing READMEs and the old-address redirect site link to it.

| File | Size (px) | Use |
| --- | ---: | --- |
| `ds4eb_hex_1024.png` | 1024 × 1024 | Hex mark; website `image`, large uses |
| `ds4eb_hex_512.png` | 512 × 512 | Hex mark; website left rail, slides |
| `ds4eb_hex_180.png` | 180 × 180 | Hex mark; website top bar on small screens, touch icon, avatars |
| `ds4eb_favicon_32.png` | 32 × 32 | Favicon (website `favicon`) |
| `ds4eb_favicon_16.png` | 16 × 16 | Small favicon |
| `ds4eb_lockup_light.png` | 943 × 351 | Hex mark and `{DS4EB}` in petrol, for light backgrounds |
| `ds4eb_lockup_dark.png` | 943 × 351 | Hex mark and `{DS4EB}` in paper, for petrol or dark backgrounds |
| `ds4eb_hex_sticker.png` | 1039 × 1200 | Hex sticker: sea-green rim, `{DS4EB}` in paper; 50.8 mm tall at 600 dpi |

- All files are PNG with a transparent background outside the hex. The hex marks and favicons sit on square canvases, with the hex as tall as the canvas and centred.
- Geometry: pointy-top hex, width to height 0.866, filled `#0A1316`; the logo at 96% of the hex width, centred. Lockups: mark width 1.9 times the wordmark size, gap 0.45 times, braces in weight 400. Sticker: inner hex inset 4.2% from the sea-green rim, logo at 68% of the sticker width with a 5% top margin, wordmark at 13% of the sticker width.
- The assets are exported from the full-resolution `SSOQE_logo3.png` with the geometry above. Re-export from the original if a size is missing; never scale up a smaller export.

## Implementations and ownership

- For template-derived lectures, edit `Presentation/colors.json`, `Presentation/fonts.json`, or `Presentation/custom_theme.json`, then run `R/generate_theme.R` (its functions live one per file in `R/Functions/Theme/`). The generated SCSS, font include, exercise theme, and R plotting theme remain tracked products, not editable sources.
- The lecture slides "speak R": slide titles read as R comments (`# Heading -----`, in IBM Plex Mono), and section slides show a larger R-comment heading on paper over the brass rule of the title slide; the lesson title slide is petrol with the plot grid, the lesson as an R call (`> lesson("species_distribution_modelling")`), the title in IBM Plex Sans Condensed over a brass rule and a large hex mark (`# Lesson {.lesson-title data-state="ds4eb-title"}` with the divs `.lesson-call`, `.lesson-meta` and `.lesson-hex`); every other slide carries a footer of the small hex and the `{DS4EB}` wordmark. Exercise slides (`.exercise`) show a brass "EXERCISE" label in words. Figures use `theme_ds4eb()`, whose plot and legend backgrounds are opaque paper so the slide grid never shows behind axis text. The `#` and `-----` marks of the R-comment headings and the list markers are muted, because they are text. The generated `R/set_r_theme.R` is a recorded exception to one function per file: lessons source it as one script, and it defines `theme_ds4eb()` and the four `scale_*_ds4eb*()` functions together.
- For the public website, `styles.scss` is the format-specific implementation of the shared tokens. Lecture layout rules do not automatically apply to it. The website layout is a petrol left rail (Quarto's docked sidebar) with the plot grid, the hex mark, the `{DS4EB}` wordmark and the pages as R calls such as `programme()` (every page with a `>` prompt, such as `> programme()` or `> run(2026)`; groups labelled as R comments such as `# about 2027`, with their pages indented under a guide line; the group labels are not toggles, see `_rail_labels.html`); on short windows the rail tightens so the whole menu fits, on small screens it folds into a petrol top bar, and pages outside the menu keep the rail through `sidebar: rail` in their front matter. There is no hero: page titles and section headings read as R comments (`# Welcome -----`, in IBM Plex Mono), the home page gives the key facts as one sentence, the programme is drawn as calendar blocks from its Markdown table (`About/_programme_calendar.html`), the team page shows photos in hexagons, callouts take the role colours (note petrol on mint, tip sea green on the tip background, important brass, warning crimson) and show their type in words before a custom title ("Note: …"), and the footer is a mono colophon. Key words are marked with the Pandoc spans `[words]{.hl}` (concepts), `[words]{.hl-method}` (methods and tools) and `[words]{.hl-result}` (results).
- The lecture template also holds a PowerPoint deck, `Presentation/presentation.pptx`, for lessons whose teachers prefer PowerPoint; `lesson.yml` selects the slides (`slides: quarto` or `slides: pptx`). Teachers edit the slides by hand, while `R/generate_theme.R` keeps the colours and fonts of the deck's theme, "DS4EB 2027", in step with `colors.json` and `fonts.json`. Edit those files, not the theme in PowerPoint. The details are under [PowerPoint deck](#powerpoint-deck).
- A repository may document an intentional deviation in `.ai/repository.md`. Undocumented drift is an error.
- A global brand change must update this registry, every affected editable implementation, generated files, the brand checks in `R/test_agent_instructions.R`, and rendered visual checks in one coordinated change.

### PowerPoint deck

- **Theme colours:** dark 1 ink, light 1 paper, dark 2 muted, light 2 mint; accents 1 to 4 the categorical data palette in order, so that PowerPoint charts match `theme_ds4eb()`; accent 5 crimson, accent 6 link; hyperlink link, followed hyperlink muted.
- **Theme fonts:** IBM Plex Sans Condensed (headings, used for the lesson title) and IBM Plex Sans (body). IBM Plex Mono, in slide titles and code, is set by name, because a theme holds only two fonts.
- **Layouts:** Title Slide, Title and Content, Section Header, Two Content, Title Only and Blank. Keep these standard names, and only a title and a subtitle placeholder on Title Slide: PowerPoint uses them to match the slides of an existing deck.
- **Differences from the Quarto slides:** slide titles carry the muted `#` but not the closing `-----`.
- **Applying the design to an existing deck:** in PowerPoint, Design > Themes > Browse for Themes, then choose the template's `presentation.pptx`. Check every slide afterwards, because colours and fonts set by hand do not change. Do this only when a migration is requested.

## Previous tokens (SSoQE, until 2026)

Kept for reference while implementations migrate. Do not use them for new material, except to keep a repository that is not yet migrated consistent (see [transition status](#transition-status)).

| Token | Value |
| --- | ---: |
| White | `#F2F4F2` |
| Black | `#1F2937` |
| Midnight green | `#155560` |
| Persian green | `#509A8E` |
| Cambridge blue | `#A1C3B3` |
| Satin sheen gold | `#C2A337` |

Previous fonts: Space Grotesk (headings, 600), Plus Jakarta Sans (body), JetBrains Mono (code).

### Old-to-new names

A lesson that adopts the 2027 lecture template replaces these names in its own sources; the template keeps no aliases.

| Previous | 2027 |
| --- | --- |
| `white` (`#F2F4F2`) | `paper` (`#F6F9F8`) |
| `black` (`#1F2937`) | `ink` (`#182729`) |
| `midnightGreen` (`#155560`) | `petrol` (`#0F4C5C`) |
| `persianGreen` (`#509A8E`) | `seaGreen` (`#4FA3A0`) |
| `cambridgeBlue` (`#A1C3B3`) | `mint` (`#D3E9E6`) |
| `satinSheenGold` (`#C2A337`) | `brass` (`#BFA33A`) |
| `ssoqe_cols` (and its snake_case names, such as `ssoqe_cols['cambridge_blue']`) | `ds4eb_cols` (`ds4eb_cols['petrol']`, `ds4eb_cols['sea_green']`) |
| `theme_ssoqe()` | `theme_ds4eb()` |
| `scale_colour_ssoqe()`, `scale_fill_ssoqe()` | `scale_colour_ds4eb()`, `scale_fill_ds4eb()` (categorical), `scale_colour_ds4eb_continuous()`, `scale_fill_ds4eb_continuous()` (sequential) |
| `ssoqe_discrete_colors(n)` | `ds4eb_palette_categorical` (four colours; `scale_colour_ds4eb()` stops with an error for more than four groups) or `ds4eb_palette_sequential` |
| `ssoqe_primary_sequence` | `ds4eb_palette_sequential` |
| `ssoqe_diverging` | none: the 2027 identity defines no diverging palette |
| `ssoqe_text_color`, `ssoqe_background_color`, `ssoqe_accent_color` | `ds4eb_cols['ink']`, `ds4eb_cols['paper']`, `ds4eb_cols['brass']` |
| `ssoqe_base_font`, `ssoqe_heading_font`, `ssoqe_mono_font` | `ds4eb_font_body`, `ds4eb_font_heading`, `ds4eb_font_mono` |
| `.text-highlight-*` (filled blocks) | `.hl`, `.hl-method`, `.hl-result` (underlines) |
| `.title` with `.r-fit-text` on section slides | a plain `# Section` heading; the lesson title slide uses `.lesson-title` |
| `.text-color-white`, `.text-color-black` | `.text-color-paper`, `.text-color-ink` |
| `.bg-<previous name>`, `.text-color-<previous name>` (such as `.bg-midnightGreen`, `.text-color-midnightGreen`) | the same class with the 2027 name (`.bg-petrol`, `.text-color-petrol`); sea green and brass get only `.bg-seaGreen` and `.bg-brass`, so `.text-color-persianGreen` and `.text-color-satinSheenGold` have no counterpart |
| `.text-background-*`, `.text-color-accent` | none: removed |
| `.text-midnight-green`, `.text-persian-green`, `.text-cambridge-blue`, `.text-satin-sheen-gold` and the matching `.bg-*` classes (exercises only) | none: removed |
| `SSOQE_logo3.png` on the title slide | `ds4eb_hex_512.png` (title slide), `ds4eb_hex_180.png` (footer) |
