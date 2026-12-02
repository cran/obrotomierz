\name{obrotomierz-package}
\alias{obrotomierz-package}
\alias{obrotomierz}
\docType{package}
\title{Open Data on Polish Savings Bonds and Retail Government Bonds}
\description{
Reads the open datasets published by \samp{obrotomierz.pl} under the CC BY
4.0 licence. Each function downloads one CSV file from
\url{https://obrotomierz.pl/dane/} and returns it as a data frame. Column
names are in Polish, as in the published files; every dataset page explains
each column.

Use \code{\link{obr_datasets}} to list the datasets with their DOIs,
\code{\link{obr_files}} to list the files and \code{\link{obr_read}} to read
any of them.
}
\section{Licence of the data}{
The data are published under CC BY 4.0: cite \samp{obrotomierz.pl} and the
dataset (its page or DOI). The package code is under the MIT licence.
}
\seealso{
\url{https://obrotomierz.pl/en/data/api/}
}
\author{
Rafał Błażewski \email{rafal@blazewski.com}
}
\keyword{package}
