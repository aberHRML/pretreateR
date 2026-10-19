# Quick start example analysis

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

The
[`clsAvailable()`](https://aberhrml.github.io/pretreateR/reference/cls.md)
function can be used to identify the columns available in our
meta-information table.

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
  transformTICnorm() %>% 
  transformLog10()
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
#> Warning: `scale_colour_ptol()` was deprecated in ggthemes 7.0.0.
#> ℹ This palette is the 12-colour qualitative scheme from Paul Tol's 2012
#>   technical note. He has revised his schemes since; the current ones are at
#>   <https://sronpersonalpages.nl/~pault/>.
#> ℹ The khroma package tracks those revisions. The closest successor to this
#>   palette is `khroma::colour("muted")`, or `khroma::scale_colour_muted()` for a
#>   ggplot2 scale.
#> ℹ The deprecated feature was likely used in the pretreateR package.
#>   Please report the issue at <https://github.com/aberHRML/pretreateR/issues>.
#> This warning is displayed once per session.
#> Call `lifecycle::last_lifecycle_warnings()` to see where this warning was
#> generated.
#> Warning: `scale_fill_ptol()` was deprecated in ggthemes 7.0.0.
#> ℹ This palette is the 12-colour qualitative scheme from Paul Tol's 2012
#>   technical note. He has revised his schemes since; the current ones are at
#>   <https://sronpersonalpages.nl/~pault/>.
#> ℹ The khroma package tracks those revisions. The closest successor to this
#>   palette is `khroma::colour("muted")`, or `khroma::scale_colour_muted()` for a
#>   ggplot2 scale.
#> ℹ The deprecated feature was likely used in the pretreateR package.
#>   Please report the issue at <https://github.com/aberHRML/pretreateR/issues>.
#> This warning is displayed once per session.
#> Call `lifecycle::last_lifecycle_warnings()` to see where this warning was
#> generated.
```

![](quick_start_files/figure-html/pca-1.png)

Individual features can also be inspected after pre-treatment.

``` r

plotFeature(d,feature = 'N341',cls = 'day')
```

![](quick_start_files/figure-html/feature_plot-1.png)

For a reusable routine, define the steps and pass them to
[`metabolyse()`](https://aberhrml.github.io/pretreateR/reference/metabolyse.md).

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
