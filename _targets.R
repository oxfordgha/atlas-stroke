# Workflow for LLM-aided scoping review on risk factors for stroke -------------


## Load libraries and custom functions ----
suppressPackageStartupMessages(source("packages.R"))
for (f in list.files(here::here("R"), full.names = TRUE)) source (f)


## Set build options ----

tar_option_set(
  garbage_collection = 10
)


## LLM targets ----
llm_targets <- tar_plan(
  ### Local gemma model for vision and thinking ----
  local_gemma_model = "gemma4:31b",

  ### Local gemma model for embedding ----
  local_gemma_embedding_model = "embeddinggemma-2:740m",

  ### File path to prompts ----
  tar_target(
    name = prompt_primary_screening_file,
    command = "prompts/prompt_primary_screening.md",
    format = "file"
  ),

  tar_target(
    name = prompt_format_to_markdown_file,
    command = "prompts/prompt_format_to_markdown.md",
    format = "file"
  ),

  ### Prompt for primary screening ----
  tar_target(
    name = prompt_primary_screening,
    command = ellmer::interpolate_file(prompt_primary_screening_file)
  ),

  ### Prompt for text to markdown format ----
  tar_target(
    name = prompt_format_to_markdown,
    command = ellmer::interpolate_file(prompt_format_to_markdown_file)
  ),

  # ### Prompt for relevant data extraction ----
  # tar_target(
  #   name = text_retrieval_prompt,
  #   command = ellmer::interpolate_file("prompts/text_retrieval_prompt.md"),
  #   cue = tar_cue("always")
  # ),

  # ### Prompt for relevant data extraction ----
  # tar_target(
  #   name = data_extraction_prompt,
  #   command = ellmer::interpolate_file("prompts/data_extraction_prompt.md"),
  #   cue = tar_cue("always")
  # ),

  ### Create gemma reviewer ----
  tar_target(
    name = gemma_reviewer,
    command = ellmer::chat_ollama(
      system_prompt = prompt_primary_screening, 
      model = local_gemma_model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )
  )
)


## Data targets ----
data_targets <- tar_plan(
  ### File paths to CSVs from Covidence ----
  tar_target(
    name = covidence_excluded_file,
    command = "data-raw/covidence/review_785806_excluded_csv_20261217230811.csv",
    format = "file"
  ),

  tar_target(
    name = covidence_included_file,
    command = "data-raw/covidence/review_785806_included_csv_20261217230759.csv",
    format = "file"
  ),

  tar_target(
    name = covidence_irrelevant_file,
    command = "data-raw/covidence/review_785806_irrelevant_csv_20261217231556.csv",
    format = "file"
  ),

  ### Concatenate search results from Covidence (deduplicated) ----
  tar_target(
    name = covidence_metadata_raw,
    command = covidence_concatenate_metadata(
      irrelevant = covidence_irrelevant_file,
      excluded = covidence_excluded_file,
      included = covidence_included_file
    )
  ),

  ### Zotero group ID for atlas-stroke ----
  zotero_group_id = Sys.getenv("ZOTERO_PRISM_ID", "6562464"),

  ### Zotero total items in atlas-stroke ----
  tar_target(
    name = zotero_total,
    command = zotero_get_item_total(zotero_group_id = zotero_group_id),
    cue = tar_cue("always")
  ),

  ### Zotero start points for atlas-stroke ----
  tar_target(
    name = zotero_starting_points,
    command = zotero_get_item_start(total = zotero_total, limit = 100)
  ),

  ### Retrieve ATLAS-Stroke items metadata ----
  tar_target(
    name = zotero_metadata_raw,
    command = zotero_get_items_meta(
      zotero_group_id = zotero_group_id,
      start = zotero_starting_points
    ),
    cue = tar_cue("thorough")
  )
)


## Processing targets ----
processing_targets <- tar_plan(
  ### Process raw Covidence metadata ----
  tar_target(
    name = covidence_metadata,
    command = covidence_process_metadata(covidence_metadata_raw)
  ),

  ### Get Covidence keys and join with zotero metadata ----
  tar_target(
    name = zotero_metadata,
    command = zotero_process_metadata(
      zotero_metadata = zotero_metadata_raw,
      covidence_metadata = covidence_metadata
    )
  )
)


## Screening targets ----
screening_targets <- tar_plan(
  ### Query prompt file ----
  tar_target(
    name = prompt_input_title_abstract_file,
    command = "prompts/prompt_input_title_abstract.md",
    format = "file"
  ),

  ### Covidence key ----
  covidence_key = zotero_metadata$covidence_key,

  ### Study title ----
  study_title = zotero_metadata$title,
  
  ### Study abstract ----
  study_abstract = zotero_metadata$abstractNote,

  ### Query study title and study abstract ----
  tar_target(
    name = primary_screening_query_title_abstract,
    command = ellmer::interpolate_file(
      path = prompt_input_title_abstract_file,
      covidence_key = covidence_key,
      study_title = study_title,
      study_abstract = study_abstract
    ),
    pattern = map(covidence_key, study_title, study_abstract)
  ),

  ### Primary screening output type ----
  tar_target(
    name = primary_screening_output_type,
    command = create_screening_type()
  ),

  ### Primary screening ---- 
  tar_target(
    name = gemma_screen_primary,
    command = llm_screen_articles(
      reviewer = gemma_reviewer,
      query = primary_screening_query_title_abstract,
      type = primary_screening_output_type
    ),
    pattern = map(primary_screening_query_title_abstract)
  )
)


## RAG targets ----
rag_targets <- tar_plan(
  
)


## Analysis targets ----
analysis_targets <- tar_plan(
  
)


## Output targets ----
output_targets <- tar_plan(
  
)


## Reporting targets ----
report_targets <- tar_plan(
  
)


## Deploy targets ----
deploy_targets <- tar_plan(
  
)


## List targets ----
all_targets()
