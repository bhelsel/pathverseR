#' Create a new Pathverse browser session
#'
#' Initialises a new Chromote browser session and navigates to the Pathverse
#' admin login page.
#'
#' @return A `ChromoteSession` object pointed at the Pathverse admin page,
#'   with a delay applied via [add_delay()].
#'
#' @examples
#' \dontrun{
#' session <- pathverse_new_session()
#' }
#'
#' @importFrom chromote ChromoteSession
#' 
#' @export
pathverse_new_session <- function() {
  session <- chromote::ChromoteSession$new()
  session$Page$navigate("https://admin.pathverse.ca/admin")
  return(add_delay(session))
}