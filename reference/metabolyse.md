# Perform a pre-treatment routine

Apply an ordered sequence of pre-treatment methods.

## Usage

``` r
metabolyse(data, info, parameters = analysisParameters(), verbose = TRUE)

reAnalyse(analysis, parameters = analysisParameters(), verbose = TRUE)

# S4 method for class 'Analysis'
reAnalyse(analysis, parameters = analysisParameters(), verbose = TRUE)
```

## Arguments

- data:

  tibble or data.frame containing data to analyse

- info:

  tibble or data.frame containing data info or meta data

- parameters:

  an object of AnalysisParameters class containing parameters for
  analysis. Default calls
  [`analysisParameters()`](https://aberhrml.github.io/pretreateR/reference/analysisParameters.md)

- verbose:

  should output be printed to the console

- analysis:

  an object of class Analysis containing previous analysis results

## Value

An S4 object of class `Analysis`.

## Details

Routine analyses are those that are often made up of numerous steps
where parameters have likely already been previously established. The
emphasis here is on convenience with as little code as possible
required. In these analyses, the necessary analysis elements, order and
parameters are first prepared and then the analysis routine subsequently
performed in a single step. The `metabolyse` function provides this
utility, where the metabolome data, sample meta information and analysis
parameters are provided. The `reAnalyse` method can be used to perform
further analyses on the results.

## Examples

``` r
library(metaboData)

## Generate analysis parameters
p <- analysisParameters()

## Alter pre-treatment parameters to use different methods
parameters(p,'pre-treatment') <- preTreatmentParameters(
  list(occupancyFilter = 'maximum',
       transform = 'TICnorm')
)

## Change "cls" parameters 
changeParameter(p,'cls') <- 'day'

## Run analysis using a subset of the abr1 negative mode data set
analysis <- metabolyse(abr1$neg[,1:200],
                       abr1$fact,
                       p)
#> 
#> pretreateR  v0.15.4 Mon Oct 19 09:47:40 2026
#> ________________________________________________________________________________
#> Parameters:
#> pre-treatment
#>  occupancyFilter
#>      maximum
#>          cls = day
#>          occupancy = 2/3
#>  transform
#>      TICnorm
#>          refactor = TRUE
#> ________________________________________________________________________________
#> Pre-treatment …
#> Pre-treatment   ✔ [0.1S]
#> ________________________________________________________________________________
#> 
#> Complete! [0.1S]
                       
## Repeat pre-treatment from the raw data with a stricter occupancy filter
changeParameter(p,'occupancy') <- 0.8
analysis <- reAnalyse(analysis, parameters = p)
#> 
#> pretreateR v0.15.4 Mon Oct 19 09:47:40 2026
#> ________________________________________________________________________________
#> Parameters:
#> pre-treatment
#>  occupancyFilter
#>      maximum
#>          cls = day
#>          occupancy = 0.8
#>  transform
#>      TICnorm
#>          refactor = TRUE
#> 
#> ________________________________________________________________________________
#> 
#> Pre-treatment …
#> Pre-treatment   ✔ [0.1S]
#> ________________________________________________________________________________
#> 
#> Complete! [0.1S]
#> 

print(analysis)
#> 
#> pretreateR v0.15.4
#> Analysis:
#>  Mon Oct 19 09:47:40 2026
#> 
#>  Raw Data:
#>      No. samples = 120
#>      No. features = 200
#> 
#>  Pre-treated Data:
#>      Mon Oct 19 09:47:40 2026
#>      No. samples = 120
#>      No. features = 39
```
