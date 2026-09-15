# Dockerfile for building the resume PDF.
# Uses a full TeX Live image so all required packages resolve, including
# fontawesome5 and glyphtounicode.
FROM texlive/texlive:latest

WORKDIR /work

# Copy the LaTeX source into the image.
COPY favour-main.tex ./

# Build the PDF. latexmk runs pdflatex as many times as needed to settle
# references and layout.
RUN latexmk -pdf -interaction=nonstopmode -halt-on-error favour-main.tex

# The resulting favour-main.pdf lives in /work. To extract it:
#   docker build -t resume-build .
#   docker create --name resume-tmp resume-build
#   docker cp resume-tmp:/work/favour-main.pdf ./favour-main.pdf
#   docker rm resume-tmp
