.obr_base <- "https://obrotomierz.pl/dane/"

.obr_datasets <- data.frame(
  dataset = c("obligacje", "obligacje-na-swiecie", "limity-ike-ikze",
              "odsetki-samorzadow", "ksiazeczki-mieszkaniowe",
              "banki-w-europie", "banki"),
  title = c(
    "Polish retail treasury savings bonds: issues, interest rates and results of matured series, since 1999",
    "Retail government bonds in 195 countries, with amounts held by individuals in 16 countries",
    "Annual contribution limits for IKE, IKZE, OIPE and PPE since 2004, with legal acts and KNF statistics",
    "Interest earned on cash by Polish local governments, 2024-2025",
    "Polish housing savings books (ksiazeczki mieszkaniowe) and state guarantee premiums",
    "Personal current accounts at banks in the 27 EU countries: fees and opening bonuses",
    "Register of banks operating in Poland (ECB and KNF lists)"),
  page = paste0(.obr_base, c("obligacje", "obligacje-na-swiecie", "limity-ike-ikze",
                             "odsetki-samorzadow", "ksiazeczki-mieszkaniowe",
                             "banki-w-europie", "banki"), "/"),
  doi = c("10.5281/zenodo.23208023", "10.5281/zenodo.23638786",
          "10.5281/zenodo.23949302", "10.5281/zenodo.24101976",
          "10.5281/zenodo.24044067", "10.5281/zenodo.23855547", NA),
  stringsAsFactors = FALSE
)

.obr_files <- data.frame(
  dataset = c(rep("obligacje", 3), rep("obligacje-na-swiecie", 7),
              rep("limity-ike-ikze", 6), rep("odsetki-samorzadow", 3),
              rep("ksiazeczki-mieszkaniowe", 3), "banki-w-europie", "banki"),
  file = c("emisje", "oprocentowanie", "wyniki-serii",
           "panstwa", "produkty", "marze", "obieg", "obieg-szereg",
           "obieg-zrodla", "obieg-legenda",
           "limity", "wplaty-knf", "knf-szereg", "knf-instytucje",
           "knf-wiek-plec", "knf-zrodla",
           "odsetki", "powody", "sprawdzenia",
           "seria-roczna", "wartosci", "zrodla",
           "banki", "banki-w-polsce"),
  description = c(
    "One row per savings bond issue: series, family, term, first-period rate, margin, early redemption fee, sales",
    "Interest rate of every interest period of every issue",
    "Realised result of every matured series: final amount per PLN 100, annual return and return above inflation, before and after tax",
    "All 195 countries: whether and how individuals can buy government bonds at issuance",
    "Retail government bond products by country and how they pay interest",
    "Margins over inflation of inflation-linked retail bonds, by series",
    "Latest amount of retail government bonds outstanding and its share of government debt",
    "Year-end amounts of retail government bonds outstanding since 2001",
    "Sources of the amounts outstanding",
    "Codes and classes used in the amounts outstanding",
    "Annual contribution limit for each account type and year, with the legal act",
    "Accounts, contributions and average contribution per year (KNF)",
    "KNF statistics in long format: date, product, institution type, measure, value",
    "KNF statistics by institution type and year",
    "Number of accounts by sex and age group (KNF)",
    "Sources of the KNF statistics",
    "One row per local government unit and year: interest, cash, indicative rate, class",
    "Codes explaining why a unit has no rate",
    "Manual checks of rates against the unit's own financial statements",
    "Yearly state budget spending on guarantee premiums",
    "Individual values with source, page and quotation",
    "Sources",
    "One row per credit institution on the ECB list: account, fee, opening bonus, conditions",
    "One row per bank operating in Poland"),
  stringsAsFactors = FALSE
)
.obr_files$url <- paste0(.obr_base, .obr_files$dataset, "/", .obr_files$file, ".csv")

obr_datasets <- function() {
  .obr_datasets
}

obr_files <- function(dataset = NULL) {
  out <- .obr_files
  if (!is.null(dataset)) {
    unknown <- setdiff(dataset, .obr_datasets$dataset)
    if (length(unknown)) stop("Unknown dataset: ", paste(unknown, collapse = ", "),
                              ". See obr_datasets().", call. = FALSE)
    out <- out[out$dataset %in% dataset, , drop = FALSE]
  }
  rownames(out) <- NULL
  out
}
