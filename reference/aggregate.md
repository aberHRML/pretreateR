# Sample aggregation

Aggregation of sample features based on a grouping variable.

## Usage

``` r
aggregateMean(d, cls = "class")

# S4 method for class 'AnalysisData'
aggregateMean(d, cls = "class")

aggregateMedian(d, cls = "class")

# S4 method for class 'AnalysisData'
aggregateMedian(d, cls = "class")

aggregateSum(d, cls = "class")

# S4 method for class 'AnalysisData'
aggregateSum(d, cls = "class")
```

## Arguments

- d:

  S4 object of class `AnalysisData`

- cls:

  info columns across which to aggregate the data

## Value

An S4 object of class `AnalysisData` containing the aggregated data.

## Details

Sample aggregation allows the electronic pooling of sample features
based on a grouping variable. This is useful in situations such as the
presence of technical replicates that can be aggregated to reduce the
effects of pseudo replication.

## Methods

- `aggregateMean`: Aggregate sample features to the group mean.

- `aggregateMedian`: Aggregate sample features to the group median.

- `aggregateSum`: Aggregate sample features to the group total.

## Examples

``` r
## Each of the following examples shows the application of the aggregation method and then 
## a Principle Component Analysis is plotted to show it's effect on the data structure.

## Initial example data preparation
library(metaboData)

d <- analysisData(abr1$neg[,200:300],abr1$fact) %>% 
 occupancyMaximum(occupancy = 2/3)

d %>% 
 plotPCA(cls = 'day')
#> Warning: `scale_fill_ptol()` was deprecated in ggthemes 7.0.0.
#> ℹ This palette is the 12-colour qualitative scheme from Paul Tol's 2012
#>   technical note. He has revised his schemes since; the current ones are at
#>   <https://sronpersonalpages.nl/~pault/>.
#> ℹ The khroma package tracks those revisions. The closest successor to this
#>   palette is `khroma::colour("muted")`, or `khroma::scale_colour_muted()` for a
#>   ggplot2 scale.
#> ℹ The deprecated feature was likely used in the pretreateR package.
#>   Please report the issue at <https://github.com/aberHRML/pretreateR/issues>.

 
## Mean aggregation
d %>% 
 aggregateMean(cls = c('day','class')) %>% 
 plotPCA(cls = 'day',ellipses = FALSE)

 
## Median aggregation
d %>% 
 aggregateMedian(cls = c('day','class')) %>% 
 plotPCA(cls = 'day',ellipses = FALSE)

 
## Sum aggregation
d %>% 
 aggregateSum(cls = c('day','class')) %>% 
 plotPCA(cls = 'day',ellipses = FALSE)
```
