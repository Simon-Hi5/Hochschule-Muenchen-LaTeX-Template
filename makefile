# -------- Config --------
MAIN := Thesis-Template
TEX  := $(MAIN).tex

# Job name of the English build (the default language is set in config/metadata.tex)
EN_JOB := $(MAIN)-EN

LATEXMK := latexmk -pdf -synctex=1 -interaction=nonstopmode -file-line-error
ENGLISH := -jobname=$(EN_JOB) -usepretex='\def\ThesisLanguage{english}'

# -------- Targets --------
.PHONY: build pdf english watch lint clean distclean

# Build the PDF and remove auxiliary files afterwards
build:
	$(LATEXMK) $(TEX)
	$(MAKE) clean

# Build the PDF and keep auxiliary files (faster subsequent builds)
pdf:
	$(LATEXMK) $(TEX)

# Build an English version (Thesis-Template-EN.pdf) independent of config/metadata.tex
english:
	$(LATEXMK) $(ENGLISH) $(TEX)
	latexmk -c -jobname=$(EN_JOB) $(TEX)
	rm -f $(EN_JOB).synctex.gz

# Rebuild automatically whenever a file changes
watch:
	$(LATEXMK) -pvc -view=none $(TEX)

# Check all TeX files for typographic and other LaTeX issues
# (warnings 1 and 24 are disabled, as they are mostly false positives)
lint:
	chktex -q -n1 -n24 $(TEX) config/*.tex frontmatter/*.tex chapters/*.tex backmatter/*.tex

# Remove auxiliary files (the PDF and the SyncTeX file are kept)
clean:
	latexmk -c $(TEX)

# Remove auxiliary files, the PDF, and the SyncTeX file
distclean:
	latexmk -C $(TEX)
	rm -f $(MAIN).synctex.gz
