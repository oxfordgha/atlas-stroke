#'
#' Get starting point for item retrieval
#' 
#' @param total Integer value for total number of items retrievable
#' @param limit Integer value for maximum number of items to retrieve. Maximum
#'   possible value is 100 (default).
#' 
#' @returns An integer vector of starting points for the first value to
#'   retrieve.
#' 
#' @author Ernest Guevarra
#' 
#' @examples
#' zotero_get_item_start(total = 6780, limit = 100)
#' 
#' @export
#' 

zotero_get_item_start <- function(total, limit) {
  seq(from = 0, to = as.numeric(total), by = limit)
}
