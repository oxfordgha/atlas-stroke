#'
#' Screen the deduplicated studies
#' 
#' @param reviewer
#' @param query
#' @param type
#' @param max_tries
#' 
#' @returns A tibble of LLM screening responses.
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' llm_screen_articles(reviewer = gemma_reviewer, query)
#' 
#' @export
#' 

llm_screen_articles <- function(reviewer, query, type, max_tries = 3) {
  for (attempt in seq_len(max_tries)) {
    reviewer <- reviewer$set_turns(list())

    out <- tryCatch(
      reviewer$chat_structured(query, type = type),
      error = function(e) {
        if (attempt == max_tries) {
          cli::cli_abort(
            "Screening failed after {max_tries} attempt/s.",
            parent = e
          )
        }

        cli::cli_warn(
          "Screening {attempt}/{max_tries} failed ({conditionMessage(e)}); retrying."
        )

        NULL
      }
    )
  }

  if (!is.null(out)) {
    out <- out |>
      dplyr::mutate(
        covidence_key = stringr::str_extract(
          string = query, pattern = "#[0-9]{1,}"
        ),
        .before = population
      ) |>
      tidyr::unnest_wider(
        col = c(population, concept, outcomes, study_type), names_sep = "_"
      ) |>
      dplyr::mutate(
        dplyr::across(
          .cols = dplyr::ends_with("context"),
          .fns = function(x) {
            lapply(X = x[[1]], FUN = paste, collapse = "; ") |>
              unlist()
          }
        )
      )
  }

  out
}
