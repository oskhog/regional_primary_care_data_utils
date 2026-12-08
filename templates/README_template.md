# Region [REGION_NAME]

## Overview

Primary care data delivery received from [DELIVERY_SOURCE].

## Coverage

| Item | Value | 
|----------|----------|
| Region | [REGION_NAME] |
| Delivery source | Socialstyrelsen |
| First date available | YYYY |
| Last date available | YYYY |
| Includes private care data | YES/IN PART/NO |
| Original delivery date | YYYY-MM-DD |
| Latest update | YYYY-MM-DD |

## Available files

| File | Description | Notes |
|----------|----------|----------|
| patients.xx | | |
| visits.xx | | |
| diagnoses.xx | | |

## Data inventory

> Note that if secondary and main diagnoses are indicated as "No", there might still be secondary diagnoses in the diagnoses variable, just without a marker for main or secondary.

| Variable | Available |
|----------|----------|
| var_1 | Yes / No |
| var_2 | Yes / No |
| var_3 | Yes / No |
| var_4 | Yes / No |
| ... | Yes / No |

## Known characteristics

- Add region-specific observations here.

## Known limitations

- Add region-specific limitations here.

## Associated scripts

| Script | Purpose |
|----------|----------|
| import.R    | Import and initial processing |
| metadata.R  | Metadata generation |

## Change Log summary

| Date | Summary |
|----------|----------|
| YYYY-MM-DD | Initial delivery received |

## Notes for harmonization

Document any features likely to affect cross-regional analyses.

## Last reviewed

YYYY-MM-DD

Reviewer: [Name]
