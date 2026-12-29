#'
#' Concatenate Covidence data
#' 
#' @param ... Name-value pair of file paths to different Covidence CSVs
#' 
#' @returns A tibble of deduplicated search results imported into Covidence
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' covidence_concatenate_metadata("data-raw/covidence/review_785806_irrelevant_csv_20261217231556.csv")
#' 
#' @export
#' 

covidence_concatenate_metadata <- function(...) {
  file_paths <- list(...)

  x <- lapply(
    X = file_paths,
    FUN = read.csv
  )

  dplyr::bind_rows(x, .id = "study_set") |>
    tibble::as_tibble() |>
    dplyr::relocate(study_set, .after = Tags)
}
