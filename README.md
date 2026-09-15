# Favour Oyelami — Résumé

Source for my résumé, written in LaTeX (`favour-main.tex`) using the
Jake Gutierrez / sb2nov resume template.

The document compiles with `pdflatex` (it uses pdfTeX-specific
`\pdfgentounicode`) and depends on a few packages that a minimal TeX
install may be missing, most notably `fontawesome5` and `glyphtounicode`.
For that reason every build path below uses a **full TeX Live**
distribution so compilation succeeds with no missing-package errors.

## Build the PDF locally (Docker)

You do not need a local LaTeX toolchain — only Docker.

Using the Makefile (recommended):

```bash
make pdf
```

This runs `latexmk -pdf` inside the `texlive/texlive:latest` image and
produces `favour-main.pdf` in the repo root. `latexmk` automatically runs
`pdflatex` as many times as needed to resolve references and settle the
layout.

Clean up build artifacts (keeps the PDF):

```bash
make clean
```

### Alternative: build via the Dockerfile

```bash
docker build -t resume-build .
docker create --name resume-tmp resume-build
docker cp resume-tmp:/work/favour-main.pdf ./favour-main.pdf
docker rm resume-tmp
```

### Alternative: one-off docker run without the Makefile

```bash
docker run --rm -v "$PWD:/work" -w /work texlive/texlive:latest \
  latexmk -pdf -interaction=nonstopmode -halt-on-error favour-main.tex
```

## Continuous Integration

The GitHub Actions workflow at
[`.github/workflows/build-resume.yml`](.github/workflows/build-resume.yml)
compiles `favour-main.tex` on every push and pull request that touches the
source (and can be run manually via **Run workflow**). It uses
`xu-cheng/latex-action`, which builds on a full TeX Live image so all
required packages are available.

To download the rendered PDF:

1. Open the **Actions** tab on GitHub.
2. Select the most recent **Build Resume PDF** run.
3. Download the **`favour-resume-pdf`** artifact from the run summary.

## Generated files

Build artifacts (`*.aux`, `*.log`, `*.pdf`, etc.) are git-ignored — see
[`.gitignore`](.gitignore). Rebuild them any time with `make pdf`.
