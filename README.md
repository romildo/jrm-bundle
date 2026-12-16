# jrm-bundle

Fourteen LaTeX packages for teaching materials. Compile examples from the
repository root or copy the relevant files from [tex/](tex/) beside your
document. For `jrm-xsim`, include the main `.sty` file and all four
`jrm-xsim-*.code.tex` files. For `jrm-lista`, copy those five files and
`jrm-lista.sty`.

| Package | Use it for | Example |
| --- | --- | --- |
| [jrm-diagrams](tex/jrm-diagrams.sty) | Automata, parsing and callouts | [Parsing](examples/jrm-diagrams-parsing.tex) · [Overlays](examples/jrm-diagrams-overlays.tex) |
| [jrm-handouts](tex/jrm-handouts.sty) | Tasks, hints and printed URLs | [Exercises](examples/jrm-handouts-tasks.tex) |
| [jrm-lista](tex/jrm-lista.sty) | Brazilian Portuguese C worksheets with optional answer keys | [Worksheet](examples/jrm-lista.tex) |
| [jrm-listings](tex/jrm-listings.sty) | Source code and sample runs | [Haskell](examples/jrm-listings-program.tex) |
| [jrm-tables](tex/jrm-tables.sty) | Lists and minipages in cells | [Test cases](examples/jrm-tables-columns.tex) |
| [jrm-setfonts](tex/jrm-setfonts.sty) | Unicode text, code and math font presets | [Catalogue](examples/jrm-setfonts-catalogue.tex) · [Custom preset](examples/jrm-setfonts-custom.tex) |
| [jrm-fcsection](tex/jrm-fcsection.sty) | Chapter banners and section labels | [Book](examples/jrm-fcsection-book.tex) · [Article](examples/jrm-fcsection-article.tex) |
| [jrm-linkedlist](tex/jrm-linkedlist.sty) | Values, pointers and the null link | [Successive tails](examples/jrm-linkedlist-tails.tex) |
| [jrm-trainlist](tex/jrm-trainlist.sty) | Haskell list patterns as trains | [Counting wagons](examples/jrm-trainlist-patterns.tex) |
| [jrm-abstract](tex/jrm-abstract.sty) | Abstracts in books with language-aware headings | [Portuguese and English](examples/jrm-abstract-bilingual.tex) |
| [jrm-titlepage](tex/jrm-titlepage.sty) | Book and course covers with an optional logo | [Portuguese book](examples/jrm-titlepage-book.tex) |
| [jrm-xsim](tex/jrm-xsim.sty) | Exercises, solutions and page references | [Open](examples/jrm-xsim-open.tex) · [Boxed](examples/jrm-xsim-boxed.tex) · [Mixed layouts](examples/jrm-xsim-mixed.tex) |
| [jrm-mintedbox](tex/jrm-mintedbox.sty) | Reusable syntax-highlighted code boxes for each language | [Haskell, C and TeX](examples/jrm-mintedbox-languages.tex) |
| [jrm-ghci](tex/jrm-ghci.sty) | Typesetting interactive Haskell transcripts with styled prompts | [GHCi sessions](examples/jrm-ghci-basic.tex) |

## Reference manuals

Start with the [introductory guide](doc/jrm-bundle.tex) for a working example
of each package. The versioned manuals cover the bundle's public interfaces,
initial values, option precedence and troubleshooting.

| Manual source | What to look up |
| --- | --- |
| [jrm-diagrams 1.0](doc/jrm-diagrams.tex) | TikZ styles, Forest trees and Beamer overlays |
| [jrm-handouts 1.0](doc/jrm-handouts.tex) | Task boxes, labels, hints and optional hyperlinks |
| [jrm-listings 1.0](doc/jrm-listings.tex) | Source files, output boxes and LaTeX escapes |
| [jrm-tables 1.0](doc/jrm-tables.tex) | Column widths, alignment and list spacing |
| [jrm-setfonts 0.8](doc/jrm-setfonts.tex) | Built-in families, options, missing fonts and previews |
| [jrm-fcsection 0.2](doc/jrm-fcsection.tex) | Numbered and starred headings, margin labels, styles and spacing |
| [jrm-linkedlist 1.1](doc/jrm-linkedlist.tex) | Node labels, grouped values and empty lists |
| [jrm-trainlist 1.1](doc/jrm-trainlist.tex) | Wagon counts, shifts, scaling and colours |
| [jrm-abstract 0.3](doc/jrm-abstract.tex) | Class compatibility, layout and translated headings |
| [jrm-titlepage 0.2](doc/jrm-titlepage.tex) | Cover text, logo, palette and page layout |
| [jrm-xsim 1.0](doc/jrm-xsim.tex) | Choosing templates, migrating documents, numbering, margins, colours and deferred answers |
| [jrm-mintedbox 1.2](doc/jrm-mintedbox.tex) | Generated block, file and inline commands, inherited options and box styling |
| [jrm-ghci 1.2](doc/jrm-ghci.tex) | Prompts, continuation lines, delimiters, colour scope and transcript defaults |

Download the **manuals** artifact from a successful [LaTeX checks run](https://github.com/romildo/jrm-bundle/actions/workflows/ci.yml)
for the fourteen PDFs. To build them locally, run `l3build doc` from the repository
root. For one manual, run `latexmk -lualatex doc/jrm-ghci.tex`, substituting
the filename you want. Keep [reference.inc](doc/reference.inc) alongside
the manual sources. It supplies the shared page layout and build notes.

## Moving from jrmmisc

Replace `\usepackage{jrmmisc}` with the packages your document uses.
For example, a worksheet with hints and a table of test cases needs only
`\usepackage{jrm-handouts,jrm-tables}`. The last page of the guide shows all four together.

- **jrm-tables** keeps `P` and `i`. Change the former minipage column from
  `m` to `M`. Standard `array` tables retain their vertically centred `m`.
- **jrm-handouts** provides `taskstyle`, `tips`, `\numex` and `\hrefp`.
  Load hyperref for clickable text. The URL footnote also works without it.
- **jrm-diagrams** keeps the automata, parser and Forest styles. Select
  `[jrm diagram]` on pictures that relied on the old 15 pt node distance.
- **jrm-listings** pairs `lst` or `\lstinput` with `runexample`.
  Use `lstexample` for unboxed text. The task and listing styles set
  `parbox=false` locally. Add it explicitly to other boxes that need it.

## Compare font presets

Use LuaLaTeX or XeLaTeX. Load `jrm-setfonts` and select a built-in
preset as a package option, or define your own in the preamble.

```latex
\usepackage{jrm-setfonts}
\definefontpreset{lecture}{
  main=Latin Modern Roman, sans=Latin Modern Sans,
  mono=Latin Modern Mono, mono-options={Scale=0.95},
  math=Latin Modern Math
}
\setfontpreset{lecture}
```

Put `\showallfontpresets` in the document to compare the available
families. Missing fonts leave their roles unchanged. The catalogue lists
unavailable families for each preview. No font files are bundled.

## Style chapters and sections

Add these lines to the preamble. Use the usual chapter and section
commands, including starred forms. Run latexmk for the repeated passes
needed to position chapter banners.

```latex
\usepackage{jrm-fcsection}
\fcsectionsetup{verticalrulewidth=3pt,ruleaddition=1pt}
\fcsectionapply
```

Use `\fcsectionsetup{labelinmargin}` to move section numbers into the
left margin. For documents using the original `fcsection`, only the
package name changes.

## Teach list decomposition

Load either diagram package independently or use both with
`\usepackage{jrm-linkedlist,jrm-trainlist}`. The labels are in Portuguese.
The first command creates its own picture. The second goes inside a TikZ
picture, with a vertical shift and a wagon count.

```latex
\drawLinkedList{2,3,5}

\begin{tikzpicture}[scale=.65,transform shape]
  \DrawTrainList{0cm}{3}
\end{tikzpicture}
```

For this list, the Haskell pattern `(x:xs)` binds `x` to 2 and `xs` to
`[3,5]`. Use `\drawLinkedList{}` and `\DrawTrainList{0cm}{0}` for the
empty case.

## Add an abstract to a book

Load `\usepackage{jrm-abstract}` and put the abstract in the front matter.

```latex
\begin{abstract}
This book introduces functional programming in Haskell.
\end{abstract}
```

The package supplies the environment only when missing. It reads
`\abstractname` at each use, so Babel can switch between languages.

## Make a book cover

Load `jrm-titlepage` in the preamble and place the command after
`\begin{document}`.

```latex
\jrmtitlepage[title={Functional Programming},subtitle={Haskell in practice},
             author={Ana Silva},course={Computer Science},
             namecolor=white!75!cyan,date={}]
```

## Choose an exercise style

Use `\usepackage{jrm-xsim}` for the default `open` layout. This replaces
`jrm-xsim-open`. For documents using `jrm-xsim-tcolorbox`, switch to
`\usepackage[template=boxed]{jrm-xsim}`. Preload XSIM with `use-files`
if you include verbatim code.

Choose a layout for both roles with `template` or set them independently.

```latex
\jrmxsimsetup{exercise-template=boxed,solution-template=paragraph}
\begin{exercise}[appearance={template=open}]
Explain the evaluation trace.
\end{exercise}
```

Use `open` for rules and markers or `theorem` for a standalone heading
when an inner code box needs to split across pages. The `boxed` frame
can split around ordinary text, but a nested box stays together.
The `paragraph` layout uses the document class's paragraph heading.

## Prepare a Brazilian Portuguese worksheet

Use [jrm-lista.tex](examples/jrm-lista.tex) with the article class and
LaTeX 2022-06 or later. The package sets the A4 layout, loads Brazilian
Portuguese and uses the open jrm-xsim template. Set the footer with
`\setjrmcourse` and `\setjrmdocumentlabel`. The `listanote` box accepts
paragraphs or an ordinary `itemize` list. Use `tip` for hints, `\cinline|...|`
for C expressions, `ccode` for C blocks and `runexample` for console output.
The optional argument to `ccode` takes minted options. For `runexample`
it takes tcolorbox options such as `title={Teste 1}`.

The student version omits answers and links to them. To include them, set
`\toggletrue{showsolutions}` in the preamble and put `\printlistsolutions`
after the final solution. The example uses a command-line flag for this.
With minted 3 and latexminted on PATH, run from the repository root
under restricted shell escape.

```sh
latexmk -lualatex examples/jrm-lista.tex
latexmk -lualatex -jobname=answers -usepretex='\def\JRMIncludeSolutions{}' examples/jrm-lista.tex
```

For pdfLaTeX add `-8bit` to the engine command to preserve UTF-8 in
XSIM verbatim files. Source Serif, Source Sans, Bera Mono and STIX Two
are optional. Missing fonts can change line and page breaks.

## Write an exercise sheet

Save this as `example.tex` and run `latexmk -lualatex example.tex`.
Let latexmk finish all passes so the solution page references resolve.

```latex
\documentclass{article}
\usepackage{jrm-xsim}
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

The open body inset defaults to the sum of `marker-width`, `marker-gap` and
`content-indent`. Set `appearance={left-margin=2em}` on an exercise or
solution to override it. Nested boxes use the remaining `\linewidth` and
keep the outer right edge. Leave their width at its default for this behavior.

### First paragraphs and verbatim code

In the open layout the first paragraph starts flush with the body. To follow the
usual Brazilian Portuguese convention, use the preamble below. The first
paragraph takes the document's `\parindent`. Set it to a nonzero length
if your class uses zero. An explicit `\noindent` still works.

~~~latex
\usepackage[use-files]{xsim}
\usepackage{listings}
\usepackage{minted}
\usepackage[indent-first=true]{jrm-xsim}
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
The XSIM package requests LaTeX2e 2022-06-01 or newer. The font, heading, title page and linked list packages require LaTeX2e 2020-10-01 or newer. The remaining packages
declare no minimum release date. Earlier distributions have not been verified.

- **Diagrams** use TikZ and Forest. The overlay example uses Beamer.
- **Tables** use array and enumitem.
- **Handouts** use xcolor, url and tcolorbox. The example adds hyperref.
- **Source and output** use iftex, listings, minted 3 and tcolorbox. See the helper requirements below.
- **Font presets** use iftex, fontspec and unicode-math. The examples use geometry and Latin Modern.
- **Headings** require titlesec with its explicit option, TikZ, tikzpagenodes, xcolor and graphicx. The examples also use Latin Modern, Babel, blindtext, jrm-abstract and hyperref.
- **List diagrams** require TikZ. The train example also uses geometry.
- **Abstracts** use only LaTeX. The bilingual example requires English and Brazilian Portuguese Babel support.
- **Title pages** use geometry, graphicx, xcolor and pgfkeys. The example logo comes from mwe.
- **XSIM exercises** require XSIM, xcolor, needspace, TikZ, tcolorbox and,
  outside KOMA-Script classes, scrextend. Examples also use English and Brazilian Portuguese Babel
  support, geometry, microtype, amsmath, lipsum, tcolorbox, listings and minted 3.
- **Code and transcripts** use xcolor, PGF, tcolorbox and minted 3.
  Install the `latexminted` helper and its Python dependencies, including
  Pygments. Keep TeX Live's default restricted shell escape enabled.
  The GHCi example also uses Latin Modern.

```sh
latexmk -lualatex examples/jrm-diagrams-parsing.tex
latexmk -lualatex examples/jrm-handouts-tasks.tex
latexmk -lualatex examples/jrm-listings-program.tex
latexmk -lualatex examples/jrm-tables-columns.tex
latexmk -lualatex examples/jrm-setfonts-catalogue.tex
latexmk -xelatex examples/jrm-setfonts-custom.tex
latexmk -lualatex examples/jrm-fcsection-book.tex
latexmk -lualatex examples/jrm-fcsection-article.tex
latexmk -lualatex examples/jrm-linkedlist-tails.tex
latexmk -lualatex examples/jrm-trainlist-patterns.tex
latexmk -lualatex examples/jrm-abstract-bilingual.tex
latexmk -lualatex examples/jrm-titlepage-book.tex
latexmk -pdf examples/jrm-xsim-open.tex
latexmk -pdf examples/jrm-xsim-boxed.tex
latexmk -lualatex examples/jrm-xsim-mixed.tex
latexmk -lualatex examples/jrm-mintedbox-languages.tex
latexmk -lualatex examples/jrm-ghci-basic.tex
```

For cross-engine checks, also run `latexmk -pdf examples/jrm-mintedbox-languages.tex` and
`latexmk -xelatex examples/jrm-mintedbox-languages.tex`. See [AGENTS.md](AGENTS.md) for
validation steps and troubleshooting.

## Development

To add a layout, create `tex/jrm-xsim-<name>.code.tex` following the
[theorem module](tex/jrm-xsim-theorem.code.tex). Add its name to the
module list in `jrm-xsim.sty`. Registration supplies all three template
selectors. Keep numbering, translations and shared settings in the main file.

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
