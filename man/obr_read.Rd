\name{obr_read}
\alias{obr_read}
\alias{obr_bond_issues}
\alias{obr_bond_rates}
\alias{obr_bond_results}
\alias{obr_world_countries}
\alias{obr_world_outstanding}
\alias{obr_world_outstanding_series}
\alias{obr_ike_limits}
\alias{obr_local_interest}
\alias{obr_eu_banks}
\title{Read a Dataset File}
\description{
Downloads one CSV file of an \samp{obrotomierz.pl} dataset and returns it as
a data frame. The shortcut functions read the most used files.
}
\usage{
obr_read(file, dataset = NULL, quiet = TRUE)

obr_bond_issues()
obr_bond_rates()
obr_bond_results()
obr_world_countries()
obr_world_outstanding()
obr_world_outstanding_series()
obr_ike_limits()
obr_local_interest()
obr_eu_banks()
}
\arguments{
\item{file}{file name as in \code{\link{obr_files}}, either alone
(\code{"emisje"}) or with the dataset (\code{"obligacje/emisje"}); a
trailing \code{.csv} is ignored.}
\item{dataset}{optional dataset name, needed only when the file name alone
is ambiguous.}
\item{quiet}{passed to \code{\link[utils]{download.file}}.}
}
\details{
The shortcuts read these files:
\itemize{
\item \code{obr_bond_issues()}: \code{obligacje/emisje}, every Polish retail
treasury savings bond issue since 1999;
\item \code{obr_bond_rates()}: \code{obligacje/oprocentowanie}, the rate of
every interest period;
\item \code{obr_bond_results()}: \code{obligacje/wyniki-serii}, the
realised result of every matured series, before and after tax;
\item \code{obr_world_countries()}: \code{obligacje-na-swiecie/panstwa},
all 195 countries and whether individuals can buy government bonds at
issuance;
\item \code{obr_world_outstanding()} and
\code{obr_world_outstanding_series()}: \code{obieg} and
\code{obieg-szereg}, amounts held by individuals and their share of
government debt;
\item \code{obr_ike_limits()}: \code{limity-ike-ikze/limity}, annual
contribution limits with legal acts;
\item \code{obr_local_interest()}: \code{odsetki-samorzadow/odsetki},
interest earned on cash by Polish local governments;
\item \code{obr_eu_banks()}: \code{banki-w-europie/banki}, personal
accounts, fees and opening bonuses at EU banks.
}
The files always contain the latest version of each dataset. Earlier
versions are archived on Zenodo (see \code{\link{obr_datasets}}).
}
\value{
A data frame with the columns of the file (names in Polish, explained on
the dataset page) and the attribute \code{"source"} holding the URL. If
the file cannot be downloaded, a message is shown and \code{NULL} is
returned invisibly.
}
\examples{
\donttest{
issues <- obr_read("obligacje/emisje")
if (!is.null(issues)) head(issues[, c("seria", "rodzina", "marza_pct")])
}
}
