# Package index

## Analysis S4 classes

- [`Analysis-class`](https://aberhrml.github.io/pretreateR/reference/Analysis-class.md)
  : Analysis S4 class

- [`AnalysisData-class`](https://aberhrml.github.io/pretreateR/reference/AnalysisData-class.md)
  : AnalysisData S4 class

- [`metabolyse()`](https://aberhrml.github.io/pretreateR/reference/metabolyse.md)
  [`reAnalyse()`](https://aberhrml.github.io/pretreateR/reference/metabolyse.md)
  : Perform a pre-treatment routine

- [`analysisData()`](https://aberhrml.github.io/pretreateR/reference/analysisData.md)
  : AnalysisData class constructor

- [`dat()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`` `dat<-`() ``](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`sinfo()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`` `sinfo<-`() ``](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`raw()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`` `raw<-`() ``](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`preTreated()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`` `preTreated<-`() ``](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`features()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`nSamples()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`nFeatures()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  [`analysisResults()`](https://aberhrml.github.io/pretreateR/reference/analysis-accessors.md)
  :

  `AnalysisData` and `Analysis` class accessors

- [`clsAdd()`](https://aberhrml.github.io/pretreateR/reference/cls.md)
  [`clsArrange()`](https://aberhrml.github.io/pretreateR/reference/cls.md)
  [`clsAvailable()`](https://aberhrml.github.io/pretreateR/reference/cls.md)
  [`clsExtract()`](https://aberhrml.github.io/pretreateR/reference/cls.md)
  [`clsRemove()`](https://aberhrml.github.io/pretreateR/reference/cls.md)
  [`clsRename()`](https://aberhrml.github.io/pretreateR/reference/cls.md)
  [`clsReplace()`](https://aberhrml.github.io/pretreateR/reference/cls.md)
  : Sample meta information wrangling

## Analysis parameters

- [`AnalysisParameters-class`](https://aberhrml.github.io/pretreateR/reference/AnalysisParameters-class.md)
  : AnalysisParameters S4 class

- [`analysisElements()`](https://aberhrml.github.io/pretreateR/reference/analysisElements.md)
  : Analysis elements

- [`analysisParameters()`](https://aberhrml.github.io/pretreateR/reference/analysisParameters.md)
  :

  Create an `AnalysisParameters` S4 class object

- [`parameters()`](https://aberhrml.github.io/pretreateR/reference/parameters.md)
  [`` `parameters<-`() ``](https://aberhrml.github.io/pretreateR/reference/parameters.md)
  : Get or set analysis parameters

- [`` `changeParameter<-`() ``](https://aberhrml.github.io/pretreateR/reference/changeParameter.md)
  : Change analysis parameters

- [`parseParameters()`](https://aberhrml.github.io/pretreateR/reference/io-parameters.md)
  [`exportParameters()`](https://aberhrml.github.io/pretreateR/reference/io-parameters.md)
  : Parse/export analysis parameters

- [`preTreatmentElements()`](https://aberhrml.github.io/pretreateR/reference/pre-treatment-parameters.md)
  [`preTreatmentMethods()`](https://aberhrml.github.io/pretreateR/reference/pre-treatment-parameters.md)
  [`preTreatmentParameters()`](https://aberhrml.github.io/pretreateR/reference/pre-treatment-parameters.md)
  : Pre-treatment parameters

## Pre-treatment

- [`aggregateMean()`](https://aberhrml.github.io/pretreateR/reference/aggregate.md)
  [`aggregateMedian()`](https://aberhrml.github.io/pretreateR/reference/aggregate.md)
  [`aggregateSum()`](https://aberhrml.github.io/pretreateR/reference/aggregate.md)
  : Sample aggregation
- [`correctionCenter()`](https://aberhrml.github.io/pretreateR/reference/correction.md)
  : Batch/block correction
- [`imputeAll()`](https://aberhrml.github.io/pretreateR/reference/impute.md)
  [`imputeClass()`](https://aberhrml.github.io/pretreateR/reference/impute.md)
  : Missing data imputation
- [`keepClasses()`](https://aberhrml.github.io/pretreateR/reference/keep.md)
  [`keepFeatures()`](https://aberhrml.github.io/pretreateR/reference/keep.md)
  [`keepSamples()`](https://aberhrml.github.io/pretreateR/reference/keep.md)
  : Keep samples, classes or features
- [`occupancyMaximum()`](https://aberhrml.github.io/pretreateR/reference/occupancyFilter.md)
  [`occupancyMinimum()`](https://aberhrml.github.io/pretreateR/reference/occupancyFilter.md)
  : Feature occupancy filtering
- [`QCimpute()`](https://aberhrml.github.io/pretreateR/reference/QC.md)
  [`QCoccupancy()`](https://aberhrml.github.io/pretreateR/reference/QC.md)
  [`QCremove()`](https://aberhrml.github.io/pretreateR/reference/QC.md)
  [`QCrsdFilter()`](https://aberhrml.github.io/pretreateR/reference/QC.md)
  : Quality control (QC) sample treatments
- [`removeClasses()`](https://aberhrml.github.io/pretreateR/reference/remove.md)
  [`removeFeatures()`](https://aberhrml.github.io/pretreateR/reference/remove.md)
  [`removeSamples()`](https://aberhrml.github.io/pretreateR/reference/remove.md)
  : Remove samples, classes or features
- [`transformArcSine()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformAuto()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformCenter()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformLevel()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformLn()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformLog10()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformPareto()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformPercent()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformRange()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformSQRT()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformTICnorm()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  [`transformVast()`](https://aberhrml.github.io/pretreateR/reference/transform.md)
  : Scaling, transformation and normalisation methods

## Plotting

- [`plotFeature()`](https://aberhrml.github.io/pretreateR/reference/plotFeature.md)
  : Plot a feature
- [`plotOccupancy()`](https://aberhrml.github.io/pretreateR/reference/plotOccupancy.md)
  : Plot class occupancy distributions
- [`plotRSD()`](https://aberhrml.github.io/pretreateR/reference/plotRSD.md)
  : Plot RSD distributions
- [`plotTIC()`](https://aberhrml.github.io/pretreateR/reference/plotTIC.md)
  : Plot sample total ion counts
- [`plotPCA()`](https://aberhrml.github.io/pretreateR/reference/plotPCA.md)
  : Principle Component Analysis plot

## Miscellaneous

- [`bindRows()`](https://aberhrml.github.io/pretreateR/reference/bind.md)
  :

  Bind `AnalysisData` objects by row

- [`split()`](https://aberhrml.github.io/pretreateR/reference/split.md)
  :

  Split an `AnalysisData` object

- [`rsd()`](https://aberhrml.github.io/pretreateR/reference/rsd.md) :
  Calculate feature relative standard deviations

- [`occupancy()`](https://aberhrml.github.io/pretreateR/reference/occupancy.md)
  : Calculate feature class occupancies
