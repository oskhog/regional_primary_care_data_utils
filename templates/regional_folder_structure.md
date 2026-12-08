## Folder structure (suggested)

**generated from ** `create_data_repository_structure`

This script does *not* include the creation of files in `02_Documentation/` or in regional Documentation/ folders

```
Regional_Primary_Care_2026/
├── 01_Regions/
│   │
│   ├── Blekinge/                <- # Same sub-folder structure for all regions
│   │   ├── Raw_data/            <- # Sometimes merged into fewer, larger files
│   │   ├── Documentation/
│   │   │   ├── README.md               <- # from the README_template.md
│   │   │   ├── Change_Log.xlsx         <- # note and date all findings
│   │   │   ├── Data_Dictionary.xlsx    <- # i.e. a PROC CONTENTS file
│   │
│   ├── Dalarna/  
│   ├── Gotland/
│   ├── Gavleborg/
│   ├── Halland/
│   ├── Jamtland_Harjedalen/
│   ├── Jonkoping/  
│   ├── Kalmar/
│   ├── Kronoberg/
│   ├── Norrbotten/
│   ├── Skane/
│   ├── Stockholm/
│   ├── Sormland/
│   ├── Uppsala/  
│   ├── Varmland/
│   ├── Vasterbotten/
│   ├── Vasternorrland/
│   ├── Vastmanland/
│   ├── Vastra_Gotaland/
│   ├── Orebro/
│   ├── Ostergotland/
│   
├── 02_Documentation/
│   │
│   ├── README.md                         <- # Markdown document (not R Markdown)
│   ├── Regional_Data_Catalog.xlsx        <- # Master catalog (overview, variables, deliveries, regional issues, mapping, etc.)
│   ├── Delivery_Log.xlsx
│   ├── Data_Request_Guide.xlsx           <- # Original data request as a reference to examining delivered data fidelity
│   ├── README_template.md                <- # region-specific README template
│
├── 03_Scripts/
│   │
│   ├── Utilities/
│   │   ├── import_helpers.R
│   │   ├── metadata_helpers.R            <- # incl. "create_regional_data_dictionaries.R"
│   │
│   ├── Blekinge/
│   │   ├── import.R
│   │   ├── metadata.R                    <- # can include region-specific data dictionary script but recommended running the one in Utilities/
│   │
│   ├── Dalarna/  
│   ├── ...                             <- # same list as 01_Regions/
│   ├── Ostergotland/
│   │
│   ├── CHANGELOG.md
│
├── 04_Source_Deliveries/
│   │
│   ├── Delivery1_/              
│   ├── Delivery2_/                     <- # including delivery meta data file
│   ├── Delivery3_/
│   ├── ...
│   
├── 05_Archive/
│   │
│   
```

