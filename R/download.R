#' Download the lessons-completed-per-study report from Pathverse
#'
#' Automates a full browser session to log in to the Pathverse admin panel,
#' navigate to the analytics page, configure the lesson completion report for
#' study 583, trigger a CSV download, and move the downloaded file to a
#' specified output directory.
#'
#' @param username Character. The email address used to log in to Pathverse.
#' @param password Character. The password for the Pathverse account.
#' @param study_number The study number for which to extract the report (located in HTML from developer tools)
#' @param outdir Character. Path to the directory where the downloaded CSV
#'   should be saved. Created recursively if it does not exist.
#'
#' @return Character. The full file path of the saved CSV file.
#'
#' @details
#' The function expects the browser to save files to `~/Downloads`, which is
#' the default download location on most systems. If an existing copy of the
#' report is found there before the session begins, it is deleted to avoid
#' ambiguity when locating the newly downloaded file.
#'
#' The report is hardcoded to study `583`. If this needs to be configurable,
#' consider exposing a `study_id` parameter and passing it to the relevant
#' [pathverse_switch_dropdown()] call.
#'
#' @examples
#' \dontrun{
#' path <- pathverse_download_lessons_completed(
#'   username = "user@example.com",
#'   password = "secret",
#'   outdir   = "data/pathverse"
#' )
#' }
#'
#' @seealso [pathverse_new_session()], [pathverse_login()],
#'   [pathverse_navigate()], [pathverse_switch_dropdown()],
#'   [pathverse_click_button()]
#'
#' @export

pathverse_download_lessons_completed <- function(username, password, study_number, outdir) {
  downloads <- file.path(path.expand("~"), "Downloads")
  filename <- "pathverse-lessons-completed-per-study.csv"
  if (file.exists(file.path(downloads, filename))) {
    file.remove(file.path(downloads, filename))
  }
  if (!dir.exists(outdir)) {
    dir.create(outdir, recursive = TRUE)
  }

  session <-
    pathverse_new_session() |>
    pathverse_login(username, password) |>
    pathverse_navigate("analytics") |>
    pathverse_switch_dropdown("selected_lesson_completion_mode", "study") |>
    pathverse_switch_dropdown("selected_lesson_completion_study", study_number) |>
    pathverse_click_button(text = "Download CSV")

  # fmt: skip
  downloaded_file <- list.files(downloads, pattern = filename, full.names = TRUE)
  file.rename(downloaded_file, file.path(outdir, filename))
  return(file.path(outdir, filename))
}


# pathverse_switch_dropdown(session, "selected_study_metric_type", "moduleMetrics")
# pathverse_switch_dropdown(session, "#selected_study_metric_type #selected_study", study_number)
# #selected_study

# cmd <- "
#   var selects = document.querySelectorAll('#selected_study');
#   var nativeSetter = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, 'value').set;
#   selects.forEach(function(sel) {
#     nativeSetter.call(sel, '583');
#     sel.dispatchEvent(new Event('change', { bubbles: true }));
#   });
#   selects.length + ' selects updated';
# "
# session$Runtime$evaluate(cmd)

# cmd <- "
#   var selects = document.querySelectorAll('#selected_study.participant-select');
#   var option = Array.from(sel.options).find(o => o.text === 'leapidstudy+1002@gmail.com');
#   var nativeSetter = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, 'value').set;
#   selects.forEach(function(sel) {
#     nativeSetter.call(sel, option.value);
#     sel.dispatchEvent(new Event('change', { bubbles: true }));
#   });
#   selects.length + ' selects updated';
# "
# session$Runtime$evaluate(cmd)

# pathverse_click_button(session, text = "Download")
