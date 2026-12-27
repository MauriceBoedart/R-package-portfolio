#' Summarize Numerical Variables by Group
#'
#' Calculates descriptive statistics for a numerical variable
#' across experimental groups. This function supports exploratory
#' data analysis of biological and experimental datasets.
#'
#' @param data A data frame containing experimental observations.
#' @param group A character string specifying the grouping column.
#' @param variable A character string specifying the numerical
#' variable to summarize.
#'
#' @return A data frame containing one row per observed group
#' and the following columns:
#' \describe{
#'   \item{group}{Name of the experimental group.}
#'   \item{n}{Number of non-missing observations.}
#'   \item{mean}{Arithmetic mean.}
#'   \item{median}{Median value.}
#'   \item{sd}{Sample standard deviation.}
#'   \item{min}{Minimum observed value.}
#'   \item{max}{Maximum observed value.}
#' }
#'
#' @details
#' Missing numerical values are excluded from the calculations.
#' Observations without a group assignment are excluded.
#' Groups containing only missing numerical values return zero
#' observations and NA for all descriptive statistics.
#' Standard deviation is NA when fewer than two non-missing
#' observations are available.
#'
#' @examples
#' example_data <- data.frame(
#'   Group = c("Control", "Control", "Control",
#'             "Treatment", "Treatment", "Treatment"),
#'   Expression = c(10, 12, 14, 18, 20, 22)
#' )
#'
#' summarize_groups(
#'   example_data,
#'   group = "Group",
#'   variable = "Expression"
#' )
#'
#' @export
summarize_groups <- function(data, group, variable) {
  
  # Check whether the input is a data frame
  if (!is.data.frame(data)) {
    stop("Input must be a data frame.")
  }
  
  # Check whether observations are available
  if (nrow(data) == 0) {
    stop("The data frame must contain at least one row.")
  }
  
  # Validate the grouping column
  if (!is.character(group) ||
      length(group) != 1 ||
      is.na(group) ||
      !group %in% names(data)) {
    stop("Group must be a valid column name.")
  }
  
  # Validate the numerical variable
  if (!is.character(variable) ||
      length(variable) != 1 ||
      is.na(variable) ||
      !variable %in% names(data)) {
    stop("Variable must be a valid column name.")
  }
  
  # Check whether the selected variable is numerical
  if (!is.numeric(data[[variable]])) {
    stop("The selected variable must be numerical.")
  }
  
  # Check whether group assignments are available
  if (all(is.na(data[[group]]))) {
    stop("No valid group assignments are available.")
  }
  
  # Split numerical observations into experimental groups
  grouped_data <- split(
    data[[variable]],
    data[[group]],
    drop = TRUE
  )
  
  # Calculate descriptive statistics for each group
  group_statistics <- lapply(
    names(grouped_data),
    function(group_name) {
      
      # Extract observations from the current group
      values <- grouped_data[[group_name]]
      
      # Remove missing observations
      values <- values[!is.na(values)]
      
      # Calculate the number of available observations
      n <- length(values)
      
      # Handle groups without valid numerical observations
      if (n == 0) {
        return(data.frame(
          group = group_name,
          n = 0,
          mean = NA_real_,
          median = NA_real_,
          sd = NA_real_,
          min = NA_real_,
          max = NA_real_
        ))
      }
      
      # Calculate descriptive statistics
      data.frame(
        group = group_name,
        n = n,
        mean = mean(values),
        median = stats::median(values),
        sd = stats::sd(values),
        min = min(values),
        max = max(values)
      )
    }
  )
  
  # Combine the group summaries into one data frame
  result <- do.call(rbind, group_statistics)
  
  # Reset row names
  rownames(result) <- NULL
  
  # Return the summary
  return(result)
}