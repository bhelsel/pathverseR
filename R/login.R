#' Log in to Pathverse
#'
#' Fills in the email and password fields on the Pathverse admin login page and
#' clicks the "Log in" button.
#'
#' @param session A `ChromoteSession` object, typically created by
#'   [pathverse_new_session()].
#' @param username Character. The email address used to log in.
#' @param password Character. The password for the account.
#'
#' @return The `ChromoteSession` object (invisibly), with a delay applied via
#'   [add_delay()].
#'
#' @examples
#' \dontrun{
#' session <- pathverse_new_session()
#' session <- pathverse_login(session, "user@example.com", "secret")
#' }
#'
#' @export
pathverse_login <- function(session, username, password) {
  session$Runtime$evaluate(pathverse_set_field("email", username))
  session$Runtime$evaluate(pathverse_set_field("password", password))
  pathverse_click_button(session, class = "button", text = "Log in")
  return(add_delay(session))
}
