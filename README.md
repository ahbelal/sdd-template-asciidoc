# arc42-template-asciidoc

![banner](images/preface/banner.png)

[![standard-readme compliant](https://img.shields.io/badge/standard--readme-OK-green.svg?style=flat-square)](https://github.com/RichardLitt/standard-readme)
[![standard-readme compliant](https://img.shields.io/badge/readme%20style-standard-brightgreen.svg?style=flat-square)](https://github.com/RichardLitt/standard-readme)

### Short Description

> Standard asciidoc arc42 template document for Software/Firmware Description (SDD) Document

### Long Description

This customized arc42/IEEE Std 1016™-2009 hybrid template document aims to provide a standard template to be used as a base in all future projects. It uses [arc42](https://arc42.org/) template documents structure.  

NOTE: this template follows the [standard-readme](https://github.com/RichardLitt/standard-readme/blob/main/spec.md) specification.

## Table of Contents

- [arc42-template-asciidoc](#arc42-template-asciidoc)
    - [Short Description](#short-description)
    - [Long Description](#long-description)
  - [Table of Contents](#table-of-contents)
  - [Security](#security)
  - [Background](#background)
  - [Install](#install)
    - [Dependencies](#dependencies)
  - [Usage](#usage)
    - [Configuration](#configuration)
    - [Figures and Tables](#figures-and-tables)
    - [Diagrams](#diagrams)
  - [Deployment](#deployment)
  - [Maintainers](#maintainers)
  - [Contributing](#contributing)
  - [License](#license)

## Security

> CONFIDENTIAL

## Background

Documenting software/firmware architecture is necessary to communicate architectural decisions and designs to other stakeholders. Each software/firmware architect may come up with his own way of documentation to communicate his ideas. The problem with this approach is it promotes inconsistency, which can be suboptimal for readability. Hence, the need for a standard way to document software/firmware architecture was required. Enter [arc42](https://arc42.org/), a standard way to document software/firmware architecture as per the [iSAQB](https://www.isaqb.org/) terminology. 

Upon further investigation, the IEEE Std 1016™-2009 was found to be similar but clearer and more formal in its definition of document structure which aligns well with the needs of the team. Hence, this hybrid arc42/IEEE Std 1016™-2009 document was born.

> See also: [arc42](https://arc42.org/) template documents structure.  

## Install

Download the _.zip_ file and include it in your repository under _docs_ folder. It is preferred for the docs to live as a separate repository to avoid monolithic repos.

### Dependencies

- asciidoctor
- asciidoctor-pdf
- asciidoctor-diagram

## Usage

### Configuration

The document metadata (project name, document number, revision number, ... etc) can be set in the config/metadata.adoc file.

### Figures and Tables

NOTE: when adding a figure or a table, add an id attribute starting with `'Figure-'` or `'Table-'` respectively so it can be listed in the list of figure/tables. 

To insert tables, follow this template:

> adoc
> ```
> [id=Table-[table-title-here], options="header", stripes=odd, cols="^1,<1"]
> .[Table Caption Here]
> |===
> [table contents]
> |===
> ```

Similarly, to insert figures, follow this template:

> adoc
> ```
> [id=Figure-[figure-title-here], width=100%, align=center]
> .[Figure Caption Here]
> image::diagrams/engagement-flow-mode-search.svg[]
> ```

### Diagrams

To insert diagrams from diagram generative tools like plantuml or mermaid, follow this template:

> adoc
> ```
> [plantuml, id=Figure-[diagram-title-here], svg, role="figure", align="center"]
> .[Diagram Caption Here]
> ----
> include::../diagrams/[diagram-name].puml[]
> ----
> ```

## Deployment 

Once finished modifying document, execute the `compile-doc.ps1` (PowerShell)/`compile-doc.sh` (bash) located in the build folder. The scripts will generate two outputs in the main project folder: `index.pdf` and `index.html`.

## Maintainers

[@https://github.com/ahbelal](https://github.com/ahbelal)

## Contributing

See [the contributing file](contributing.md)!

PRs accepted.

Small note: If editing the README, please conform to the [standard-readme](https://github.com/RichardLitt/standard-readme) specification.

## License

*LICENSE © 2025 STIRA*