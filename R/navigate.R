#' Navigate to a page in the Pathverse admin panel
#'
#' Constructs a URL by appending one or more path segments to the Pathverse
#' admin base URL and navigates the browser session to it.
#'
#' @param session A `ChromoteSession` object, typically created by
#'   [pathverse_new_session()].
#' @param ... Quoted path segments to append to the base URL
#'   (`https://admin.pathverse.ca/admin`). Segments are joined with `/`.
#'
#' @return The `ChromoteSession` object (invisibly), with a delay applied via
#'   [add_delay()].
#'
#' @examples
#' \dontrun{
#' # Navigates to https://admin.pathverse.ca/admin/courses/123
#' pathverse_navigate(session, courses, "123")
#' }
#'
#' @export
pathverse_navigate <- function(session = NULL, ...) {
  paths <- c(...)
  session$Page$navigate(
    paste(c("https://admin.pathverse.ca/admin", paths), collapse = "/")
  )
  return(add_delay(session))
}