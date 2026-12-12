% Shared presentation for the package manuals. Load after the package under test.
\usepackage[a4paper,margin=23mm,top=20mm,bottom=19mm,includefoot]{geometry}
\usepackage{lmodern,booktabs,tabularx,fancyhdr,fancyvrb}
\definecolor{refink}{HTML}{153956}
\definecolor{refaccent}{HTML}{00695C}
\usepackage[colorlinks,linkcolor=refink,urlcolor=refaccent]{hyperref}
\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt}
\setlength{\emergencystretch}{1em}
\renewcommand{\arraystretch}{1.23}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0.35pt}
\fancyfoot[L]{\small\sffamily\color{refink}\pkgname\quad / \quad\pkgversion}
\fancyfoot[R]{\small\sffamily JRM BUNDLE\quad\textbf{\thepage}}
\newcommand{\manual}[2]{\def\pkgname{#1}\def\pkgversion{#2}%
  \hypersetup{pdftitle={#1 reference manual},pdfauthor={jrm-bundle contributors}}}
\newcommand{\sheet}[1]{\clearpage
  \pdfbookmark[1]{#1}{sheet-\thepage}%
  {\sffamily\bfseries\color{refaccent}\pkgname\hfill REFERENCE\quad\pkgversion\par}
  {\color{refaccent}\hrule height 1pt}\vspace{8pt}
  {\LARGE\sffamily\bfseries\color{refink}#1\par}}
\newcommand{\topic}[1]{\par\medskip{\large\sffamily\bfseries\color{refink}#1\par}\nopagebreak}
\newcommand{\key}[1]{\texttt{\detokenize{#1}}}
\newcommand{\source}[1]{\vfill{\small\raggedright\color{refink}#1\par}}
\DefineVerbatimEnvironment{Code}{Verbatim}{fontsize=\small,frame=leftline,
  rulecolor=\color{refaccent},framesep=6pt,xleftmargin=8pt}
\newcommand{\installinfo}{Copy \texttt{tex/\pkgname.sty} beside your document.
Use a current LaTeX2e distribution. The package declares no minimum release
date. The reference build uses TeX Live 2026.}
\newcommand{\mintinfo}{\installinfo\ Use minted 3 with the
\texttt{latexminted} executable and its Python dependencies, including Pygments.
The standard TeX Live restricted shell escape setting is sufficient.
Run \texttt{latexmk -lualatex lesson.tex} from the document directory.}
\newcommand{\minthelp}{\topic{If highlighting fails}
Run \texttt{kpsewhich minted.sty} and \texttt{latexminted --version} in
the shell used by your editor. Check the first minted error in the log.
If the helper cannot run, inspect
\texttt{kpsewhich -var-value=shell\_escape\_commands} and verify that the
TeX distribution and helper agree. Rebuild in a fresh output directory
to distinguish a cached listing from a successful new highlight.}
