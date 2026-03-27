#' Pause execution and return a session
#'
#' Waits for a given number of seconds before returning the session object.
#' Used as a convenience wrapper to introduce a delay after browser
#' interactions, allowing the page time to respond before the next command
#' is issued.
#'
#' @param session A `ChromoteSession` object.
#' @param seconds Numeric. Number of seconds to pause. Defaults to `1`.
#'
#' @return The `ChromoteSession` object, unchanged.
#'

add_delay <- function(session, seconds = 1) {
  Sys.sleep(seconds)
  return(session)
}







