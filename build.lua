module = "jrm-bundle"
sourcefiledir = "tex"
sourcefiles = {"*.sty", "*.code.tex"}
installfiles = {"*.sty", "*.code.tex"}
docfiledir = "doc"
typesetfiles = {"jrm-*.tex"}
docfiles = {"reference.inc"}
typesetexe = "lualatex"
checkengines = {"luatex"}
stdengine = "luatex"
checkopts = "-interaction=nonstopmode -halt-on-error"
