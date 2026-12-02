library(obrotomierz)

# Offline checks: the file list and argument handling.
d <- obr_datasets()
stopifnot(is.data.frame(d), nrow(d) >= 6, !anyDuplicated(d$dataset))
f <- obr_files()
stopifnot(is.data.frame(f), nrow(f) >= 20,
          all(f$dataset %in% d$dataset),
          all(grepl("^https://obrotomierz\\.pl/dane/[a-z-]+/[a-z-]+\\.csv$", f$url)),
          !anyDuplicated(f$url))
stopifnot(all(obr_files("obligacje")$dataset == "obligacje"))
stopifnot(inherits(try(obr_files("nie-ma-takiego"), silent = TRUE), "try-error"))
stopifnot(inherits(try(obr_read("nie-ma-takiego"), silent = TRUE), "try-error"))
stopifnot(inherits(try(obr_read(c("a", "b")), silent = TRUE), "try-error"))

# Online check only when explicitly asked for (never on CRAN).
if (identical(Sys.getenv("OBROTOMIERZ_ONLINE_TESTS"), "true")) {
  x <- obr_read("obligacje/emisje")
  stopifnot(is.data.frame(x), nrow(x) > 1000, "seria" %in% names(x),
            identical(attr(x, "source"), "https://obrotomierz.pl/dane/obligacje/emisje.csv"))
  y <- obr_read("limity", dataset = "limity-ike-ikze")
  stopifnot(is.data.frame(y), "limit_zl" %in% names(y), is.numeric(y$limit_zl))
}
