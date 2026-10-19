# AnalysisData class constructor

Create an AnalysisData S4 object.

## Usage

``` r
analysisData(data, info)
```

## Arguments

- data:

  table containing sample metabolomic data

- info:

  table containing sample meta information

## Value

An S4 object of class Analysis.

## Examples

``` r
library(metaboData)
d <- analysisData(data = abr1$neg,info = abr1$fact)

print(d)
#> 
#> AnalysisData object containing:
#> 
#> Samples: 120 
#> Features: 2000 
#> Info: 9 
#> 
```
