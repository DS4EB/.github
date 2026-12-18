# DS4EB visual identity

This document records the DS4EB visual system adopted for the 2027 school. It governs new or deliberately modified visual material; it is not authorization to redesign existing output. The look keeps the school's logo and its teal, sea-green and brass family, shifted slightly cooler, and takes its character from IBM Plex type, a faint plot-grid motif and a hexagonal logo frame.

## Transition status

The 2027 identity was adopted on 2026-12-18 and is being rolled out as one coordinated change. Until that change lands, the existing implementations still carry the previous (SSoQE) tokens:

- the lecture template JSON (`Presentation/colors.json`, `fonts.json`, `custom_theme.json`) and every lesson theme generated from it;
- the website `styles.scss`, favicon and site image;
- the PPTX template;
- the brand checks in `R/test_agent_instructions.R` and the brand summary written into lesson adapters by `R/sync_agent_instructions.R`.

While a repository is not yet migrated, keep its existing tokens internally consistent and do not migrate it piecemeal. Migrate a repository only as part of the coordinated brand change or on an explicit request. The previous tokens are listed under [previous tokens](#previous-tokens-ssoqe-until-2026) for reference.

## Color tokens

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

Title slides and the website hero use petrol as background with paper (`#F6F9F8`) text.

- Categorical data palette, in order: `#0F4C5C`, `#4FA3A0`, `#8DB36F`, `#BFA33A`.
- Sequential data palette: `#0F4C5C`, `#2E7B80`, `#4FA3A0`, `#A9D3CC`, `#E4F2EF`.
- Use semantic tokens rather than introducing near-duplicate colors.
- Sea green (2.8:1 on paper) and brass (2.3:1 on paper) are never text colors on light backgrounds. Use them as fills behind ink text, underlines, rules, borders and chart marks.
- Brass is an accent, not a default body-text or heading color.
- Check text/background contrast whenever colors are combined or transparency is introduced. Readable contrast takes precedence over brand preference.

Reference contrast ratios (WCAG 2): ink on paper 14.6:1, muted on paper 5.4:1, petrol on paper 9.0:1, link on paper 5.5:1, ink on code background 13.7:1, paper on petrol 9.0:1, ink on brass 6.3:1, white on crimson 6.5:1.

## Typography

- Headings: **IBM Plex Sans Condensed**, weight 700, then IBM Plex Sans and system sans-serif fallbacks.
- Body: **IBM Plex Sans**, weight 400 (bold 700), followed by suitable system sans-serif fallbacks.
- Code: **IBM Plex Mono**, followed by suitable system monospace fallbacks. Turn code ligatures off (`font-variant-ligatures: none`) so that operators such as `|>` and `<-` appear as typed.
- Keep heading letter spacing near `-0.01em` and headings in sentence or title case, not uppercase.
- Do not add another web-font dependency for convenience. Retain fallbacks so content remains usable when remote fonts are unavailable.

## Motif and emphasis

- **Plot grid:** a faint square grid, as on a ggplot2 panel, is the recurring motif. On petrol title slides and the website hero it is drawn in paper at about 9% opacity; on content slides in ink at about 4–5% opacity. In figures, use a light grey panel with white grid lines. The grid must stay faint enough never to compete with real figures; leave it out wherever it would.
- **Key-word emphasis:** mark key words with a thick underline in the role color (petrol for concepts, sea green for methods and tools, brass for results), with the word itself bold in ink. Do not set emphasized words on filled color blocks.
- **Callouts:** tips on the tip background, warnings on crimson; label them in words ("Tip", "Warning") so that meaning never rests on color alone.

## Logo and wordmark

- The logo image is unchanged: `SSOQE_logo3`, kept from the school's former name (SSoQE). Preserve its aspect ratio, transparency, internal padding and original colors. Do not stretch, recolor, trace, redraw or substitute it.
- **Hex frame:** the primary presentation of the logo is the unchanged image set inside a pointy-top hexagon (width to height 0.866) filled with the near-black logo tile `#0A1316`. The frame is a clip of the image, not a redrawn mark. Use it for title slides, the website, favicons and avatars. The unframed image remains valid where a frame does not fit.
- **Wordmark:** `{DS4EB}` in capitals, set in the heading font; the braces and the `4` in brass, the letters in petrol on light backgrounds or paper on petrol. The full name "Data Science for Ecology and Biodiversity" may follow in the body font.
- **Lockups:** hex mark followed by the wordmark (default), optionally with the full name below the wordmark; stacked hex, wordmark and full name for square formats.
- Brass on paper is below 3:1; on light backgrounds the wordmark accent relies on the logotype exception, so never repeat the brass-on-paper pairing for ordinary text.
- Exported logo assets (hex mark, favicons, lockups, hex sticker) are recorded here once they exist. Until then, keep using `SSOQE_logo3` as published.
- Third-party marks are outside the DS4EB brand system. They require their own permission and attribution and must not imply endorsement.

## Implementations and ownership

- For template-derived lectures, edit `Presentation/colors.json`, `Presentation/fonts.json`, or `Presentation/custom_theme.json`, then run `R/generate_theme.R`. The generated SCSS, font include, exercise theme, and R plotting theme remain tracked products, not editable sources.
- For the public website, `styles.scss` is the format-specific implementation of the shared tokens. Lecture layout rules do not automatically apply to it.
- The PPTX template carries the same tokens, fonts (with fallbacks), plot-grid background and hex logo in its slide master. Its layouts keep PowerPoint's standard names (Title Slide, Title and Content, Section Header, Two Content, Title Only, Blank).
- A repository may document an intentional deviation in `.ai/repository.md`. Undocumented drift is an error.
- A global brand change must update this registry, every affected editable implementation, generated files, the brand checks in `R/test_agent_instructions.R`, and rendered visual checks in one coordinated change.

## Previous tokens (SSoQE, until 2026)

Kept for reference while implementations migrate. Do not use them for new material.

| Token | Value |
| --- | ---: |
| White | `#F2F4F2` |
| Black | `#1F2937` |
| Midnight green | `#155560` |
| Persian green | `#509A8E` |
| Cambridge blue | `#A1C3B3` |
| Satin sheen gold | `#C2A337` |

Previous fonts: Space Grotesk (headings, 600), Plus Jakarta Sans (body), JetBrains Mono (code).
