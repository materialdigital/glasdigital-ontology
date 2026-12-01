# Glass Ontology (GlasDigital Ontology)

[![Docs](https://img.shields.io/badge/docs-WIDOCO-blue)](https://materialdigital.github.io/glasdigital-ontology/)
[![Deploy](https://github.com/materialdigital/glasdigital-ontology/actions/workflows/workflow.yml/badge.svg)](https://github.com/materialdigital/glasdigital-ontology/actions/workflows/workflow.yml)
[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)
[![Based on PMDco](https://img.shields.io/badge/based%20on-PMDco-orange)](https://github.com/materialdigital/core-ontology)

A domain ontology for glass materials and glass-related processes, developed to support semantic data integration, standardization and interoperability in digital glass research. It is based on the [PMD Core Ontology (PMDco)](https://github.com/materialdigital/core-ontology) of the [Platform MaterialDigital](https://www.materialdigital.de/).

## Overview

| | |
|---|---|
| **Title** | Glass Ontology |
| **Prefix** | `glasso` |
| **Namespace** | `https://w3id.org/pmd/glass-ontology/` |
| **Term IRIs** | `https://w3id.org/pmd/glass-ontology/glasso_0000001`, … |
| **Documentation** | https://materialdigital.github.io/glasdigital-ontology/ |
| **Latest release** | [Releases](https://github.com/materialdigital/glasdigital-ontology/releases) |
| **Based on** | PMDco |
| **License** | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |

## Background

The Glass Ontology was originally developed in the **[GlasDigital](https://www.materialdigital.de/project/4)** project to provide an ontology-based digital infrastructure for data-driven glass development. It represents glass-related terminology, material properties, process parameters, manufacturing steps, analysis procedures and SciGlass-derived data in a semantic, interoperable form.

Within the **GlasAgent** project, the ontology is being extended to cover the full digital representation of glass development, including:

- relevant DIN and ISO standards
- raw materials and glass compositions
- industrial glass manufacturing processes
- analytical and testing methods
- computer simulation workflows
- recycling processes and the life cycle of prototypical glass products

A practical use case is the integration with the **SciGlass Next** platform, enabling structured search, data harmonization, metadata representation and, in future, software-agent-based workflows for glass design and optimization.

## Scope and content

The current release contains terms for:

- **Glass properties**: e.g. Abbe number, fictive temperature, liquidus temperature, microhardness, quality factor, molar volume
- **Processes**: e.g. crystal growth, nucleation, tempering, cutting, recycling, quality control
- **Analysis and testing processes**: e.g. dilatometry, calorimetry, viscometry methods, refractive index analysis, porosity analysis, RFDA

All terms are placed under the corresponding PMDco classes (e.g. *optical property*, *temperature*, *assay*) and linked with PMDco relations such as *characteristic of*, *has specified input* and *assay measures characteristic*.

<!-- TODO: add a figure of the main structure / an example pattern here -->

## Sources

The initial terminology and definitions were derived mainly from:

- the [SciGlass database](https://github.com/epam/SciGlass)
- the GlasDigital project
- robotic melting and analysis workflows of the Bundesanstalt für Materialforschung und -prüfung (BAM)
- PMD Core Ontology concepts

In GlasAgent, further terms are curated from DIN and ISO standards, accredited testing procedures, industrial manufacturing workflows, simulation methods, recycling processes and SciGlass Next use cases. Possible future alignments include [QUDT](https://qudt.org/) for units and [ChEBI](https://www.ebi.ac.uk/chebi/) for chemical species and glass compositions.

## Release files

| File | Content |
|---|---|
| [`glasso.owl`](glasso.owl) / [`glasso.ttl`](glasso.ttl) | Main release: glass terms merged with PMDco (same as *full*) |
| [`glasso-full.owl`](glasso-full.owl) / [`.ttl`](glasso-full.ttl) | Glass terms + all imported PMDco terms, reasoned |
| [`glasso-base.owl`](glasso-base.owl) / [`.ttl`](glasso-base.ttl) | Only the glass terms and their axioms, without imports |
| [`glasso-simple.owl`](glasso-simple.owl) / [`.ttl`](glasso-simple.ttl) | Simplified hierarchy, only subclass relations |

## Repository structure

```
├── glasso*.owl / *.ttl            release files
├── src/
│   ├── templates/glasso.tsv       ← terms are edited here (ROBOT template)
│   └── ontology/
│       ├── glasso-edit.owl        ontology header and metadata
│       ├── glasso-odk.yaml        ODK configuration
│       ├── glasso.Makefile        custom build rules
│       ├── components/            terms generated from the template
│       └── imports/, mirror/      PMDco import
└── .github/workflows/             WIDOCO documentation build
```

## Contributing

New terms and changes are welcome:

- **Request a term or report a problem:** open an [issue](https://github.com/materialdigital/glasdigital-ontology/issues).
- **Add terms yourself:** edit [`src/templates/glasso.tsv`](src/templates/glasso.tsv) (one row per term, see the [ROBOT template documentation](https://robot.obolibrary.org/template.html)) and open a pull request.

### Building a release (for editors)

Requirements: [Docker](https://www.docker.com/). The repository uses the [Ontology Development Kit (ODK)](https://github.com/INCATools/ontology-development-kit).

```bash
cd src/ontology
sh run.sh make recreate-components   # build terms from the template
sh run.sh make test                  # run quality checks
sh run.sh make prepare_release       # build all release files
```

Then commit, push and create a GitHub release with the tag `vYYYY-MM-DD`. The documentation page is updated automatically.

## Authors

- Azin Mazloom Jalali — [ORCID 0000-0003-4015-8905](https://orcid.org/0000-0003-4015-8905)
- Hossein Beygi Nasrabadi — [ORCID 0000-0002-3092-0532](https://orcid.org/0000-0002-3092-0532)
- Simon Stier — [ORCID 0000-0003-0410-3616](https://orcid.org/0000-0003-0410-3616)
- Ya-Fan Chen — [ORCID 0000-0003-4295-7815](https://orcid.org/0000-0003-4295-7815)

## How to cite

<!-- TODO: add a Zenodo DOI or publication once available -->
> Mazloom Jalali, A., Beygi Nasrabadi, H., Stier, S., Chen, Y.-F. *Glass Ontology (GlasDigital Ontology)*. https://w3id.org/pmd/glass-ontology/

## Acknowledgements

<!-- TODO: add funding information (funder, grant numbers) for GlasDigital and GlasAgent -->
This work was carried out in the GlasDigital and GlasAgent projects within the [Platform MaterialDigital](https://www.materialdigital.de/).

This repository was created with the [Ontology Development Kit (ODK)](https://github.com/INCATools/ontology-development-kit); the documentation is generated with [WIDOCO](https://github.com/dgarijo/Widoco).

## License

This ontology is licensed under the [Creative Commons Attribution 4.0 International License (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). See [LICENSE](LICENSE).
