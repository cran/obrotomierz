\name{obr_datasets}
\alias{obr_datasets}
\alias{obr_files}
\title{List the Datasets and Files}
\description{
\code{obr_datasets()} lists the open datasets with their pages and DOIs.
\code{obr_files()} lists the CSV files that \code{\link{obr_read}} can read.
Both work offline.
}
\usage{
obr_datasets()

obr_files(dataset = NULL)
}
\arguments{
\item{dataset}{optional character vector of dataset names (see the
\code{dataset} column of \code{obr_datasets()}) to keep only their files.}
}
\value{
\code{obr_datasets()}: a data frame with columns \code{dataset},
\code{title}, \code{page} and \code{doi} (the DOI of all versions on
Zenodo; \code{NA} if the dataset has none).

\code{obr_files()}: a data frame with columns \code{dataset}, \code{file},
\code{description} and \code{url}.
}
\examples{
obr_datasets()
obr_files("obligacje")
}
