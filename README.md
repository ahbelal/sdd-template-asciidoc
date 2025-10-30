# arc42-template-asciidoc

![banner](images/preface/banner.png)

[![standard-readme compliant](https://img.shields.io/badge/standard--readme-OK-green.svg?style=flat-square)](https://github.com/RichardLitt/standard-readme)
[![standard-readme compliant](https://img.shields.io/badge/readme%20style-standard-brightgreen.svg?style=flat-square)](https://github.com/RichardLitt/standard-readme)

### Short Description
> Standard asciidoc arc42 template document for software/firmware architecture

### Long Description
This customized arc42 template document aims to provide a standard template to be used as a base in all future projects. It uses [arc42](https://arc42.org/) template documents strucutre.  

NOTE: this template follows the [standard-readme](https://github.com/RichardLitt/standard-readme/blob/main/spec.md) specification.
## Table of Contents

- [arc42-template-asciidoc](#arc42-template-asciidoc)
    - [Short Description](#short-description)
    - [Long Description](#long-description)
  - [Table of Contents](#table-of-contents)
  - [Security](#security)
  - [Background](#background)
  - [Install](#install)
  - [Usage](#usage)
  - [Maintainers](#maintainers)
  - [Contributing](#contributing)
  - [License](#license)

## Security

## Background
Documenting software/firmware architecture is necessary to communicate architectural decisions and designs to other stakeholders. Each software/firmware architect may come up with his own way of documentation to communicate his ideas. The problem with this approach is it promotes inconsistency, which can be suboptimal for readability. Hence, the need for a A standard way to document software/firmware architecture was reqruied. Enter [arc42](https://arc42.org/), a standard way to document software/firmware architecture as per the [iSAQB](https://www.isaqb.org/) teminology. It will be adapted for all STIRA future projects to ensure consistancy.

> See also: [arc42](https://arc42.org/) template documents strucutre.  

## Install
Download the _.zip file_ and include it in your repository under _docs_ folder.

## Usage
Modify the document as per the asciidoc syntax. Once finished, execute the `compile.bat` file to generate the list of figures and tables as well as generating the .pdf file in the root directory.

NOTE: when adding a figure or a table, add an id attribute starting with `'Figure-'` or `'Table-'` respectively so it can be listed in the list of figure/tables.

> E.g., 
> ```
> [id=Table-sakeholders]
> ```

## Maintainers

[@https://github.com/ahbelal](https://github.com/ahbelal)

## Contributing

See [the contributing file](contributing.md)!

PRs accepted.

Small note: If editing the README, please conform to the [standard-readme](https://github.com/RichardLitt/standard-readme) specification.

## License

LICENSE © 2023 SITRA
