module = "jrm-bundle"
sourcefiledir = "tex"
sourcefiles = {"*.sty", "*.code.tex"}
installfiles = {"*.sty", "*.code.tex"}
docfiledir = "doc"
typesetfiles = {"jrm-diagrams.tex", "jrm-tables.tex", "jrm-handouts.tex", "jrm-listings.tex",
  "jrm-setfonts.tex", "jrm-fcsection.tex", "jrm-linkedlist.tex", "jrm-trainlist.tex", "jrm-abstract.tex", "jrm-titlepage.tex", "jrm-bundle.tex", "jrm-xsim.tex", "jrm-ghci.tex", "jrm-mintedbox.tex"}
docfiles = {"reference.inc"}
typesetexe = "lualatex"
checkengines = {"luatex"}
stdengine = "luatex"
checkopts = "-interaction=nonstopmode -halt-on-error"
