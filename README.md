# Regional Primary Care Data Utils

A collection of R utilities for managing and documenting regional healthcare data deliveries.

## Included scripts

### create_data_repository_structure.R

Creates a standardized folder structure for regional healthcare data repositories.

### create_regional_data_dictionaries.R

Generates Excel-based data dictionaries from SAS (.sas7bdat) datasets.

### generate_example_sas7bdat_data.R

Generates 3 sas-files one can use to trial data dictionary code.

## Dependencies

### create_data_repository_structure.R

None (base R only)

### create_regional_data_dictionaries.R

- haven
- openxlsx

### generate_example_sas7bdat_data.R

- haven

## Example files

The `examples/` directory contains:
- Example Data_Dictionary.xlsx output
- Example master data catalog to aid overview and harmonization
- Example change log to accompany work with regional and harmomnized data

## Template files

The `templates/` directory contains:
- README_template.md for regional data
- Overview of folder structure generated in **create_data_repository_structure.R** and suggestions for accompanying documentation

## Notes

This repository contains utility scripts, example script outputs, example repository documentation content, and templates only.

No healthcare data, patient-level data, regional deliveries, or generated outputs are included.