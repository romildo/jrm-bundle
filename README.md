# jrm-bundle

Four LaTeX packages for teaching materials. Pick the package you
need and put its `.sty` file from [tex/](tex/) beside your document, or compile one of the
examples from the repository root.

| Package | Use it for | Example |
| --- | --- | --- |
| [jrm-xsim-open](tex/jrm-xsim-open.sty) | Exercises with open rules, numbered solutions and page references | [Exercise sheet](examples/jrm-xsim-open-themes.tex) |
| [jrm-xsim-tcolorbox](tex/jrm-xsim-tcolorbox.sty) | Boxed exercises with theorem and run-in alternatives | [Bilingual templates](examples/jrm-xsim-tcolorbox-templates.tex) |
| [jrm-mintedbox](tex/jrm-mintedbox.sty) | Reusable syntax-highlighted code boxes for each language | [Haskell, C and TeX](examples/jrm-mintedbox-languages.tex) |
| [jrm-ghci](tex/jrm-ghci.sty) | Typesetting interactive Haskell transcripts with styled prompts | [GHCi sessions](examples/jrm-ghci-basic.tex) |

## Reference manuals

Start with the [introductory guide](doc/jrm-bundle.tex) for a working example
of each package. The versioned manuals cover the bundle's public interfaces,
initial values, option precedence and troubleshooting.

| Manual source | What to look up |
| --- | --- |
| [jrm-xsim-open 0.7](doc/jrm-xsim-open.tex) | Numbering, local overrides, margin calculations, palette values and deferred solutions |
| [jrm-xsim-tcolorbox 0.2](doc/jrm-xsim-tcolorbox.tex) | Templates, nested boxes, colours and deferred answers |
| [jrm-mintedbox 1.2](doc/jrm-mintedbox.tex) | Generated block, file and inline commands, inherited options and box styling |
| [jrm-ghci 1.2](doc/jrm-ghci.tex) | Prompts, continuation lines, delimiters, colour scope and transcript defaults |

Download the **manuals** artifact from a successful [LaTeX checks run](https://github.com/romildo/jrm-bundle/actions/workflows/ci.yml)
for the five PDFs. To build them locally, run `l3build doc` from the repository
root. For one manual, run `latexmk -lualatex doc/jrm-ghci.tex`, substituting
the filename you want. Keep [reference.inc](doc/reference.inc) alongside
the manual sources. It supplies the shared page layout and build notes.

## Choose an exercise style

Load one XSIM style per document. Both offer `\jrmxsimsetup`, a starred
global variant, `\jrmxsimsetnumbering` and per-body `appearance` overrides.

- Choose `jrm-xsim-open` for open rules and markers. This leaves boxes
  inside the body free to split across pages.
- Choose `jrm-xsim-tcolorbox` for shaded headings and framed bodies.
  The default `boxstyle` can span pages. For a long inner box switch the
  outer exercise to `thmstyle`. The `parstyle` template uses a paragraph
  heading. You can style exercises and solutions separately.

## Write an exercise sheet

Save this as `example.tex` and run `latexmk -lualatex example.tex`.
Let latexmk finish all passes so the solution page references resolve.

```latex
\documentclass{article}
\usepackage{jrm-xsim-open}
\jrmxsimsetnumbering{section}
\jrmxsimsetup*{title-rule-thickness=0.8pt}
\begin{document}
\section{Arithmetic}
\begin{exercise}[appearance={theme=gray,marker-height=1em}]
What is twice seven?
\end{exercise}
\begin{solution}[appearance={theme=blue}]
Fourteen.
\end{solution}
\printsolutions
\end{document}
```

- Set numbering in the preamble with `within=section` as a package option
  or with `\jrmxsimsetnumbering{section}`. The default `auto` uses chapters
  when available. Use `none` to leave XSIM's numbering alone.
- Use `\jrmxsimsetup{theme=warm}` inside a group for a temporary change.
  The starred form sets global defaults. Available themes are `default`,
  `gray`, `blue` and `warm`.
- Set `appearance` separately on an exercise and its solution. Keep the
  braces around a list of keys so XSIM treats it as one value.

The body inset defaults to the sum of `marker-width`, `marker-gap` and
`content-indent`. Set `appearance={left-margin=2em}` on an exercise or
solution to override it. Nested boxes use the remaining `\linewidth` and
keep the outer right edge. Leave their width at its default for this behavior.

### First paragraphs and verbatim code

By default the first paragraph starts flush with the body. To follow the
usual Brazilian Portuguese convention, use the preamble below. The first
paragraph takes the document's `\parindent`. Set it to a nonzero length
if your class uses zero. An explicit `\noindent` still works.

~~~latex
\usepackage[use-files]{xsim}
\usepackage{listings}
\usepackage{minted}
\usepackage[indent-first=true]{jrm-xsim-open}
~~~

Use `\jrmxsimsetup{indent-first=true}` for a group or
`appearance={indent-first=false}` for one exercise or solution.
The setting controls prose independently of the body margin and marker.

XSIM normally captures bodies as macro arguments. For verbatim environments
such as `lstlisting` and `minted`, load XSIM with `use-files` before
loading the style. This preserves line endings and special characters in
separate body files, including for deferred solutions. Put each closing
environment command on its own line. Documents without verbatim material
can omit the first three packages above.

## Typeset code

Load `jrm-mintedbox` and put `\DeclareMintedBox{haskell}` in the preamble.
The declaration creates a `haskellcode` environment for the document body.

```latex
\begin{haskellcode}[linenos=true]
double x = x + x
\end{haskellcode}
```

For an interactive transcript, load `jrm-ghci` and use its `ghci`
environment. The [transcript example](examples/jrm-ghci-basic.tex) shows prompt
commands and indentation.

## Build the examples

The reference environment is TeX Live 2026 with LuaLaTeX and latexmk.
The boxed style requests LaTeX2e 2022-06-01 or newer. The other packages
declare no minimum release date. Earlier distributions have not been verified.

- **Boxed exercises** require XSIM, xcolor and tcolorbox. The example uses
  Babel with English and Brazilian Portuguese, geometry and lipsum.
- **Open exercises** require XSIM, xcolor, needspace, TikZ and, outside KOMA-Script
  classes, scrextend. The book example also uses Brazilian Portuguese Babel
  support, geometry, microtype, amsmath, lipsum, tcolorbox, listings and minted 3.
- **Code and transcripts** use xcolor, PGF, tcolorbox and minted 3.
  Install the `latexminted` helper and its Python dependencies, including
  Pygments. Keep TeX Live's default restricted shell escape enabled.
  The GHCi example also uses Latin Modern.

```sh
latexmk -pdf examples/jrm-xsim-open-themes.tex
latexmk -pdf examples/jrm-xsim-tcolorbox-templates.tex
latexmk -lualatex examples/jrm-mintedbox-languages.tex
latexmk -lualatex examples/jrm-ghci-basic.tex
```

For cross-engine checks, also run `latexmk -pdf examples/jrm-mintedbox-languages.tex` and
`latexmk -xelatex examples/jrm-mintedbox-languages.tex`. See [AGENTS.md](AGENTS.md) for
validation steps and troubleshooting.

## Development

Create short-lived branches from `main` and open pull requests against it.
Use Git tags for releases.

Run the commands above from the repository root. [latexmkrc](latexmkrc)
adds `tex/` to the TeX search path for these builds.
The [package guide](doc/jrm-bundle.tex) covers margin settings, listing options,
file inclusion and multiline prompts with rendered examples. Build it with
`latexmk -lualatex doc/jrm-bundle.tex`.

Use `examples/<package>-<feature>.tex` for standalone demonstrations.
Put regression inputs in `testfiles/<package>-<feature>.lvt` alongside their
expected `.tlg` output. Run `l3build check` with LuaLaTeX. If your system
launcher uses a different TeX Live release, use
`texlua "$(kpsewhich l3build.lua)" check` to select the active installation.

See the [changelog](CHANGELOG.md) for recent changes.

## Continuous integration

Run `./scripts/check.sh` from the repository root with TeX Live 2026,
latexmk and latexminted on your path. Each invocation builds the examples
and documentation in a fresh directory under `build/ci/`. The script also runs
the regression suite. Compilation failures, missing PDFs, unresolved
references and regression differences fail the check. Layout warnings and
ChkTeX diagnostics are advisory.

[LaTeX checks](.github/workflows/ci.yml) runs on every branch push and pull request,
on the first day of each month at 05:23 UTC and on manual dispatch.
New pushes cancel older push runs on the same branch. Pull requests have
separate runs that check the proposed merge and cancel superseded runs.
The pinned
TeX Live 2026 build and changed-line whitespace check determine success.
The latest TeX Live image provides an early warning of upstream changes.
Download PDFs, logs and any regression diffs from the workflow run for
14 days. To update the reference image, verify the release and review the
test results before replacing its digest in the workflow.

## License

Copyright © 2026 José Romildo Malaquias and contributors.

You may distribute or modify jrm-bundle under the
[LaTeX Project Public License](LICENSE), version 1.3c or any later version.
The work has LPPL maintenance status `maintained`. The current maintainer
is [José Romildo Malaquias](https://github.com/romildo).
The work consists of the tracked project files in this repository and the
documentation and examples generated from them.
