# jrm-bundle

Three independent LaTeX packages for teaching materials. Pick the package you
need and put its `.sty` file beside your document, or compile one of the
examples from the repository root.

| Package | Use it for | Example |
| --- | --- | --- |
| [jrm-xsim-open](jrm-xsim-open.sty) | Exercises with open rules, numbered solutions and page references | [Exercise sheet](jrm-xsim-open-test.tex) |
| [jrm-mintedbox](jrm-mintedbox.sty) | Reusable syntax-highlighted code boxes for each language | [Haskell, C and TeX](test-mintedbox.tex) |
| [jrm-ghci](jrm-ghci.sty) | Typesetting interactive Haskell transcripts with styled prompts | [GHCi sessions](test-jrm-ghci.tex) |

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

## Typeset code

Load `jrm-mintedbox` and put `\DeclareMintedBox{haskell}` in the preamble.
The declaration creates a `haskellcode` environment for the document body.

```latex
\begin{haskellcode}[linenos=true]
double x = x + x
\end{haskellcode}
```

For an interactive transcript, load `jrm-ghci` and use its `ghci`
environment. The [transcript example](test-jrm-ghci.tex) shows prompt
commands and indentation.

## Build the examples

The reference environment is TeX Live 2026 with LuaLaTeX and latexmk.
The packages declare LaTeX2e without a minimum release date. Earlier
distributions have not been verified.

- **Exercises** require XSIM, xcolor, needspace, TikZ and, outside KOMA-Script
  classes, scrextend. The book example also uses Brazilian Portuguese Babel
  support, geometry, microtype, amsmath, lipsum and tcolorbox.
- **Code and transcripts** use xcolor, PGF, tcolorbox and minted 3.
  Install the `latexminted` helper and its Python dependencies, including
  Pygments. Keep TeX Live's default restricted shell escape enabled.
  The GHCi example also uses Latin Modern.

```sh
latexmk -pdf jrm-xsim-open-test.tex
latexmk -lualatex test-mintedbox.tex
latexmk -lualatex test-jrm-ghci.tex
```

For cross-engine checks, also run `latexmk -pdf test-mintedbox.tex` and
`latexmk -xelatex test-mintedbox.tex`. See [AGENTS.md](AGENTS.md) for
validation steps and troubleshooting.

## License

Copyright © 2026 José Romildo Malaquias and contributors.

You may distribute or modify jrm-bundle under the
[LaTeX Project Public License](LICENSE), version 1.3c or any later version.
The work has LPPL maintenance status `maintained`. The current maintainer
is [José Romildo Malaquias](https://github.com/romildo).
The work consists of the tracked project files in this repository and the
documentation and examples generated from them.
