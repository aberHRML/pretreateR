test_that('reAnalyse repeats pre-treatment from the raw data', {
  data <- data.frame(a = 1:6, b = 7:12, c = 13:18)
  info <- data.frame(class = rep(c('A', 'B'), each = 3))
  p <- analysisParameters()
  parameters(p, 'pre-treatment') <- preTreatmentParameters(list(transform = 'TICnorm'))
  analysis <- metabolyse(data, info, p, verbose = FALSE)

  parameters(p, 'pre-treatment') <- preTreatmentParameters(list(transform = 'log10'))
  analysis@log$verbose <- TRUE
  expect_silent(result <- reAnalyse(analysis, p, verbose = FALSE))

  expect_equal(raw(result), analysisData(data, info))
  expect_equal(preTreated(result), transformLog10(analysisData(data, info)))
  expect_equal(parameters(result), p)
  expect_false(result@log$verbose)
  expect_type(result@log$preTreatment, 'character')
})
