#'
#' Create screening LLM output type specification
#' 

create_screening_type <- function() {
  ellmer::type_array(
    items = ellmer::type_object(
      .description = "Criteria for journal articles on stroke to include in the scoping review",
      population = ellmer::type_array(
        items = ellmer::type_object(
          .description = "Population characteristics criteria",
          context = ellmer::type_array(
            items = ellmer::type_string(
              description = "Age group or age characteristics of the study population or participants. These can be terms such as adult or adults or geriatric or child or children or pediatric or paediatric. These can also be descriptions such as a range from one age to another such as 10-15 years or 10 to 15 years or 18 years and older or >= 18 years."
            ),
            description = "Verbatim texts from title and/or abstract describing the age group or age characteristics of the study population or participants."
          ),
          criteria = ellmer::type_boolean(
            description = "Is the study about a population of adults based on population context?"
          )
        ),
        description = "Population characteristics"
      ),
      concept = ellmer::type_array(
        items = ellmer::type_object(
          .description = "Concept criteria",
          context = ellmer::type_array(
            items = ellmer::type_string(
              description = "Phenomena of interest of the study"
            ),
            description = "Verbatim texts from title and/or abstract describing the phenomena of interest of the study"
          ),
          criteria = ellmer::type_boolean(
            description = "Is the study about risk factors for and/or protective factors against primary stroke?"
          )
        )
      ),
      outcomes = ellmer::type_array(
        items = ellmer::type_object(
          .description = "Primary stroke rates, incidence, risks, and/or ratios",
          context = ellmer::type_array(
            items = ellmer::type_string(
              description = "Outcome/s measured by the study"
            ),
            description = "Verbatim texts from title and/or abstract describing the outcome/s measured by the study"
          ),
          criteria = ellmer::type_boolean(
            description = "Does the study measure an outcome of primary stroke rates, incidence, risks, and/or ratios?"
          )
        )
      ),
      study_type = ellmer::type_array(
        items = ellmer::type_object(
          .description = "Study design",
          context = ellmer::type_array(
            ellmer::type_string(
              description = "The study design"
            ),
            description = "Verbatim text from title and/or abstract describing the study design"
          ),
          criteria = ellmer::type_boolean(
            description = "Is the study design cohort, case-control, or analytic cross-sectional?"
          )
        )
      )
    ),
    description = "Screening results based on inclusion and exclusion criteria"
  )
}
