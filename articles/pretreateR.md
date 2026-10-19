# Introduction

## Introduction

The *pretreateR* package provides methods for metabolomics data
pre-treatment, quality control and diagnostic plotting.

The package also distinguishes between the flexibility and simplicity
required for **exploratory** analyses compared to the convenience needed
for more complex **routine** analyses. This is reflected in the
underlying S4 object-oriented implementations and associated methods
defined within the package. It should be noted that it is useful to
understand the principles involved in using *pretreateR* for exploratory
analyses to aid in extracting and wrangling the results generated from
routine analyses.

The following document will provide an introduction to the basic usage
of the package and includes how to create and use the base classes that
are the foundation of *pretreateR*. This will be focused around the
applications for both exploratory and routine analyses. For more
detailed information on the individual analysis elements see their
associated vignette using:

``` r

browseVignettes('pretreateR')
```

There is also an example quick start analysis vignette provided.

``` r

vignette('quick_start','pretreateR')
```

Any issues, bugs or errors encountered while using the package should be
reported [here](https://github.com/aberHRML/pretreateR/issues).

The examples shown here will use the `abr1` data set from the
[metaboData](https://aberhrml.github.io/metaboData/) package
([`?metaboData::abr1`](https://aberhrml.github.io/metaboData/reference/abr1.html)).
This is a nominal mass flow-injection mass spectrometry (FI-MS)
fingerprinting data set from a plant-pathogen infection time course
experiment. The examples will also include use of the pipe `%>%` from
the [magrittr](https://magrittr.tidyverse.org/) package.

Firstly load the necessary packages:

``` r

library(pretreateR)
library(metaboData)
```

## Parallel processing

The package supports parallel processing using the
[future](https://CRAN.R-project.org/package=future) package.

By default, processing by `pretreateR` will be done sequentially.
However, parallel processing can be activated, prior to analysis, by
specifying a parallel back-end using
[`plan()`](https://future.futureverse.org/reference/plan.html). The
following example specifies using the `multisession` implementation
(multiple background R sessions) with two worker processes.

``` r

plan(future::multisession,workers = 2)
```

See the future package
[documentation](https://CRAN.R-project.org/package=future) for more
information on the types of parallel implementations that are available.

## Exploratory analyses

For exploratory analyses, simple questions of the data need to be
answered quickly, requiring few steps. Key requirements for any tool
used by investigators are that it should be both simple and flexible.

In *pretreateR*, the `AnalysisData` class is the base S4 class that
provides these requirements. The following sections will give an
overview of the basics in constructing and using these objects as the
base for analysis.

### Analysis data

We can firstly construct an `AnalysisData` object which requires two
data tables. The first is the metabolomic data where the columns are the
metabolome features, the rows the sample observations and contains the
abundance values. The second is the sample meta-information where the
row order should match to that of the metabolome data table. Using the
example data, his can be constructed and assigned to the variable `d`
by:

``` r

d <- analysisData(data = abr1$neg,
                  info = abr1$fact)
```

Where `abr1$neg` is the negative ionisation mode data and `abr1$fact` is
the corresponding sample information. By printing `d` we can view some
basic information about our data.

``` r

print(d)
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 120 
    ## Features: 2000 
    ## Info: 9

We can also return the numbers of samples and numbers of features
respectively using the following:

``` r

nSamples(d)
```

    ## [1] 120

``` r

nFeatures(d)
```

    ## [1] 2000

The data table can be extracted using the `dat` method:

``` r

dat(d)
```

    ## # A tibble: 120 × 2,000
    ##       N1    N2    N3    N4    N5    N6    N7    N8    N9   N10   N11   N12   N13
    ##    <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
    ##  1     0     0     0     0     0     0     0     0     0     0     0     0     0
    ##  2     0     0     0     0     0     0     0     0     0     0     0     0     0
    ##  3     0     0     0     0     0     0     0     0     0     0     0     0     0
    ##  4     0     0     0     0     0     0     0     0     0     0     0     0     0
    ##  5     0     0     0     0     0     0     0     0     0     0     0     0     0
    ##  6     0     0     0     0     0     0     0     0     0     0     0     0     0
    ##  7     0     0     0     0     0     0     0     0     0     0     0     0     0
    ##  8     0     0     0     0     0     0     0     0     0     0     0     0     0
    ##  9     0     0     0     0     0     0     0     0     0     0     0     0     0
    ## 10     0     0     0     0     0     0     0     0     0     0     0     0     0
    ## # ℹ 110 more rows
    ## # ℹ 1,987 more variables: N14 <dbl>, N15 <dbl>, N16 <dbl>, N17 <dbl>,
    ## #   N18 <dbl>, N19 <dbl>, N20 <dbl>, N21 <dbl>, N22 <dbl>, N23 <dbl>,
    ## #   N24 <dbl>, N25 <dbl>, N26 <dbl>, N27 <dbl>, N28 <dbl>, N29 <dbl>,
    ## #   N30 <dbl>, N31 <dbl>, N32 <dbl>, N33 <dbl>, N34 <dbl>, N35 <dbl>,
    ## #   N36 <dbl>, N37 <dbl>, N38 <dbl>, N39 <dbl>, N40 <dbl>, N41 <dbl>,
    ## #   N42 <dbl>, N43 <dbl>, N44 <dbl>, N45 <dbl>, N46 <dbl>, N47 <dbl>, …

Or alternatively, can be used to assign a new data table:

``` r

dat(d) <- abr1$pos
d
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 120 
    ## Features: 2000 
    ## Info: 9

The sample information table can be extracted using the `sinfo` method:

``` r

sinfo(d)
```

    ## # A tibble: 120 × 9
    ##    injorder pathcdf              filecdf name.org remark name    rep day   class
    ##       <int> <fct>                <fct>   <fct>    <fct>  <fct> <int> <fct> <int>
    ##  1        1 C:/Xcalibur/ANDI-LT… 01.cdf  12_2     ok     12_2      2 2         2
    ##  2        2 C:/Xcalibur/ANDI-LT… 02.cdf  13_3     ok     13_4      3 3         3
    ##  3        3 C:/Xcalibur/ANDI-LT… 03.cdf  15_4     ok     15_5      5 4         4
    ##  4        4 C:/Xcalibur/ANDI-LT… 04.cdf  12_1     ok     12_2      2 1         1
    ##  5        5 C:/Xcalibur/ANDI-LT… 05.cdf  12_2     ok     12_2      2 2         2
    ##  6        6 C:/Xcalibur/ANDI-LT… 06.cdf  11_1     ok     11_2      1 1         1
    ##  7        7 C:/Xcalibur/ANDI-LT… 07.cdf  14_2     ok     14_3      4 2         2
    ##  8        8 C:/Xcalibur/ANDI-LT… 08.cdf  11_4     ok     11_5      1 4         4
    ##  9        9 C:/Xcalibur/ANDI-LT… 09.cdf  13_H     ok     13_H      3 H         6
    ## 10       10 C:/Xcalibur/ANDI-LT… 10.cdf  15_H     ok     15_H      5 H         6
    ## # ℹ 110 more rows

And similarly used to assign a new sample information table:

``` r

sinfo(d) <- abr1$fact[,1:2]
d
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 120 
    ## Features: 2000 
    ## Info: 2

### Sample information

There are a number of methods that provide utility for querying and
altering the sample information within an `AnalysisData` object. These
methods are all named with the prefix `cls` and include:

- `clsAdd`
- `clsArrange`
- `clsAvailable`
- `clsExtract`
- `clsRemove`
- `clsRename`
- `clsReplace`

The names of the available sample information columns can be shown using
[`clsAvailable()`](https://aberhrml.github.io/pretreateR/reference/cls.md).

``` r

clsAvailable(d)
```

    ## [1] "injorder" "pathcdf"  "filecdf"  "name.org" "remark"   "name"     "rep"     
    ## [8] "day"      "class"

A given column can be extracted using
[`clsExtract()`](https://aberhrml.github.io/pretreateR/reference/cls.md).
Here, the `day` column is extracted.

``` r

clsExtract(d,cls = 'day')
```

    ##   [1] 2 3 4 1 2 1 2 4 H H 4 5 1 2 H 5 3 3 2 H 4 3 5 4 H H 3 H H 1 1 1 5 5 3 4 H
    ##  [38] 1 5 5 1 2 4 3 2 4 3 2 5 4 4 H 3 4 2 4 4 1 5 4 4 1 1 H 3 2 H 3 3 1 2 H H 2
    ##  [75] 3 5 3 2 5 2 4 3 H 2 3 2 1 1 4 5 3 2 1 H 5 2 4 H 1 4 4 1 1 5 H 5 1 3 3 5 5
    ## [112] 5 3 2 5 H 5 H 2 1
    ## Levels: 1 2 3 4 5 H

Sample class frequencies could then be computed.

``` r

clsExtract(d,cls = 'day') %>%
  table()
```

    ## .
    ##  1  2  3  4  5  H 
    ## 20 20 20 20 20 20

It can be seen that there are 20 samples available in each class.

Another example is the addition of a new sample information column. In
the following, a column called `new_class` will be added with all
samples labelled `1`.

``` r

d <- clsAdd(d,cls = 'new_class',value = rep(1,nSamples(d)))
clsAvailable(d)
```

    ##  [1] "injorder"  "pathcdf"   "filecdf"   "name.org"  "remark"    "name"     
    ##  [7] "rep"       "day"       "class"     "new_class"

### Keeping / removing samples or features

Samples or features can easily be kept or removed from an `AnalysisData`
object as is most convenient.

Below can be seen the first 6 sample indexes in the `injorder` column of
the sample information.

``` r

samples <- d %>%
  clsExtract(cls = 'injorder') %>%
  head()

print(samples)
```

    ## [1] 1 2 3 4 5 6

Only these samples could be kept using:

``` r

d %>%
  keepSamples(idx = 'injorder',samples = samples)
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 6 
    ## Features: 2000 
    ## Info: 10

Or removed using:

``` r

d %>%
  removeSamples(idx = 'injorder',samples = samples)
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 114 
    ## Features: 2000 
    ## Info: 10

The process is very similar for keeping or removing specific metabolome
features from the data table. Below can be seen the first 6 feature
names in the data table.

``` r

feat <- d %>%
  features() %>%
  head()

print(feat)
```

    ## [1] "N1" "N2" "N3" "N4" "N5" "N6"

Only these features can be kept using:

``` r

d %>%
  keepFeatures(features = feat)
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 120 
    ## Features: 6 
    ## Info: 10

Or to remove these features:

``` r

d %>%
  removeFeatures(features = feat)
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 120 
    ## Features: 1994 
    ## Info: 10

## Routine analyses

Routine analyses are those that are often made up of numerous steps
where parameters have likely already been previously established. The
emphasis here is on convenience with as little code as possible
required. In these analyses, the necessary analysis elements, order and
parameters are first prepared and then the analysis routine subsequently
performed in a single step. This section will introduce how this type of
analysis can be performed using *pretreateR* and will include four main
topics:

- analysis parameter selection
- performing an analysis
- performing a re-analysis
- extracting analysis results

### Analysis parameters

Parameter selection is the fundamental aspect for performing routine
analyses using *pretreateR* and will be the step requiring the most
input from the user. The parameters for an analysis are stored in an S4
object of class `AnalysisParameters` containing the relevant parameters
of the selected analysis elements.

The parameters have been named so that they denote the same
functionality commonly across all analysis element methods. **Discussion
of the specific parameters can be found withing the vignettes of the
relevant analysis elements.** These can be accessed using:

``` r

browseVignettes('pretreateR')
```

There are several ways to specify the parameters to use for analysis.
The first is programatically and the second is through the use of the
YAML format.

#### Programatic specification

The available analysis elements can be shown using:

``` r

analysisElements()
```

    ## [1] "pre-treatment"

The
[`analysisParameters()`](https://aberhrml.github.io/pretreateR/reference/analysisParameters.md)
function can be used to create an `AnalysisParameters` object containing
the default parameters. For example, the code below will return default
parameters for all the *pretreateR* analysis elements.

``` r

p <- analysisParameters()
p
```

    ## Parameters:
    ## pre-treatment
    ##  QC
    ##      occupancyFilter
    ##          cls = class
    ##          QCidx = QC
    ##          occupancy = 2/3
    ##      impute
    ##          cls = class
    ##          QCidx = QC
    ##          occupancy = 2/3
    ##          parallel = variables
    ##          seed = 1234
    ##      RSDfilter
    ##          cls = class
    ##          QCidx = QC
    ##          RSDthresh = 50
    ##      removeQC
    ##          cls = class
    ##          QCidx = QC
    ##  occupancyFilter
    ##      maximum
    ##          cls = class
    ##          occupancy = 2/3
    ##  impute
    ##      class
    ##          cls = class
    ##          occupancy = 2/3
    ##          seed = 1234
    ##  transform
    ##      TICnorm
    ##          refactor = TRUE

Pre-treatment parameters can also be selected explicitly:

``` r

p <- analysisParameters('pre-treatment')
p
```

    ## Parameters:
    ## pre-treatment
    ##  QC
    ##      occupancyFilter
    ##          cls = class
    ##          QCidx = QC
    ##          occupancy = 2/3
    ##      impute
    ##          cls = class
    ##          QCidx = QC
    ##          occupancy = 2/3
    ##          parallel = variables
    ##          seed = 1234
    ##      RSDfilter
    ##          cls = class
    ##          QCidx = QC
    ##          RSDthresh = 50
    ##      removeQC
    ##          cls = class
    ##          QCidx = QC
    ##  occupancyFilter
    ##      maximum
    ##          cls = class
    ##          occupancy = 2/3
    ##  impute
    ##      class
    ##          cls = class
    ##          occupancy = 2/3
    ##          seed = 1234
    ##  transform
    ##      TICnorm
    ##          refactor = TRUE

The `changeParameter()` function can be used to uniformly change these
parameters across all of the selected methods. The example below changes
the defaults of all the parameters named `cls` from the default `class`
to `day`.

``` r

p <- analysisParameters()
changeParameter(p,'cls') <- 'day'
p
```

    ## Parameters:
    ## pre-treatment
    ##  QC
    ##      occupancyFilter
    ##          cls = day
    ##          QCidx = QC
    ##          occupancy = 2/3
    ##      impute
    ##          cls = day
    ##          QCidx = QC
    ##          occupancy = 2/3
    ##          parallel = variables
    ##          seed = 1234
    ##      RSDfilter
    ##          cls = day
    ##          QCidx = QC
    ##          RSDthresh = 50
    ##      removeQC
    ##          cls = day
    ##          QCidx = QC
    ##  occupancyFilter
    ##      maximum
    ##          cls = day
    ##          occupancy = 2/3
    ##  impute
    ##      class
    ##          cls = day
    ##          occupancy = 2/3
    ##          seed = 1234
    ##  transform
    ##      TICnorm
    ##          refactor = TRUE

Alternatively the parameters of a specific analysis elements can be
targeted using the `elements` argument. The following will only alter
the `cls` parameter back to `class` for the pre-treatment element
parameters:

``` r

changeParameter(p,'cls',elements = 'pre-treatment') <- 'class'
```

Parameters can be extracted from the `AnalysisParameters` class using
the
[`parameters()`](https://aberhrml.github.io/pretreateR/reference/parameters.md)
function for a specified element.

``` r

parameters(p,'pre-treatment')
```

    ## $QC
    ## $QC$occupancyFilter
    ## $QC$occupancyFilter$cls
    ## [1] "class"
    ## 
    ## $QC$occupancyFilter$QCidx
    ## [1] "QC"
    ## 
    ## $QC$occupancyFilter$occupancy
    ## 2/3
    ## 
    ## 
    ## $QC$impute
    ## $QC$impute$cls
    ## [1] "class"
    ## 
    ## $QC$impute$QCidx
    ## [1] "QC"
    ## 
    ## $QC$impute$occupancy
    ## 2/3
    ## 
    ## $QC$impute$parallel
    ## [1] "variables"
    ## 
    ## $QC$impute$seed
    ## [1] 1234
    ## 
    ## 
    ## $QC$RSDfilter
    ## $QC$RSDfilter$cls
    ## [1] "class"
    ## 
    ## $QC$RSDfilter$QCidx
    ## [1] "QC"
    ## 
    ## $QC$RSDfilter$RSDthresh
    ## [1] 50
    ## 
    ## 
    ## $QC$removeQC
    ## $QC$removeQC$cls
    ## [1] "class"
    ## 
    ## $QC$removeQC$QCidx
    ## [1] "QC"
    ## 
    ## 
    ## 
    ## $occupancyFilter
    ## $occupancyFilter$maximum
    ## $occupancyFilter$maximum$cls
    ## [1] "class"
    ## 
    ## $occupancyFilter$maximum$occupancy
    ## 2/3
    ## 
    ## 
    ## 
    ## $impute
    ## $impute$class
    ## $impute$class$cls
    ## [1] "class"
    ## 
    ## $impute$class$occupancy
    ## 2/3
    ## 
    ## $impute$class$seed
    ## [1] 1234
    ## 
    ## 
    ## 
    ## $transform
    ## $transform$TICnorm
    ## $transform$TICnorm$refactor
    ## [1] TRUE

The
[`preTreatmentParameters()`](https://aberhrml.github.io/pretreateR/reference/pre-treatment-parameters.md)
function returns default parameters for selected pre-treatment methods.

``` r

preTreatmentParameters(list(occupancyFilter = 'maximum', transform = 'TICnorm'))
```

    ## $occupancyFilter
    ## $occupancyFilter$maximum
    ## $occupancyFilter$maximum$cls
    ## [1] "class"
    ## 
    ## $occupancyFilter$maximum$occupancy
    ## 2/3
    ## 
    ## 
    ## 
    ## $transform
    ## $transform$TICnorm
    ## $transform$TICnorm$refactor
    ## [1] TRUE

Refer to the documentation (`?`) of each function for sepecific usage
details.

The parameters returned by this function can be assigned to an
`AnalysisParameters` object, again using
[`parameters()`](https://aberhrml.github.io/pretreateR/reference/parameters.md)’

``` r

parameters(p,'pre-treatment') <- preTreatmentParameters(
  list(
    occupancyFilter = 'maximum',
    transform = 'TICnorm'
      )
  )
```

#### YAML specification

Due to the relatively complex structure of the parameters needed for
analyses containing many components, it is also possible to specify
analysis parameters using the YAML file format. YAML parameter files
(.yaml) can be parsed using the
[`parseParameters()`](https://aberhrml.github.io/pretreateR/reference/io-parameters.md)
function. The example below shows the YAML specification for the
defaults returned by
[`analysisParameters()`](https://aberhrml.github.io/pretreateR/reference/analysisParameters.md).

``` yaml
pre-treatment:
  QC:
    occupancyFilter:
      cls: class
      QCidx: QC
      occupancy: 0.6666667
    impute:
      cls: class
      QCidx: QC
      occupancy: 0.6666667
      parallel: variables
      seed: 1234.0
    RSDfilter:
      cls: class
      QCidx: QC
      RSDthresh: 50.0
    removeQC:
      cls: class
      QCidx: QC
  occupancyFilter:
    maximum:
      cls: class
      occupancy: 0.6666667
  impute:
    class:
      cls: class
      occupancy: 0.6666667
      seed: 1234.0
  transform:
    TICnorm: {}
```

This can be passed directly into an `AnalysisParameters` object using
the following:

``` r

paramFile <- system.file('defaultParameters.yaml',package = 'pretreateR')
p <- parseParameters(paramFile)
```

For more complex pre-treatment situations such as the following:

``` yaml
pre-treatment:
  remove:
    samples:
      idx: fileOrder
      samples: 1
  remove1:
    classes:
      cls: day
      classes:
      - H
      - 1
  occupancyFilter:
    maximum:
      cls: class
      occupancy: 0.667
  transform:
    TICnorm: ~
```

Where multiple steps of the same method needed (here is `remove`), these
are numbered sequentially. Where multiple values also need to be
provided to a particular argument (e.g. `classes = c('H','1')`), these
should be supplied as a hyphenated list.

Existing `AnalysisParameters` objects can also be exported to YAML
format as shown below:

``` r

p <- analysisParameters()
exportParameters(p,file = 'analysis_parameters.yaml')
```

### Performing an analysis

The analysis is performed in a single step using the
[`metabolyse()`](https://aberhrml.github.io/pretreateR/reference/metabolyse.md)
function. This accepts the metabolomic data, the sample information and
the analysis parameters.

The metabolomic data table of abundance values where the columns are the
metabolome features and the rows are each sample observation. Similarly,
the sample meta-information table should consist of the observations as
rows and the meta information as columns. **The order of the observation
rows of the sample information table should be concordant with the rows
in the metabolomics data table.**

We can run an example analysis using the `abr1` data set by first
generating the default parameters for pre-treatment.

``` r

p <- analysisParameters('pre-treatment')
```

Custom pre-treatment parameters can then be specified to only inlude
occupancy filtering and total ion count normalisation.

``` r

parameters(p,'pre-treatment') <- preTreatmentParameters(
  list(
  occupancyFilter = 'maximum',
  transform = 'TICnorm')
)
```

Next the `cls` parameters can be changed to use the `day` sample
information column throughout the analysis.

``` r

changeParameter(p,'cls') <- 'day'
```

Finally, the analysis can be run in a single step. Here only the fist
200 features of the negative ionisation mode data are specified to
reduce the analysis time needed for this example.

``` r

analysis <- metabolyse(abr1$neg[,1:200],abr1$fact,p)
```

    ## 
    ## pretreateR  v0.15.4 Mon Oct 19 09:48:42 2026

    ## ________________________________________________________________________________

    ## Parameters:
    ## pre-treatment
    ##  occupancyFilter
    ##      maximum
    ##          cls = day
    ##          occupancy = 2/3
    ##  transform
    ##      TICnorm
    ##          refactor = TRUE

    ## ________________________________________________________________________________

    ## Pre-treatment …Pre-treatment     ✔ [0.1S]
    ## ________________________________________________________________________________
    ## 
    ## Complete! [0.1S]

The `analysis` object containing the analysis results can be printed to
provide some basic information about the results of the analysis.

``` r

print(analysis)
```

    ## 
    ## pretreateR v0.15.4
    ## Analysis:
    ##     Mon Oct 19 09:48:42 2026
    ## 
    ##  Raw Data:
    ##      No. samples = 120
    ##      No. features = 200
    ## 
    ##  Pre-treated Data:
    ##      Mon Oct 19 09:48:42 2026
    ##      No. samples = 120
    ##      No. features = 48

### Performing a re-analysis

There are likely to be occasions where an analysis will need to be
re-analysed using a new set of parameters. This can be achieved using
the
[`reAnalyse()`](https://aberhrml.github.io/pretreateR/reference/metabolyse.md)
function.

A re-analysis repeats pre-treatment from the original raw data using the
supplied parameters. For example, increase the occupancy threshold:

``` r

changeParameter(p,'occupancy') <- 0.8
analysis <- reAnalyse(analysis,p)
```

    ## 
    ## pretreateR v0.15.4 Mon Oct 19 09:48:42 2026
    ## ________________________________________________________________________________
    ## Parameters:
    ## pre-treatment
    ##  occupancyFilter
    ##      maximum
    ##          cls = day
    ##          occupancy = 0.8
    ##  transform
    ##      TICnorm
    ##          refactor = TRUE
    ## 
    ## ________________________________________________________________________________

    ## Pre-treatment …Pre-treatment     ✔ [0.1S]

    ## ________________________________________________________________________________
    ## 
    ## Complete! [0.1S]

``` r

print(analysis)
```

    ## 
    ## pretreateR v0.15.4
    ## Analysis:
    ##     Mon Oct 19 09:48:42 2026
    ## 
    ##  Raw Data:
    ##      No. samples = 120
    ##      No. features = 200
    ## 
    ##  Pre-treated Data:
    ##      Mon Oct 19 09:48:42 2026
    ##      No. samples = 120
    ##      No. features = 39

### Extracting analysis results

An analysis performed by
[`metabolyse()`](https://aberhrml.github.io/pretreateR/reference/metabolyse.md)
returns an S4 object of class `Analysis`. There are a number of ways of
extracting analysis results from this object.

Similarly to the `AnalysisData` class, the
[`dat()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
and
[`sinfo()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
functions can be used to extract the metabolomics data or sample
information tables directly for either the `raw` or `pre-treated` data.

For example, to extract the pre-treated metabolomics data from our
object `analysis`:

``` r

dat(analysis,type = 'pre-treated')
```

    ## # A tibble: 120 × 39
    ##     N113  N115  N117   N118  N119  N127  N130  N131   N132    N133  N134  N135
    ##    <dbl> <dbl> <dbl>  <dbl> <dbl> <dbl> <dbl> <dbl>  <dbl>   <dbl> <dbl> <dbl>
    ##  1 10.4  0     0.270 0      2.58  52.0      0 0      0.564  51.8    5.78  17.1
    ##  2 18.2  1.25  1.65  0      2.31  13.8      0 0      1.60  437.    21.3  133. 
    ##  3 15.0  0.966 4.34  0.0999 8.97   0        0 1.05   1.74  239.    19.7  222. 
    ##  4 12.8  0     0     0      0.260 13.6      0 0.205  0.829  12.9   19.4  177. 
    ##  5 16.9  0     0     0      0     10.6      0 0      0      45.9   15.8   14.2
    ##  6  7.29 0     0.398 0.522  0.851  3.32     0 0      1.24    1.88  11.6   75.0
    ##  7 18.8  0     1.83  0      0.704  9.67     0 0     21.2    60.3   15.1   38.5
    ##  8 12.6  3.78  2.30  0.245  6.77   4.65     0 0      3.44  532.    11.1   82.1
    ##  9  2.19 0.301 1.31  0.301  0     98.1      0 0      2.58  108.    10.5  116. 
    ## 10 14.5  0.685 3.31  0      1.35   1.71     0 0      3.83    0.636  6.56  43.6
    ## # ℹ 110 more rows
    ## # ℹ 27 more variables: N137 <dbl>, N139 <dbl>, N143 <dbl>, N145 <dbl>,
    ## #   N146 <dbl>, N147 <dbl>, N149 <dbl>, N153 <dbl>, N155 <dbl>, N157 <dbl>,
    ## #   N161 <dbl>, N163 <dbl>, N165 <dbl>, N169 <dbl>, N170 <dbl>, N171 <dbl>,
    ## #   N173 <dbl>, N174 <dbl>, N175 <dbl>, N179 <dbl>, N187 <dbl>, N191 <dbl>,
    ## #   N192 <dbl>, N193 <dbl>, N195 <dbl>, N196 <dbl>, N198 <dbl>

Or to extract the raw sample information:

``` r

sinfo(analysis,type = 'raw')
```

    ## # A tibble: 120 × 9
    ##    injorder pathcdf              filecdf name.org remark name    rep day   class
    ##       <int> <fct>                <fct>   <fct>    <fct>  <fct> <int> <fct> <int>
    ##  1        1 C:/Xcalibur/ANDI-LT… 01.cdf  12_2     ok     12_2      2 2         2
    ##  2        2 C:/Xcalibur/ANDI-LT… 02.cdf  13_3     ok     13_4      3 3         3
    ##  3        3 C:/Xcalibur/ANDI-LT… 03.cdf  15_4     ok     15_5      5 4         4
    ##  4        4 C:/Xcalibur/ANDI-LT… 04.cdf  12_1     ok     12_2      2 1         1
    ##  5        5 C:/Xcalibur/ANDI-LT… 05.cdf  12_2     ok     12_2      2 2         2
    ##  6        6 C:/Xcalibur/ANDI-LT… 06.cdf  11_1     ok     11_2      1 1         1
    ##  7        7 C:/Xcalibur/ANDI-LT… 07.cdf  14_2     ok     14_3      4 2         2
    ##  8        8 C:/Xcalibur/ANDI-LT… 08.cdf  11_4     ok     11_5      1 4         4
    ##  9        9 C:/Xcalibur/ANDI-LT… 09.cdf  13_H     ok     13_H      3 H         6
    ## 10       10 C:/Xcalibur/ANDI-LT… 10.cdf  15_H     ok     15_H      5 H         6
    ## # ℹ 110 more rows

Alternatively the `raw` or `preTreated` functions can be used to extract
the `AnalysisData` class objects containing both the metabolomics data
and sample information for the raw and pre-treated data respectively.

``` r

raw(analysis)
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 120 
    ## Features: 200 
    ## Info: 9

``` r

preTreated(analysis)
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 120 
    ## Features: 39 
    ## Info: 9

Lastly the `analysisResults` function can be used to extract the results
of any of the analysis elements. The following will extract the
pre-treated data:

``` r

analysisResults(analysis,element = 'pre-treatment')
```

    ## 
    ## AnalysisData object containing:
    ## 
    ## Samples: 120 
    ## Features: 39 
    ## Info: 9
