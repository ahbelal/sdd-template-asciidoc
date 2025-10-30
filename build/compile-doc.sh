#!/bin/bash

# Get the absolute path of the script's directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

asciidoctor \
    "$SCRIPT_DIR/../index.adoc" \
    -r asciidoctor-diagram \
    -o "$SCRIPT_DIR/../index.html"

DEBUG=1 asciidoctor-pdf \
    --trace \
    "$SCRIPT_DIR/../index.adoc" \
    -a pdf-themesdir="$SCRIPT_DIR/../themes" \
    -a pdf-fontsdir="$SCRIPT_DIR/../fonts" \
    -a pdf-theme=custom-theme.yml \
    -r asciidoctor-diagram \
    -r "$SCRIPT_DIR/../code/custom-title-page.rb" \
    -r "$SCRIPT_DIR/../code/custom-header-footer.rb" \
    -r "$SCRIPT_DIR/../code/custom-heading.rb" \
    -r "$SCRIPT_DIR/../code/list-of-objects.rb" \
    -o "$SCRIPT_DIR/../index.pdf"
