# ============================================================
# Script: create_regional_data_dictionaries.R
# Purpose: Create one Data_Dictionary.xlsx per region from SAS .sas7bdat files.
# Author: Oskar Högström 
# Creation date: 2026-12-07
# Input:  Regional_Primary_Care_2026/01_Regions/<region>/Raw_data/*.sas7bdat
# Output: Regional_Primary_Care_2026/01_Regions/<region>/Documentation/Data_Dictionary.xlsx
# Dependencies: haven, openxlsx
#
# Note: Set input_directory below to the folder that contains 
# Regional_Primary_Care_2026, OR directly to Regional_Primary_Care_2026. 
# The script accepts either form. 
#
# ============================================================
# Change log: 
#
# ============================================================

input_directory <- "P:/Project_placeholder/" # INPUT CORRECT DIRECTORY HERE
repository_name <- "Regional_Primary_Care_2026"

# Number of distinct values above which unique_values is reported as "(censored)".
#unique_value_limit <- 400000L

required_packages <- c("haven", "openxlsx")
missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages) > 0L) {
  stop(
    "Install the required package(s) first: ",
    paste(sprintf("install.packages(\"%s\")", missing_packages), collapse = "; "),
    call. = FALSE
  )
}

normalize_existing_path <- function(path) {
  normalizePath(path, winslash = "/", mustWork = TRUE)
}

resolve_repository_root <- function(input_directory, repository_name) {
  if (!nzchar(input_directory)) {
    stop("Fill in input_directory at the top of the script.", call. = FALSE)
  }
  supplied <- normalize_existing_path(input_directory)
  if (basename(supplied) == repository_name) return(supplied)
  candidate <- file.path(supplied, repository_name)
  if (!dir.exists(candidate)) {
    stop("Could not find repository folder: ", candidate, call. = FALSE)
  }
  normalize_existing_path(candidate)
}

collapse_values <- function(x) {
  if (is.null(x) || length(x) == 0L) return(NA_character_)
  paste(as.character(x), collapse = ", ")
}

format_scalar <- function(x) {
  if (length(x) == 0L || is.na(x)) return(NA_character_)
  if (inherits(x, "Date")) return(format(x, "%Y-%m-%d"))
  if (inherits(x, c("POSIXct", "POSIXlt"))) return(format(x, "%Y-%m-%d %H:%M:%S"))
  if (is.numeric(x)) return(format(x, scientific = FALSE, trim = TRUE, digits = 15))
  as.character(x)
}

safe_range <- function(x) {
  observed <- x[!is.na(x)]
  if (length(observed) == 0L || !(is.numeric(observed) || is.character(observed) || inherits(observed, c("Date", "POSIXct", "POSIXlt")))) {
    return(NA_character_)
  }
  bounds <- tryCatch(range(observed, na.rm = TRUE), error = function(e) NULL)
  if (is.null(bounds)) return(NA_character_)
  paste(vapply(bounds, format_scalar, character(1)), collapse = ", ")
}

sas_value_labels <- function(x) {
  labs <- attr(x, "labels", exact = TRUE)
  if (is.null(labs) || length(labs) == 0L) return(NA_character_)
  paste(paste0(as.character(unname(labs)), " = ", names(labs)), collapse = "; ")
}

variable_levels <- function(x) {
  if (is.factor(x)) return(collapse_values(levels(x)))
  labs <- attr(x, "labels", exact = TRUE)
  if (!is.null(labs) && length(labs) > 0L) return(collapse_values(unname(labs)))
  NA_character_
}

column_type_short <- function(x) {
  if (inherits(x, "Date")) return("date")
  if (inherits(x, c("POSIXct", "POSIXlt"))) return("dttm")
  if (is.factor(x) || inherits(x, "haven_labelled")) return("fct")
  if (is.character(x)) return("chr")
  if (is.integer(x)) return("int")
  if (is.double(x)) return("dbl")
  if (is.logical(x)) return("lgl")
  class(x)[1]
}

base_class <- function(x) {
  if (is.factor(x) || inherits(x, "haven_labelled")) return("factor")
  if (is.character(x)) return("character")
  if (is.integer(x)) return("integer")
  if (is.double(x)) return("numeric")
  if (is.logical(x)) return("logical")
  class(x)[1]
}

storage_type <- function(x) {
  if (is.factor(x) || inherits(x, "haven_labelled")) return("integer")
  typeof(x)
}

sas_missing_values <- function(x) {
  vals <- attr(x, "na_values", exact = TRUE)
  if (is.null(vals) || length(vals) == 0L) return(NA_character_)
  collapse_values(vals)
}

sas_missing_range <- function(x) {
  vals <- attr(x, "na_range", exact = TRUE)
  if (is.null(vals) || length(vals) == 0L) return(NA_character_)
  collapse_values(vals)
}

has_sas_missing_definition <- function(x) {
  as.character(as.integer(!is.null(attr(x, "na_values", exact = TRUE)) ||
                            !is.null(attr(x, "na_range", exact = TRUE))))
}

unique_value_summary <- function(x) {
  as.character(dplyr::n_distinct(x, na.rm = TRUE))
}

# For censoring count values (usually unique IDs) See value limit at top

#unique_value_summary <- function(x, limit = unique_value_limit) {
#  observed <- x[!is.na(x)]
#  if (length(observed) == 0L) return("0")
#  values <- unique(observed)
#  if (length(values) > limit) return("(censored)")
#  as.character(length(values))
#}

summarise_sas_file <- function(file_path) {
  dat <- haven::read_sas(file_path)
  file_stub <- tools::file_path_sans_ext(basename(file_path))

  rows <- lapply(seq_along(dat), function(i) {
    x <- dat[[i]]
    label <- attr(x, "label", exact = TRUE)
    levels_text <- variable_levels(x)

    data.frame(
      file_name = file_stub,
      pos = as.character(i),
      variable = names(dat)[i],
      label = if (is.null(label) || !nzchar(label)) NA_character_ else as.character(label),
      label_english = if (is.null(label) || !nzchar(label)) NA_character_ else as.character(label),
      col_type = column_type_short(x),
      missing = has_sas_missing_definition(x),
      levels = levels_text,
      levels_english = levels_text,
      value_labels = sas_value_labels(x),
      class = base_class(x),
      type = storage_type(x),
      na_values = sas_missing_values(x),
      na_range = sas_missing_range(x),
      n_na = as.character(sum(is.na(x))),
      unique_values = unique_value_summary(x),
      range = safe_range(x),
      stringsAsFactors = FALSE,
      check.names = FALSE
    )
  })

  list(n = nrow(dat), summary = do.call(rbind, rows))
}

write_dictionary <- function(raw_files, output_file) {
  file_results <- lapply(raw_files, function(path) {
    message("  Reading ", basename(path))
    tryCatch(
      summarise_sas_file(path),
      error = function(e) stop("Failed while reading ", path, ": ", conditionMessage(e), call. = FALSE)
    )
  })

  record_number <- data.frame(
    File = basename(raw_files),
    N = vapply(file_results, `[[`, numeric(1), "n"),
    check.names = FALSE
  )
  summary_table <- do.call(rbind, lapply(file_results, `[[`, "summary"))

  wb <- openxlsx::createWorkbook()
  openxlsx::addWorksheet(wb, "record number")
  openxlsx::addWorksheet(wb, "summary")

  header_style <- openxlsx::createStyle(
    fontName = "Calibri", fontSize = 11, textDecoration = "bold",
    halign = "center"
  )

  # two sheets, bold centred headers, default column widths, no filter/freeze panes.
  openxlsx::writeData(wb, "record number", record_number, headerStyle = header_style, keepNA = FALSE)
  openxlsx::writeData(wb, "summary", summary_table, headerStyle = header_style, keepNA = FALSE)

  dir.create(dirname(output_file), recursive = TRUE, showWarnings = FALSE)
  openxlsx::saveWorkbook(wb, output_file, overwrite = TRUE)
}

repository_root <- resolve_repository_root(input_directory, repository_name)
regions_root <- file.path(repository_root, "01_Regions")
if (!dir.exists(regions_root)) stop("Missing folder: ", regions_root, call. = FALSE)

region_directories <- list.dirs(regions_root, recursive = FALSE, full.names = TRUE)
if (length(region_directories) == 0L) stop("No region folders found under: ", regions_root, call. = FALSE)

created <- character(0)
skipped <- character(0)

for (region_dir in sort(region_directories)) {
  region <- basename(region_dir)
  raw_dir <- file.path(region_dir, "Raw_data")

  if (!dir.exists(raw_dir)) {
    skipped <- c(skipped, paste0(region, " (no Raw_data folder)"))
    next
  }

  raw_files <- list.files(raw_dir, pattern = "\\.sas7bdat$", full.names = TRUE, ignore.case = TRUE)
  raw_files <- sort(raw_files)
  if (length(raw_files) == 0L) {
    skipped <- c(skipped, paste0(region, " (no .sas7bdat files)"))
    next
  }

  message("Region: ", region)
  output_file <- file.path(region_dir, "Documentation", "Data_Dictionary.xlsx")
  write_dictionary(raw_files, output_file)
  created <- c(created, output_file)
  message("  Created ", output_file)
}

message("\nFinished. Created ", length(created), " workbook(s).")
if (length(skipped) > 0L) message("Skipped: ", paste(skipped, collapse = "; "))
