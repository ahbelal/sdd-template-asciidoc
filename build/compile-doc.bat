ruby .\code\list-generator.rb
asciidoctor -r asciidoctor-diagram 'index.adoc'
asciidoctor-pdf 'index.adoc'