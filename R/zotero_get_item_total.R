#'
#' Get total items in a Zotero group
#' 

zotero_get_item_total <- function(base_url = "https://api.zotero.org",
                                  zotero_group_id,
                                  zotero_api_key = Sys.getenv("ZOTERO_API_KEY")) {
  req <- httr2::request(base_url = base_url) |>
    httr2::req_auth_bearer_token(token = zotero_api_key) |>
    httr2::req_url_path_append("groups", zotero_group_id, "items", "top") |>
    httr2::req_url_query(limit = 1)

  resp <- req |>
    httr2::req_perform() 
  
  total <- httr2::resp_header(resp = resp, header = "Total-Results")
  
  total
} 
