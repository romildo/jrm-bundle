# Changelog

## Unreleased

- Added jrm-lista for Brazilian Portuguese exercise sheets with C code,
  sample runs and optional answer keys.

- Split the remaining jrmmisc tools into jrm-diagrams, jrm-handouts,
  jrm-listings and jrm-tables 1.0. The minipage column is now M so
  array retains m. Diagram spacing and box paragraph settings are local.
  Added a migration guide, four manuals and five examples.
- Made jrm-mintedbox select minted explicitly when other packages also
  load the tcolorbox listings library.

- Added jrm-setfonts 0.8 for LuaLaTeX and XeLaTeX. The catalogue shows
  unavailable fonts and preserves the active preset after each preview.
  Custom presets can be redefined without duplicating catalogue entries.

- Added jrm-fcsection 0.2 with TikZ chapter banners and section labels.
  Fixed the extra argument consumed by section blocks, handled preloaded
  xcolor and added examples for the standard book and article classes.

- Added jrm-linkedlist and jrm-trainlist 1.1 with Portuguese classroom
  examples and individual reference manuals. Empty linked lists now
  display `[]` and short trains have room for their captions.

- Added jrm-abstract 0.3 for books. It respects existing abstract
  environments and uses the active language for each heading.

- Added jrm-titlepage 0.2 with the command `\jrmtitlepage`. The cover
  now renders subtitles, handles missing fields, scopes each call and
  preserves the previous geometry and page colour.

- Consolidated both XSIM packages into jrm-xsim 1.0. Install the main style
  and four template modules. Replace jrm-xsim-open with jrm-xsim and
  jrm-xsim-tcolorbox with jrm-xsim using `template=boxed`. Preload XSIM
  with `use-files` for verbatim bodies. The manual includes the migration table.
- Added independent template selection, per-body overrides, native
  tcolorbox options and a mixed Haskell example.

- Added jrm-xsim-tcolorbox 0.2 with boxed, theorem and paragraph templates,
  class-aware numbering and separate exercise and solution colours.

- Added a standalone reference manual for each package and a documentation download in CI.

- Added opt-in first-paragraph indentation to jrm-xsim-open 0.7 and
  restored spaces in Portuguese page references.
- Expanded the exercise sheet with verbatim Haskell listings, deferred
  solutions and nested lists. CI builds it with all three engines.

- Fixed nested box widths in XSIM exercises and solutions, including
  per-solution margin overrides and matching opening and closing rule anchors.
- Adopted the LaTeX Project Public License 1.3c or later.
- Moved packages to `tex/` and renamed the demonstration documents in
  `examples/`. Run latexmk from the repository root to use the local packages.
- Added a short guide and regression tests for GHCi indentation, minted
  options and exercise numbering.
- Updated jrm-xsim-open from 0.2 to 0.6 with TikZ headings, scoped and
  global defaults, and separate appearance options for exercises and solutions.
