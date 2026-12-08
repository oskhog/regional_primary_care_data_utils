# ============================================================
# Script: create_data_repository_structure.R
# Purpose: Create Regional_Primary_Care_2026 folder structure
# Author: Oskar Högström
# Creation date: 2026-12-07
# Input: NONE
# Output: P:/Project_placeholder/* 
#   (Complete folder structure (see README.md))
# Dependencies: N/A
#
# Note: Does NOT overwrite existing folder or data. Only creates folders if 
# they don't exist yet. Data will be input on a case-by-case basis in the
# Raw_data/ sub-folders in accordance with deliveries and potential merging 
# when necessary. Delivery folders maintain naming schemes from the original
# delivery and will be created one by one once they are received.
#
# ============================================================
# Change log: 
#
# ============================================================

root_dir <- "P:/Project_placeholder/"  # INPUT CORRECT DIRECTORY HERE

repo_name <- "Regional_Primary_Care_2026"

regions <- c(
  "Blekinge",
  "Dalarna",
  "Gotland",
  "Gavleborg",
  "Halland",
  "Jamtland_Harjedalen",
  "Jonkoping",
  "Kalmar",
  "Kronoberg",
  "Norrbotten",
  "Skane",
  "Stockholm",
  "Sormland",
  "Uppsala",
  "Varmland",
  "Vasterbotten",
  "Vasternorrland",
  "Vastmanland",
  "Vastra_Gotaland",
  "Orebro",
  "Ostergotland"
)

repo_root <- file.path(root_dir, repo_name)

create_dir_safe <- function(path) {
  
  if (dir.exists(path)) {
    message("EXISTS:  ", path)
    return(FALSE)
  }
  
  dir.create(
    path,
    recursive = TRUE,
    showWarnings = FALSE
  )
  
  message("CREATED: ", path)
  TRUE
}

# ------------------------------------------------------------
# Top-level folders
# ------------------------------------------------------------

top_level <- c(
  "01_Regions",
  "02_Documentation",
  "03_Scripts",
  "04_Source_Deliveries",
  "05_Archive"
)

for (folder in top_level) {
  create_dir_safe(
    file.path(repo_root, folder)
  )
}

# ------------------------------------------------------------
# Region folders
# ------------------------------------------------------------

for (region in regions) {
  
  create_dir_safe(
    file.path(
      repo_root,
      "01_Regions",
      region
    )
  )
  
  create_dir_safe(
    file.path(
      repo_root,
      "01_Regions",
      region,
      "Raw_data"
    )
  )
  
  create_dir_safe(
    file.path(
      repo_root,
      "01_Regions",
      region,
      "Documentation"
    )
  )
}

# ------------------------------------------------------------
# Script folders
# ------------------------------------------------------------

create_dir_safe(
  file.path(
    repo_root,
    "03_Scripts",
    "Utilities"
  )
)

for (region in regions) {
  
  create_dir_safe(
    file.path(
      repo_root,
      "03_Scripts",
      region
    )
  )
}

cat(
  "\nRepository structure creation complete.\n"
)