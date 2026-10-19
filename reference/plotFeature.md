# Plot a feature

Plot the trend of a feature.

## Usage

``` r
plotFeature(analysis, feature, cls = "class", label = NULL, labelSize = 2, ...)

# S4 method for class 'AnalysisData'
plotFeature(analysis, feature, cls = "class", label = NULL, labelSize = 2)

# S4 method for class 'Analysis'
plotFeature(
  analysis,
  feature,
  cls = "class",
  label = NULL,
  labelSize = 2,
  type = c("pre-treated", "raw")
)
```

## Arguments

- analysis:

  an object of class `AnalysisData` or“ Analysis\`

- feature:

  feature name to plot

- cls:

  information column to use for class labels

- label:

  information column to use for sample labels

- labelSize:

  sample label size

- ...:

  arguments to pass to the appropriate method

- type:

  `raw` or `pre-treated` data to plot

## Examples

``` r
d <- analysisData(metaboData::abr1$neg,
                  metaboData::abr1$fact)

## Plot a categorical response variable
plotFeature(d,'N133',cls = 'day')


## Plot a continuous response variable
plotFeature(d,'N133',cls = 'injorder')
#> Warning: `ptol_pal()` was deprecated in ggthemes 7.0.0.
#> ℹ This palette is the 12-colour qualitative scheme from Paul Tol's 2012
#>   technical note. He has revised his schemes since; the current ones are at
#>   <https://sronpersonalpages.nl/~pault/>.
#> ℹ The khroma package tracks those revisions. The closest successor to this
#>   palette is `khroma::colour("muted")`, or `khroma::scale_colour_muted()` for a
#>   ggplot2 scale.
#> ℹ The deprecated feature was likely used in the pretreateR package.
#>   Please report the issue at <https://github.com/aberHRML/pretreateR/issues>.
```
