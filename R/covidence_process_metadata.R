#'
#' Process raw Covidence metadata
#' 

covidence_process_metadata <- function(covidence_metadata_raw) {
  covidence_metadata_raw |>
    stats::setNames(
      nm = c(
        "title", "authors", "abstract", "year", "month", "journal", "volume",
        "issue", "pages", "accession_number", "doi", "ref",
        "covidence_key", "study_label", "notes", "tags", "study_set"
      )
    )
}

