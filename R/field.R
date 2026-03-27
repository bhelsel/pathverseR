#' Build a JavaScript snippet to set an input field value
#'
#' Constructs a JavaScript expression that locates an `<input>` element by
#' type and CSS class (`bc-input-field`), sets its value using the native
#' setter (so that React/Vue change detection is triggered), and dispatches an
#' `input` event to notify the framework of the change.
#'
#' @param type Character. The `type` attribute of the target `<input>` element
#'   (e.g. `"email"`, `"password"`).
#' @param value Character. The value to assign to the field.
#'
#' @return A length-one character string containing the JavaScript expression,
#'   suitable for passing to `session$Runtime$evaluate()`.
#'
#' @seealso [pathverse_login()]
pathverse_set_field <- function(type, value) {
  paste(
    # fmt: skip
    sprintf("var el = document.querySelector('input[type=\"%s\"].bc-input-field');", type),
    "var nativeSetter = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, 'value').set;",
    sprintf("nativeSetter.call(el, '%s');", value),
    "el.dispatchEvent(new Event('input', {bubbles: true}));"
  )
}

#' Set the value of a dropdown element in a Pathverse browser session
#'
#' Locates a `<select>` element by its `id`, sets its value to `option`, and
#' dispatches a `change` event so the framework registers the update.
#'
#' @param session A `ChromoteSession` object, typically created by
#'   [pathverse_new_session()].
#' @param id Unquoted name or string. The `id` attribute of the target
#'   `<select>` element.
#' @param option Unquoted name or string. The `value` attribute of the option
#'   to select.
#'
#' @return The `ChromoteSession` object (invisibly), with a delay applied via
#'   [add_delay()].
#'
#' @examples
#' \dontrun{
#' pathverse_switch_dropdown(session, course_status, published)
#' }
#' 
#' @export

pathverse_switch_dropdown <- function(session, id, option) {
  cmd <- paste(
    sprintf("var sel = document.getElementById('%s');", id),
    sprintf("sel.value = '%s';", option),
    "sel.dispatchEvent(new Event('change', { bubbles: true }));"
  )
  session$Runtime$evaluate(cmd)
  return(add_delay(session))
}
