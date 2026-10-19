# Plot class occupancy distributions

Plot class occupancy distributions.

## Usage

``` r
plotOccupancy(x, cls = "class", ...)

# S4 method for class 'AnalysisData'
plotOccupancy(x, cls = "class")

# S4 method for class 'Analysis'
plotOccupancy(x, cls = "class", type = "raw")
```

## Arguments

- x:

  S4 object of class `AnalysisData` or `Analysis`

- cls:

  sample information column to use for class labels

- ...:

  arguments to pass to the appropriate method

- type:

  `raw` or `preTreated` data to plot

## Examples

``` r
library(metaboData)

d <- analysisData(abr1$neg,abr1$fact)

## Plot class occupancy distributions
plotOccupancy(d,cls = 'day')
```
