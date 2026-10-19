
<!-- README.md is generated from README.Rmd. Please edit that file -->

# pretreateR

<!-- badges: start -->

[![Lifecycle:
stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable)
[![R-CMD-check](https://github.com/aberHRML/pretreateR/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/aberHRML/pretreateR/actions/workflows/R-CMD-check.yaml)
[![Test
coverage](https://raw.githubusercontent.com/aberHRML/pretreateR/coverage/coverage.svg)](https://github.com/aberHRML/pretreateR/actions/workflows/test-coverage.yaml)
[![license](https://img.shields.io/badge/license-GNU%20GPL%20v3.0-blue.svg)](https://github.com/aberHRML/pretreateR/blob/main/DESCRIPTION)
[![GitHub
release](https://img.shields.io/github/release/aberHRML/pretreateR.svg)](https://GitHub.com/aberHRML/pretreateR/releases/)
<!-- badges: end -->

> **A tool kit for pre-treatment and quality control of metabolomics
> data.**

## Overview

This package provides metabolomics data filtering, missing-value
imputation, normalisation, scaling, sample aggregation, batch correction
and quality control. It also provides diagnostic plots and reusable
pre-treatment routines.

## Installation

The `pretreateR` package can be installed from GitHub using the
following:

``` r
remotes::install_github('aberHRML/pretreateR')
```

The package documentation can be browsed online at
<https://aberhrml.github.io/pretreateR/>; however, if users want to
compile the vignettes locally, the following can be used.

``` r
remotes::install_github('aberHRML/pretreateR',build_vignettes = TRUE,dependencies = TRUE)
```

## Learn more

The package documentation can be browsed online at
<https://aberhrml.github.io/pretreateR/>.

If this is your first time using `pretreateR` see the
[Introduction](https://aberhrml.github.io/pretreateR/articles/pretreateR.html)
vignette or the quick start analysis below for information on how to get
started.

If you believe you’ve found a bug in `pretreateR`, please file a bug
(and, if possible, a [reproducible
example](https://reprex.tidyverse.org)) at
<https://github.com/aberHRML/pretreateR/issues>.

## Quick start example analysis

This example analysis will use the `abr1` data set from the
[metaboData](https://aberhrml.github.io/metaboData/) package. It is
nominal mass flow-injection mass spectrometry (FI-MS) fingerprinting
data from a plant-pathogen infection time course experiment. The
analysis will also include use of the pipe `%>%` from the
[magrittr](https://magrittr.tidyverse.org/) package. First load the
necessary packages.

``` r
library(pretreateR)
library(metaboData)
```

For this example we will use only the negative acquisition mode data
(`abr1$neg`) and sample meta-information (`abr1$fact`). Create an
`AnalysisData` class object using the following:

``` r
d <- analysisData(abr1$neg,abr1$fact)
```

The data includes 120 samples and 2000 mass spectral features as shown
below.

``` r
d
#>
#> AnalysisData object containing:
#>
#> Samples: 120
#> Features: 2000
#> Info: 9
```

The `clsAvailable()` function can be used to identify the columns
available in our meta-information table.

``` r
clsAvailable(d)
#> [1] "injorder" "pathcdf"  "filecdf"  "name.org" "remark"   "name"     "rep"
#> [8] "day"      "class"
```

For this analysis, we will be using the infection time course class
information contained in the `day` column. This can be extracted and the
class frequencies tabulated using the following:

``` r
d %>%
  clsExtract(cls = 'day') %>%
  table()
#> .
#>  1  2  3  4  5  H
#> 20 20 20 20 20 20
```

As can be seen above, the experiment is made up of six infection time
point classes that includes a healthy control class (`H`) and five day
infection time points (`1-5`), each with 20 replicates.

For data pre-treatment prior to statistical analysis, a two-thirds
maximum class occupancy filter can be applied. Features where the
maximum proportion of non-missing data per class is above two-thirds are
retained. A total ion count normalisation will also be applied.

``` r
d <- d %>%
  occupancyMaximum(cls = 'day', occupancy = 2/3) %>%
  transformTICnorm()
```

``` r
d
#>
#> AnalysisData object containing:
#>
#> Samples: 120
#> Features: 1760
#> Info: 9
```

This has reduced the data set to 1760 relevant features.

PCA can help inspect the structure of the pre-treated data and identify
unusual samples.

``` r
plotPCA(d,cls = 'day',xAxis = 'PC1',yAxis = 'PC2')
```

<img src="man/figures/README-pca-1.png" alt="" style="display: block; margin: auto;" />

Individual features can also be inspected after pre-treatment.

``` r
plotFeature(d,feature = 'N341',cls = 'day')
```

<img src="man/figures/README-feature_plot-1.png" alt="" style="display: block; margin: auto;" />

For a reusable routine, define the steps and pass them to
`metabolyse()`.

``` r
p <- analysisParameters()
parameters(p,'pre-treatment') <- preTreatmentParameters(
  list(occupancyFilter = 'maximum', transform = 'TICnorm')
)
changeParameter(p,'cls') <- 'day'
analysis <- metabolyse(abr1$neg,abr1$fact,p,verbose = FALSE)
preTreated(analysis)
#>
#> AnalysisData object containing:
#>
#> Samples: 120
#> Features: 1760
#> Info: 9
```
