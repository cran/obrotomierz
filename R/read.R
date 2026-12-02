obr_read <- function(file, dataset = NULL, quiet = TRUE) {
  if (!is.character(file) || length(file) != 1L || is.na(file) || !nzchar(file))
    stop("'file' must be a single file name, for example \"obligacje/emisje\".", call. = FALSE)
  file <- sub("\\.csv$", "", file)
  if (is.null(dataset) && grepl("/", file, fixed = TRUE)) {
    dataset <- sub("/.*$", "", file)
    file <- sub("^.*/", "", file)
  }
  hit <- .obr_files[.obr_files$file == file &
                       (is.null(dataset) | .obr_files$dataset %in% dataset), , drop = FALSE]
  if (nrow(hit) == 0L)
    stop("Unknown file: ", if (!is.null(dataset)) paste0(dataset, "/"), file,
         ". See obr_files().", call. = FALSE)
  if (nrow(hit) > 1L)
    stop("File name '", file, "' exists in several datasets (",
         paste(hit$dataset, collapse = ", "), "); give the dataset too.", call. = FALSE)
  url <- hit$url
  tmp <- tempfile(fileext = ".csv")
  on.exit(unlink(tmp), add = TRUE)
  ok <- tryCatch({
    utils::download.file(url, tmp, mode = "wb", quiet = quiet)
    TRUE
  }, error = function(e) {
    message("Could not download ", url, ": ", conditionMessage(e))
    FALSE
  }, warning = function(w) {
    message("Could not download ", url, ": ", conditionMessage(w))
    FALSE
  })
  if (!ok || !file.exists(tmp) || file.size(tmp) == 0) return(invisible(NULL))
  out <- tryCatch(
    utils::read.csv(tmp, fileEncoding = "UTF-8-BOM", encoding = "UTF-8",
                    stringsAsFactors = FALSE, na.strings = "", check.names = FALSE),
    error = function(e) {
      message("Could not read ", url, ": ", conditionMessage(e))
      NULL
    })
  if (is.null(out)) return(invisible(NULL))
  attr(out, "source") <- url
  out
}

obr_bond_issues <- function() obr_read("obligacje/emisje")
obr_bond_rates <- function() obr_read("obligacje/oprocentowanie")
obr_bond_results <- function() obr_read("obligacje/wyniki-serii")
obr_world_countries <- function() obr_read("obligacje-na-swiecie/panstwa")
obr_world_outstanding <- function() obr_read("obligacje-na-swiecie/obieg")
obr_world_outstanding_series <- function() obr_read("obligacje-na-swiecie/obieg-szereg")
obr_ike_limits <- function() obr_read("limity-ike-ikze/limity")
obr_local_interest <- function() obr_read("odsetki-samorzadow/odsetki")
obr_eu_banks <- function() obr_read("banki-w-europie/banki")
