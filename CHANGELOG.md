# Changelog

## Unreleased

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
