#'
#' Process Zotero metadata
#' 

zotero_process_metadata <- function(zotero_metadata, covidence_metadata) {
  covidence <- covidence_metadata |>
    dplyr::select("title", "year", "journal", "covidence_key", "study_label")
    
  zotero <- zotero_metadata$data

  zotero <- zotero |>
    tibble::tibble() |>
    tidyr::unnest_wider(zotero) |>
    dplyr::mutate(date = as.integer(date))

  dplyr::left_join(
    zotero, covidence,
    by = c("title", "date" = "year", "journalAbbreviation" = "journal")
  ) |>
    dplyr::relocate(covidence_key, .after = key)
}
