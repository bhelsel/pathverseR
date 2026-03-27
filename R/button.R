#' Click a button element in a Pathverse browser session
#'
#' Finds the first element matching `class` whose text content contains `text`
#' and programmatically clicks it via JavaScript.
#'
#' @param session A `ChromoteSession` object.
#' @param class Character. A CSS selector used to query candidate elements.
#'   Defaults to `"button"`.
#' @param text Character. A substring that must appear in the element's
#'   `textContent` to identify the correct button.
#'
#' @return The `ChromoteSession` object (invisibly), with a delay applied via
#'   [add_delay()].
#'
#' @examples
#' \dontrun{
#' pathverse_click_button(session, class = "button", text = "Save")
#' }
#'
#' @export
pathverse_click_button <- function(session, class = "button", text) {
  cmd <- sprintf(
    "Array.from(document.querySelectorAll('%s')).find(el => el.textContent.includes('%s')).click();",
    class,
    text
  )
  session$Runtime$evaluate(cmd)
  return(add_delay(session))
}