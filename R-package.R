# Select the parent directory for the new package
parent_directory <- choose.dir()

# Define the path of the new R package
package_path <- file.path(
  parent_directory,
  "BioDataTools"
)

# Display the selected path
package_path

# Create a new R package
usethis::create_package(
  path = package_path,
  open = TRUE
)

# Inspect package metadata
cat(readLines("DESCRIPTION"), sep = "\n")

# Inspect the additional R file
cat(readLines("R-package.R"), sep = "\n")

# Add an MIT license to the package
usethis::use_mit_license(
  copyright_holder = "Maurice Boedart"
)

# Exclude the development script from the package build
usethis::use_build_ignore("R-package.R")

# Register ggplot2 as a package dependency
usethis::use_package(
  package = "ggplot2",
  type = "Imports"
)

# Inspect the package metadata
cat(readLines("DESCRIPTION"), sep = "\n")

# Inspect the package build exclusions
cat(readLines(".Rbuildignore"), sep = "\n")

# Inspect the project structure
list.files(all.files = TRUE)

# Load the package in development mode
devtools::load_all()

# Load the package in development mode
devtools::load_all()

# Create an example biological dataset
example_data <- data.frame(
  Sample = c("S01", "S02", "S03", "S04", "S05"),
  Group = c(
    "Control", "Control",
    "Treatment", "Treatment", "Treatment"
  ),
  Expression = c(12.5, NA, 18.3, 21.7, NA),
  Concentration = c(2.1, 2.4, NA, 3.2, 3.5)
)

# Apply the function
check_missing(example_data)

# Test invalid input
check_missing(c(1, 2, 3))


example_data <- data.frame(
  Sample = c("S01", "S02", "S03", "S04"),
  Gene_A = c(10, 20, 30, 40),
  Gene_B = c(5, 5, 5, 5),
  Gene_C = c(12, 12.1, 12.2, 12.3)
)

remove_low_variance(example_data)
remove_low_variance(example_data, threshold = 0.1)

# Create an example biological dataset
group_data <- data.frame(
  Sample = c("S01", "S02", "S03",
             "S04", "S05", "S06"),
  Group = c("Control", "Control", "Treatment",
            "Treatment", "Treatment", "Control"),
  Expression = c(10, 12, 22, 18, 20, 14)
)

# Calculate descriptive statistics
summarize_groups(
  group_data,
  group = "Group",
  variable = "Expression"
)

# Introduce a missing value
group_data$Expression[2] <- NA

# Recalculate descriptive statistics
summarize_groups(
  group_data,
  group = "Group",
  variable = "Expression"
)

# Set a seed for reproducibility
set.seed(42)

# Create an example biological dataset
plot_data <- data.frame(
  Sample = paste0("S", 1:100),
  Group = rep(
    c("Control", "Treatment"),
    each = 50
  ),
  Expression = c(
    rnorm(50, mean = 12, sd = 2),
    rnorm(50, mean = 20, sd = 3)
  )
)

plot_distribution(
  plot_data,
  variable = "Expression",
  type = "histogram",
  bins = 15
)

plot_distribution(
  plot_data,
  variable = "Expression",
  group = "Group",
  type = "density"
)

plot_distribution(
  plot_data,
  variable = "Expression",
  group = "Group",
  type = "boxplot"
)

# Create a package vignette
usethis::use_vignette(
  name = "BioDataTools",
  title = "Introduction to BioDataTools"
)

# Generate the package documentation
devtools::document()

# Build the package vignette
devtools::build_vignettes()

list.files("doc")
