#'
#' Screen the search articles using different LLMs
#' 
#' 

llm_screen_articles <- function(reviewer, query, type) {
  reviewer <- reviewer$set_turns(list())

  out <- reviewer$chat_structured(query, type = type)

  out |>
    dplyr::mutate(
      covidence_key = stringr::str_extract(string = query, pattern = "#[0-9]{1,}"),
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


#'
#' 
#' 
#' 

llm_parallel_screen_articles <- function(reviewer, query, type) {
  ellmer::parallel_chat_structured(
    chat = reviewer, prompts = query,
    on_error = "continue", type = type
  ) |>
    dplyr::bind_rows()
}
