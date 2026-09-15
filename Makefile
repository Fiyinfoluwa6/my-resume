# Makefile for building favour-main.tex into a PDF using Docker + TeX Live.
# You do not need a local LaTeX install; only Docker is required.

# Full TeX Live image so packages like fontawesome5 and glyphtounicode resolve.
TEXLIVE_IMAGE ?= texlive/texlive:latest
TEX_SRC       ?= favour-main.tex
PDF_OUT       := $(TEX_SRC:.tex=.pdf)

# Run latexmk inside the container. latexmk handles the multiple pdflatex
# passes needed to resolve references and settle the layout.
DOCKER_RUN = docker run --rm -v "$(CURDIR):/work" -w /work $(TEXLIVE_IMAGE)

.PHONY: pdf clean help

## pdf: build the resume PDF via the TeX Live Docker image
pdf:
	$(DOCKER_RUN) latexmk -pdf -interaction=nonstopmode -halt-on-error $(TEX_SRC)

## clean: remove LaTeX build artifacts (keeps the PDF)
clean:
	$(DOCKER_RUN) latexmk -c $(TEX_SRC)
	rm -f *.aux *.log *.out *.fls *.fdb_latexmk *.synctex.gz

## help: list available targets
help:
	@grep -E '^## ' $(MAKEFILE_LIST) | sed 's/## //'
