test_that('analysis classes and public APIs are restricted to pre-treatment', {
  expect_identical(analysisElements(), 'pre-treatment')
  expect_identical(slotNames(new('AnalysisParameters')), 'pre-treatment')
  expect_identical(slotNames(new('Analysis')),
                   c('log', 'parameters', 'raw', 'pre-treated'))

  removed <- c('randomForest', 'anova', 'ttest', 'linearRegression',
               'correlations', 'modellingMethods', 'modellingParameters',
               'correlationsParameters', 'getModellingMethods', 'doCorrelations',
               'checkModellingParameters', 'checkCorrelationParameters',
               'importance', 'importanceMetrics', 'explanatoryFeatures',
               'binaryComparisons', 'tune', 'predict', 'metrics', 'predictions',
               'response', 'type', 'mtry', 'proximity', 'mds', 'roc', 'nlda',
               'plotLDA', 'plotSupervisedRF', 'plotUnsupervisedRF',
               'plotMDS', 'plotROC', 'plotMetrics', 'plotImportance',
               'plotExplanatoryHeatmap')
  ns <- asNamespace('pretreateR')
  expect_false(any(removed %in% getNamespaceExports('pretreateR')))
  expect_false(any(vapply(removed, exists, logical(1), envir = ns, inherits = FALSE)))
  for (class in c('RandomForest', 'Univariate', 'LDA')) {
    expect_null(methods::getClassDef(class, where = ns, inherits = FALSE))
  }

  p <- analysisParameters()
  for (element in c('modelling', 'correlations')) {
    expect_error(analysisParameters(element), 'pre-treatment')
    expect_error(parameters(p, element), 'pre-treatment')
    expect_error(parameters(p, element) <- list(), 'pre-treatment')
    expect_error(analysisResults(new('Analysis'), element), 'pre-treatment')
    expect_error(changeParameter(p, 'cls', elements = element) <- 'day',
                 'pre-treatment')
  }
})

test_that('bundled YAML files contain executable pre-treatment steps', {
  for (name in c('defaultParameters.yaml', 'exampleParameters.yaml')) {
    file <- system.file(name, package = 'pretreateR')
    expect_identical(names(yaml::read_yaml(file)), 'pre-treatment')
    p <- parseParameters(file)
    expect_s4_class(p, 'AnalysisParameters')
    expect_silent(pretreateR:::checkPreTreatmentParameters(
      parameters(p, 'pre-treatment')))
  }
})

test_that('YAML rejects removed analysis elements', {
  file <- tempfile(fileext = '.yaml')
  on.exit(unlink(file))
  for (element in c('modelling', 'correlations')) {
    yaml::write_yaml(setNames(list(list()), element), file)
    expect_error(parseParameters(file), 'pre-treatment')
    yaml::write_yaml(setNames(list(list(), list()), c('pre-treatment', element)), file)
    expect_error(parseParameters(file), 'pre-treatment')
  }
})

test_that('YAML preserves repeated steps and vector parameters', {
  file <- tempfile(fileext = '.yaml')
  on.exit(unlink(file))
  p <- analysisParameters()
  parameters(p, 'pre-treatment') <- list(
    remove = list(classes = list(cls = 'class', classes = c('A', 'B'))),
    remove = list(features = list(features = c('f1', 'f2'))))
  yaml::write_yaml(list(`pre-treatment` = setNames(
    parameters(p, 'pre-treatment'), c('remove', 'remove1'))), file)
  expect_equal(parameters(parseParameters(file), 'pre-treatment'),
               parameters(p, 'pre-treatment'))
})
