#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

for tool in lualatex pdflatex xelatex latexmk latexminted; do
  command -v "$tool"
done
lualatex --version
for file in minted.sty xsim.sty tcolorbox.sty; do
  kpsewhich "$file"
done

mkdir -p build/ci
out=$(mktemp -d build/ci/run.XXXXXXXX)
# Docker creates this directory as root. The host runner collects the artifacts.
if [[ ${GITHUB_ACTIONS:-} == true ]]; then chmod 755 "$out"; fi
echo "Build directory: $out"
status=0
texlua "$(kpsewhich l3build.lua)" check || status=1

compile() {
  local engine=$1 source=$2 name dir
  name=$(basename "$source" .tex)
  dir="$out/$engine/$name"
  mkdir -p "$dir"
  echo "Building $source ($engine)"
  if ! latexmk "-$engine" -interaction=nonstopmode -halt-on-error \
      -outdir="$dir" "$source" > "$dir/latexmk.log" 2>&1; then
    tail -60 "$dir/latexmk.log"
    return 1
  fi
  [[ -s "$dir/$name.pdf" && -s "$dir/$name.log" ]] || return 1
  grep -Ei 'Overfull|Underfull|deprecated' "$dir/$name.log" || true
  if grep -Ei 'There were undefined (references|citations)|LaTeX Warning: (Reference|Citation).*undefined' "$dir/$name.log"; then
    return 1
  fi
}

for source in examples/*.tex doc/*.tex; do
  case "$source" in
    examples/jrm-setfonts-*) engines=(lualatex xelatex) ;;
    examples/jrm-diagrams-*|examples/jrm-tables-*|examples/jrm-handouts-*|examples/jrm-listings-*) engines=(lualatex pdf xelatex) ;;
    examples/jrm-mintedbox-*|examples/jrm-linkedlist-*|examples/jrm-trainlist-*) engines=(lualatex pdf xelatex) ;;
    examples/jrm-fcsection-*|examples/jrm-abstract-*|examples/jrm-xsim-*|examples/jrm-titlepage-*) engines=(pdf lualatex xelatex) ;;
    *) engines=(lualatex) ;;
  esac
  for engine in "${engines[@]}"; do
    compile "$engine" "$source" || status=1
  done
done

if command -v chktex >/dev/null; then
  chktex -q tex/*.sty tex/*.code.tex examples/*.tex doc/*.tex || echo "Review ChkTeX diagnostics above."
else
  echo "ChkTeX unavailable, skipping advisory lint."
fi
exit "$status"
