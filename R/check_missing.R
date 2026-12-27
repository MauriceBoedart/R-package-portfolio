#' Check Missing Values in a Data Frame
#'
#' Calculates the number and percentage of missing values for each
#' variable in a data frame. This function supports initial quality
#' control of biological and experimental datasets without modifying
#' the original data.
#'
#' @param data A data frame containing at least one row and one column.
#'
#' @return A data frame containing the following columns:
#' \describe{
#'   \item{variable}{Name of the variable.}
#'   \item{n_total}{Total number of observations.}
#'   \item{n_missing}{Number of missing values.}
#'   \item{n_complete}{Number of non-missing values.}
#'   \item{pct_missing}{Percentage of missing values.}
#' }
#'
#' @details
#' Missing values are identified using `is.na()`. Both `NA` and
#' `NaN` are treated as missing values. Empty strings and custom
#' missing-value codes, such as -999, are not treated as missing.
#' The original data frame is not modified.
#'
#' @examples
#' example_data <- data.frame(
#'   Sample = c("S01", "S02", "S03"),
#'   Expression = c(12.5, NA, 18.3),
#'   Concentration = c(2.1, 2.4, NA)
#' )
#'
#' check_missing(example_data)
#'
#' @export
check_missing <- function(data) {
  
  # Check whether the input is a data frame
  if (!is.data.frame(data)) {
    stop("Input must be a data frame.")
  }
  
  # Check whether the data frame contains observations
  if (nrow(data) == 0) {
    stop("The data frame must contain at least one row.")
  }
  
  # Check whether the data frame contains variables
  if (ncol(data) == 0) {
    stop("The data frame must contain at least one column.")
  }
  
  # Calculate the total number of observations
  n_total <- nrow(data)
  
  # Calculate the number of missing values per variable
  n_missing <- colSums(is.na(data))
  
  # Calculate the number of complete observations
  n_complete <- n_total - n_missing
  
  # Calculate the percentage of missing values
  pct_missing <- (n_missing / n_total) * 100
  
  # Create a summary data frame
  result <- data.frame(
    variable = names(data),
    n_total = n_total,
    n_missing = n_missing,
    n_complete = n_complete,
    pct_missing = pct_missing,
    row.names = NULL
  )
  
  # Return the summary
  return(result)
}