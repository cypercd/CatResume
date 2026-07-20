# Resume build. Requires XeLaTeX (TeX Live).
# Shared class/sty live in template/; language sources in zh_CN/ and en/.
#
# On Windows TeX Live the TEXINPUTS separator is ';'; on Unix it is ':'.
# Prefer ./build.sh on Windows Git Bash if make is unavailable.

ROOT := $(CURDIR)
XELATEX = xelatex -interaction=nonstopmode -halt-on-error

# Relative ../template so Windows TeX Live accepts the path
ifeq ($(OS),Windows_NT)
  TEXENV = TEXINPUTS=.;../template//;
else
  TEXENV = TEXINPUTS=.:../template//:
endif

all: zh en

zh: zh_CN/resume.pdf

en: en/resume.pdf

zh_CN/resume.pdf: zh_CN/resume.tex template/resume.cls template/zh_CN-Adobefonts_external.sty template/linespacing_fix.sty
	cd zh_CN && $(TEXENV) $(XELATEX) ./resume.tex && $(TEXENV) $(XELATEX) ./resume.tex

en/resume.pdf: en/resume.tex template/resume.cls template/linespacing_fix.sty
	cd en && $(TEXENV) $(XELATEX) ./resume.tex && $(TEXENV) $(XELATEX) ./resume.tex

clean:
	rm -f zh_CN/*.aux zh_CN/*.log zh_CN/*.out zh_CN/*.toc zh_CN/*.synctex.gz \
	      en/*.aux en/*.log en/*.out en/*.toc en/*.synctex.gz

.PHONY: all zh en clean
