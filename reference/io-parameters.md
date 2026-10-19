# Parse/export analysis parameters

Import analysis parameters from a `.yaml` format file or export an
`AnalysisParameters` object to `.yaml` format.

## Usage

``` r
parseParameters(path)

exportParameters(d, file = "analysis_parameters.yaml")

# S4 method for class 'AnalysisParameters'
exportParameters(d, file = "analysis_parameters.yaml")

# S4 method for class 'Analysis'
exportParameters(d, file = "analysis_parameters.yaml")
```

## Arguments

- path:

  file path of .yaml file to parse

- d:

  S4 object of class AnalysisParameters or Analysis

- file:

  File name and path to export to

## Examples

``` r
## Import analysis parameters
paramFile <- system.file('defaultParameters.yaml',package = 'pretreateR')
p <- parseParameters(paramFile)
p
#> Parameters:
#> pre-treatment
#>  QC
#>      occupancyFilter
#>          cls = class
#>          QCidx = QC
#>          occupancy = 0.6666667
#>      impute
#>          cls = class
#>          QCidx = QC
#>          occupancy = 0.6666667
#>          parallel = variables
#>          seed = 1234
#>      RSDfilter
#>          cls = class
#>          QCidx = QC
#>          RSDthresh = 50
#>      removeQC
#>          cls = class
#>          QCidx = QC
#>  occupancyFilter
#>      maximum
#>          cls = class
#>          occupancy = 0.6666667
#>  impute
#>      class
#>          cls = class
#>          occupancy = 0.6666667
#>          seed = 1234
#>  transform
#>      TICnorm
#> 

if (FALSE) { # \dontrun{
## Export analysis parameters
exportParameters(p,file = 'analysis_parameters.yaml')
} # }
```
