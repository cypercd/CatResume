#!/usr/bin/env bash
# Build resumes with XeLaTeX. Usage:
#   ./build.sh          # build both
#   ./build.sh zh       # Chinese only (zh_CN/resume.pdf)
#   ./build.sh en       # English only (en/resume.pdf)
#   ./build.sh clean    # remove intermediates (keep PDFs)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

XELATEX="xelatex -interaction=nonstopmode -halt-on-error"

# TeX Live on Windows uses ';' as path separator; Unix uses ':'
case "$(uname -s)" in
  MINGW*|MSYS*|CYGWIN*) SEP=';' ;;
  *)                    SEP=':' ;;
esac

build() {
  local dir="$1"
  (
    cd "$ROOT/$dir"
    # Use relative ../template so Windows TeX Live accepts the path
    # (MSYS /c/... paths are not understood by kpathsea).
    export TEXINPUTS=".${SEP}../template//${SEP}"
    $XELATEX ./resume.tex >/dev/null
    $XELATEX ./resume.tex | tail -2
  )
}

clean() {
  rm -f zh_CN/*.{aux,log,out,toc,synctex.gz,bbl,blg,fls,fdb_latexmk,xdv} \
        en/*.{aux,log,out,toc,synctex.gz,bbl,blg,fls,fdb_latexmk,xdv} \
        ./*.{aux,log,out,toc,synctex.gz} 2>/dev/null || true
}

case "${1:-all}" in
  zh)    build zh_CN ;;
  en)    build en ;;
  all)   build zh_CN; build en ;;
  clean) clean ;;
  *)     echo "usage: $0 [zh|en|all|clean]" >&2; exit 1 ;;
esac
