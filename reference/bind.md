# Bind `AnalysisData` objects by row

Bind the rows of AnalysisData objects contained within a list.

## Usage

``` r
bindRows(d)

# S4 method for class 'list'
bindRows(d)
```

## Arguments

- d:

  list object containing S4 objects of class AnalysisData to be bound

## Value

An S4 object of class AnalysisData containg the bound data sets.

## Examples

``` r
library(metaboData)
d <- list(
 negative = analysisData(abr1$neg,abr1$fact),
 positive = analysisData(abr1$pos,abr1$fact)
 )

bindRows(d)
#> 
#> AnalysisData object containing:
#> 
#> Samples: 240 
#> Features: 4000 
#> Info: 9 
#> 
```
