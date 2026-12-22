#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for pass in 1 2; do
  pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode -output-directory="$tmp" -jobname=CV main.tex
done
cp "$tmp/CV.pdf" ../CV.pdf
