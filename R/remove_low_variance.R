#' Remove Low-Variance Variables
#'
#' Removes numerical variables with a variance equal to or below
#' a specified threshold. This function supports data preprocessing
#' and feature selection in biological and experimental datasets.
#'
#' @param data A data frame containing at least two rows and one column.
#' @param threshold A non-negative numerical value specifying the
#' variance threshold. Defaults to 0.
#'
#' @return A data frame containing the retained variables.
#'
#' @details
#' Variance is calculated using `stats::var()` with missing values
#' removed. Non-numerical variables are retained.
#' Variables with insufficient non-missing observations to calculate
#' variance are also retained.
#' The original data frame is not modified.
#'
#' @examples
#' example_data <- data.frame(
#'   Sample = c("S01", "S02", "S03", "S04"),
#'   Gene_A = c(10, 20, 30, 40),
#'   Gene_B = c(5, 5, 5, 5),
#'   Gene_C = c(12, 12.1, 12.2, 12.3)
#' )
#'
#' remove_low_variance(example_data)
#' remove_low_variance(example_data, threshold = 0.1)
#'
#' @export
remove_low_variance <- function(data, threshold = 0) {
  
  # Check whether the input is a data frame
  if (!is.data.frame(data)) {
    stop("Input must be a data frame.")
  }
  
  # Check whether sufficient observations are available
  if (nrow(data) < 2) {
    stop("The data frame must contain at least two rows.")
  }
  
  # Check whether the data frame contains variables
  if (ncol(data) == 0) {
    stop("The data frame must contain at least one column.")
  }
  
  # Validate the variance threshold
  if (!is.numeric(threshold) ||
      length(threshold) != 1 ||
      !is.finite(threshold) ||
      threshold < 0) {
    stop("Threshold must be a finite non-negative number.")
  }
  
  # Determine which variables should be retained
  keep_columns <- vapply(data, function(column) {
    
    # Retain non-numerical variables
    if (!is.numeric(column)) {
      return(TRUE)
    }
    
    # Calculate variance while ignoring missing values
    column_variance <- stats::var(column, na.rm = TRUE)
    
    # Retain variables with undefined variance
    if (is.na(column_variance)) {
      return(TRUE)
    }
    
    # Retain variables above the variance threshold
    return(column_variance > threshold)
    
  }, FUN.VALUE = logical(1))
  
  # Select the retained variables
  result <- data[, keep_columns, drop = FALSE]
  
  # Return the filtered data frame
  return(result)
}