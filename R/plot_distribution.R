#' Visualize the Distribution of Numerical Data
#'
#' Creates a histogram, density plot or boxplot for a numerical
#' variable in a data frame. Observations can optionally be
#' grouped by an experimental grouping variable.
#'
#' @param data A data frame containing experimental observations.
#' @param variable A character string specifying the numerical
#' variable to visualize.
#' @param group An optional character string specifying the
#' grouping column. Defaults to NULL.
#' @param type A character string specifying the plot type:
#' "histogram", "density" or "boxplot". Defaults to "histogram".
#' @param bins A positive integer specifying the number of bins
#' used in the histogram. Defaults to 30.
#'
#' @return A ggplot object representing the distribution of
#' the selected numerical variable.
#'
#' @details
#' Missing and non-finite numerical values are excluded.
#' When a grouping variable is provided, observations without
#' a group assignment are also excluded.
#' Density plots require at least two valid observations per group.
#' The original data frame is not modified.
#'
#' @examples
#' example_data <- data.frame(
#'   Group = c("Control", "Control", "Control",
#'             "Treatment", "Treatment", "Treatment"),
#'   Expression = c(10, 12, 14, 18, 20, 22)
#' )
#'
#' plot_distribution(example_data, variable = "Expression")
#'
#' plot_distribution(
#'   example_data,
#'   variable = "Expression",
#'   group = "Group",
#'   type = "boxplot"
#' )
#'
#' @importFrom rlang .data
#' @export
plot_distribution <- function(
    data,
    variable,
    group = NULL,
    type = "histogram",
    bins = 30) {
  
  # Check whether the input is a data frame
  if (!is.data.frame(data)) {
    stop("Input must be a data frame.")
  }
  
  # Check whether observations are available
  if (nrow(data) == 0) {
    stop("The data frame must contain at least one row.")
  }
  
  # Validate the selected variable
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
  
  # Validate the optional grouping column
  if (!is.null(group)) {
    if (!is.character(group) ||
        length(group) != 1 ||
        is.na(group) ||
        !group %in% names(data)) {
      stop("Group must be a valid column name.")
    }
  }
  
  # Validate the selected plot type
  type <- match.arg(
    type,
    choices = c("histogram", "density", "boxplot")
  )
  
  # Validate the number of histogram bins
  if (!is.numeric(bins) ||
      length(bins) != 1 ||
      !is.finite(bins) ||
      bins < 1 ||
      bins != floor(bins)) {
    stop("Bins must be a positive integer.")
  }
  
  # Create a data frame for visualization
  plot_data <- data.frame(
    value = data[[variable]]
  )
  
  # Add group information when provided
  if (!is.null(group)) {
    plot_data$group <- factor(data[[group]])
  } else {
    plot_data$group <- factor("All observations")
  }
  
  # Remove missing and non-finite observations
  plot_data <- plot_data[
    is.finite(plot_data$value) &
      !is.na(plot_data$group),
    ,
    drop = FALSE
  ]
  
  # Remove unused group levels
  plot_data$group <- droplevels(plot_data$group)
  
  # Check whether valid observations remain
  if (nrow(plot_data) == 0) {
    stop("No valid observations are available.")
  }
  
  # Check whether density estimation is possible
  if (type == "density" &&
      any(table(plot_data$group) < 2)) {
    stop("Density plots require at least two observations per group.")
  }
  
  # Create a histogram
  if (type == "histogram") {
    
    plot <- ggplot2::ggplot(
      plot_data,
      ggplot2::aes(
        x = .data$value,
        fill = .data$group
      )
    ) +
      ggplot2::geom_histogram(
        bins = bins,
        alpha = 0.6,
        position = "identity",
        colour = "white"
      ) +
      ggplot2::labs(
        x = variable,
        y = "Frequency"
      )
  }
  
  # Create a density plot
  if (type == "density") {
    
    plot <- ggplot2::ggplot(
      plot_data,
      ggplot2::aes(
        x = .data$value,
        fill = .data$group,
        colour = .data$group
      )
    ) +
      ggplot2::geom_density(alpha = 0.3) +
      ggplot2::labs(
        x = variable,
        y = "Density"
      )
  }
  
  # Create a boxplot
  if (type == "boxplot") {
    
    plot <- ggplot2::ggplot(
      plot_data,
      ggplot2::aes(
        x = .data$group,
        y = .data$value,
        fill = .data$group
      )
    ) +
      ggplot2::geom_boxplot(alpha = 0.7) +
      ggplot2::labs(
        x = group,
        y = variable
      )
  }
  
  # Apply a consistent layout
  plot <- plot +
    ggplot2::theme_minimal() +
    ggplot2::labs(
      title = paste("Distribution of", variable),
      fill = group
    )
  
  # Add a colour label only when colour is mapped
  if (type == "density") {
    plot <- plot +
      ggplot2::labs(colour = group)
  }
  
  # Remove unnecessary legends
  if (is.null(group) || type == "boxplot") {
    plot <- plot +
      ggplot2::theme(legend.position = "none")
  }
  
  # Return the ggplot object
  return(plot)
}