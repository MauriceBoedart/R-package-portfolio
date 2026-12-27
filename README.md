
# BioDataTools

**Tools for Biological Data Analysis and Quality Control**

![Version](https://img.shields.io/badge/version-0.1.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Language](https://img.shields.io/badge/language-R-blue)

## Overview

BioDataTools is an R package developed to support exploratory
data analysis and quality control of biological and experimental
datasets.

The package provides four reusable functions for identifying
missing values, filtering low-variance variables, calculating
descriptive statistics across experimental groups, and
visualizing numerical data distributions.

BioDataTools was developed as part of the Data Science Workflows
portfolio at Hogeschool Utrecht (HU University of Applied Sciences).

The main objective of this package is to support accessible,
reproducible and reusable data analysis workflows within the
life sciences.

## Features

| Function | Description |
|:---------|:------------|
| `check_missing()` | Identifies and summarizes missing values per variable. |
| `remove_low_variance()` | Removes numerical variables with variance equal to or below a specified threshold. |
| `summarize_groups()` | Calculates descriptive statistics for numerical variables across experimental groups. |
| `plot_distribution()` | Generates histograms, density plots and boxplots. |

## Installation

BioDataTools can be installed directly from GitHub using
the devtools package.

```r
# Install devtools if necessary
install.packages("devtools")

# Install BioDataTools
devtools::install_github(
  "MauriceBoedart/R-package-portfolio",
  build_vignettes = TRUE,
  upgrade = "never"
)
```

Load the package:

```r
library(BioDataTools)
```

Check the installed version:

```r
packageVersion("BioDataTools")
```

## Quick start

The following example demonstrates the four functions using
a small simulated biological dataset.

### Create an example dataset

```r
set.seed(42)

biological_data <- data.frame(
  Sample = paste0("S", 1:100),

  Group = rep(
    c("Control", "Treatment"),
    each = 50
  ),

  Gene_A = c(
    rnorm(50, mean = 12, sd = 2),
    rnorm(50, mean = 20, sd = 3)
  ),

  Gene_B = rep(5, 100),

  Gene_C = rnorm(100, mean = 10, sd = 0.05),

  Gene_D = rnorm(100, mean = 15, sd = 2)
)

# Introduce missing values
biological_data$Gene_D[
  c(5, 15, 25, 55, 75)
] <- NA

head(biological_data)
```

This dataset is simulated for demonstration purposes and does
not represent actual biological experimental results.

### 1. Identify missing values

```r
check_missing(biological_data)
```

Returns an overview of missing and non-missing observations
for each variable, including the percentage of missing values.

### 2. Remove low-variance variables

```r
filtered_data <- remove_low_variance(
  biological_data,
  threshold = 0.1
)

names(filtered_data)
```

Removes numerical variables with a variance equal to or below
the specified threshold while retaining non-numerical variables.

### 3. Calculate group-based descriptive statistics

```r
summarize_groups(
  filtered_data,
  group = "Group",
  variable = "Gene_A"
)
```

Calculates the number of non-missing observations, mean,
median, standard deviation, minimum and maximum for each
experimental group.

### 4. Visualize data distributions

```r
plot_distribution(
  filtered_data,
  variable = "Gene_A",
  group = "Group",
  type = "boxplot"
)
```

The function supports three visualization types:

- Histogram (`"histogram"`)
- Density plot (`"density"`)
- Boxplot (`"boxplot"`)

The returned ggplot object can be customized using additional
ggplot2 functions.

```r
plot_distribution(
  filtered_data,
  variable = "Gene_A",
  group = "Group",
  type = "boxplot"
) +
  ggplot2::labs(
    title = "Gene A expression by experimental group",
    x = "Experimental group",
    y = "Simulated expression (arbitrary units)"
  ) +
  ggplot2::theme_classic()
```

## Documentation

All four functions are documented using roxygen2.

Function documentation can be accessed through the R help system.

```r
?check_missing
?remove_low_variance
?summarize_groups
?plot_distribution
```

### Vignette

The package includes a comprehensive vignette titled
*Introduction to BioDataTools*.

The vignette provides a step-by-step demonstration of the
package functionality, including example datasets, code,
tables, visualizations and methodological considerations.

To access the vignette after installation, use:

```r
browseVignettes("BioDataTools")
```

Alternatively:

```r
vignette(
  "BioDataTools",
  package = "BioDataTools"
)
```

## Package structure

```text
R-package-portfolio/
├── R/
│   ├── check_missing.R
│   ├── remove_low_variance.R
│   ├── summarize_groups.R
│   └── plot_distribution.R
├── man/
│   ├── check_missing.Rd
│   ├── remove_low_variance.Rd
│   ├── summarize_groups.Rd
│   └── plot_distribution.Rd
├── vignettes/
│   └── BioDataTools.Rmd
├── DESCRIPTION
├── NAMESPACE
├── LICENSE
├── LICENSE.md
├── README.md
├── R-package.R
├── bioDataTools.Rproj
├── .gitignore
└── .Rbuildignore
```

## Dependencies

The following packages are required for the functionality
of BioDataTools:

- `ggplot2`
- `rlang`

The following packages are used to build the vignette:

- `knitr`
- `rmarkdown`

## Quality control

All four functions were manually verified using example
datasets.

The development version (0.0.0.9000) was checked using:

```r
devtools::check()
```

The package check produced the following results:

| Check | Result |
|:------|-------:|
| Errors | 0 |
| Warnings | 0 |
| Notes | 1 |

The single note was related to the verification of file
timestamps. No errors or warnings were reported by
R CMD check.

Version 0.1.0 was subsequently published on GitHub and
successfully installed, including its documentation
and vignette.

## Limitations

BioDataTools is designed for exploratory data analysis
using conventional data frames.

The following limitations should be considered:

- Missing values are identified but not imputed.
- Variance filtering depends on the measurement scale.
- Numerical metadata may also be affected by variance filtering.
- Descriptive statistics do not establish statistical significance.
- Visual differences do not demonstrate biological significance.
- The package does not perform normalization or differential
  gene expression analysis.

BioDataTools should therefore be considered a supporting
tool for exploratory analysis rather than a complete
bioinformatics workflow.

## Author

**Maurice Boedart**

Life Sciences student  
Specialization: Data Science for Biology  
HU University of Applied Sciences

GitHub: [MauriceBoedart](https://github.com/MauriceBoedart)

## License

BioDataTools is distributed under the MIT License.

See [LICENSE.md](LICENSE.md) for additional information.
