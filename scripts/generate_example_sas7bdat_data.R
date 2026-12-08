# ============================================================
# Script: generate_example_sas7bdat_data.R
# Purpose: Create three .sas7bdat example files which can be used to trial data dictionary generation on.
# Author: Oskar Högström 
# Creation date: 2026-12-08
# Input:  NONE
# Output: example_directory/test_sas_files/*.sas7bdat
# Dependencies: haven
#
# Note: Set output_dir below to appropriate folder
#
# ============================================================
# Change log: 
#
# ============================================================

library(haven)

output_dir <- "P:/example_directory/"       # INPUT OUTPUT DIRECTORY HERE
dir.create(output_dir, showWarnings = FALSE)

# ------------------------------------------------------------------
# file 1: patient_contacts.sas7bdat
# ------------------------------------------------------------------

patient_contacts <- data.frame(
  variable_1 = 1:100,
  variable_2 = sample(c("A", "B", "C"), 100, replace = TRUE),
  variable_3 = sample(18:95, 100, replace = TRUE),
  variable_4 = sample(c(0, 1), 100, replace = TRUE)
)

attr(patient_contacts$variable_1, "label") <- "Patient ID"
attr(patient_contacts$variable_2, "label") <- "Contact Type"
attr(patient_contacts$variable_3, "label") <- "Age"
attr(patient_contacts$variable_4, "label") <- "Sex"

write_sas(
  patient_contacts,
  file.path(output_dir, "patient_contacts.sas7bdat")
)

# ------------------------------------------------------------------
# file 2: diagnoses.sas7bdat
# ------------------------------------------------------------------

diagnoses <- data.frame(
  variable_1 = sample(1:1000, 200, replace = TRUE),
  variable_2 = sample(c("I10", "E11", "J44", "M79"), 200, replace = TRUE),
  variable_3 = sample(20200101:20201231, 200, replace = TRUE),
  variable_4 = sample(c("VC01", "VC02", "VC03"), 200, replace = TRUE)
)

attr(diagnoses$variable_1, "label") <- "Patient ID"
attr(diagnoses$variable_2, "label") <- "ICD10 Code"
attr(diagnoses$variable_3, "label") <- "Diagnosis Date"
attr(diagnoses$variable_4, "label") <- "Health Centre"

write_sas(
  diagnoses,
  file.path(output_dir, "diagnoses.sas7bdat")
)

# ------------------------------------------------------------------
# file 3: prescriptions.sas7bdat
# ------------------------------------------------------------------

prescriptions <- data.frame(
  variable_1 = sample(1:1000, 300, replace = TRUE),
  variable_2 = sample(c("N02BE01", "C09AA05", "A10BA02"), 300, replace = TRUE),
  variable_3 = sample(1:12, 300, replace = TRUE),
  variable_4 = runif(300, 50, 1500)
)

attr(prescriptions$variable_1, "label") <- "Patient ID"
attr(prescriptions$variable_2, "label") <- "ATC Code"
attr(prescriptions$variable_3, "label") <- "Month"
attr(prescriptions$variable_4, "label") <- "Cost SEK"

write_sas(
  prescriptions,
  file.path(output_dir, "prescriptions.sas7bdat")
)

cat("Created 3 SAS files in:", normalizePath(output_dir), "\n")