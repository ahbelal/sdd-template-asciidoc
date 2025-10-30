# Get the absolute path of the script's directory
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# Generate HTML
asciidoctor `
    "$ScriptDir\..\index.adoc" `
    -r asciidoctor-diagram `
    -o "$ScriptDir\..\index.html"

# Generate PDF (with debug mode)
$env:DEBUG = "1"
asciidoctor-pdf `
    --trace `
    "$ScriptDir\..\index.adoc" `
    -a "pdf-themesdir=$ScriptDir\..\themes" `
    -a "pdf-fontsdir=$ScriptDir\..\fonts" `
    -a "pdf-theme=custom-theme.yml" `
    -r asciidoctor-diagram `
    -r "$ScriptDir\..\code\custom-title-page.rb" `
    -r "$ScriptDir\..\code\custom-header-footer.rb" `
    -r "$ScriptDir\..\code\custom-heading.rb" `
    -r "$ScriptDir\..\code\list-of-objects.rb" `
    -o "$ScriptDir\..\index.pdf"
