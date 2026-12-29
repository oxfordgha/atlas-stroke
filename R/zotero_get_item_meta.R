#'
#'  
#' 

zotero_get_item_meta <- function(base_url = "https://api.zotero.org",
                                 zotero_group_id,
                                 start = 0,
                                 limit = 100,
                                 zotero_api_key = Sys.getenv("ZOTERO_API_KEY")) {
  req <- httr2::request(base_url = base_url) |>
    httr2::req_auth_bearer_token(token = zotero_api_key) |>
    httr2::req_url_path_append("groups", zotero_group_id, "items", "top") |>
    httr2::req_url_query(limit = limit, start = start)

  resp <- req |>
    httr2::req_perform() |>
    httr2::resp_body_json()
  
  resp_df <- resp |>
    tibble::tibble() |>
    tidyr::unnest_wider(resp)

  resp_df
}

#'
#' 
#' 

zotero_get_items_meta <- function(base_url = "https://api.zotero.org",
                                  zotero_group_id,
                                  start = 0,
                                  limit = 100,
                                  zotero_api_key = Sys.getenv("ZOTERO_API_KEY")) {
  Map(
    f = zotero_get_item_meta,
    base_url = base_url,
    zotero_group_id = zotero_group_id,
    start = start,
    limit = limit,
    zotero_api_key = zotero_api_key
  ) |>
    dplyr::bind_rows()
}
