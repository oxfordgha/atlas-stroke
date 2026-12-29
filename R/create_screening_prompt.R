#'
#' Create screening prompt
#' 

create_screening_prompt <- function(study_title, study_abstract) {
  paste0(
    " ", study_title, ".\n\n",
    "The abstract of the study is ", study_abstract, "."
  )
} 


#'
#' Interpolate screening prompt
#' 

interpolate_screening_prompt <- function(covidence_key,
                                         study_title,
                                         study_abstract) {
  ellmer::interpolate_file(
    path = "prompts/prompt-input-title-abstract.md",
    search_id = search_id,
    search_title = search_title,
    search_abstract = search_abstract
  )
}


#'
#' Batch screening prompt
#' 

batch_screening_prompt <- function(screening_prompt, search_full_processed) {
  f <- search_full_processed[["lotid"]]

  split(x = screening_prompt, f = f)
}
