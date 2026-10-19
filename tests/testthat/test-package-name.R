test_that('renamed package supplies its metadata and bundled resources', {
  expect_identical(unname(getNamespaceName(environment(metabolyse))), 'pretreateR')
  expect_identical(utils::packageDescription('pretreateR')$Package, 'pretreateR')
  expect_identical(new('Analysis')@log$packageVersion,
                   as.character(utils::packageVersion('pretreateR')))
  expect_true(file.exists(system.file('defaultParameters.yaml', package = 'pretreateR')))
})

test_that('analysis and re-analysis display the renamed package', {
  p <- analysisParameters()
  parameters(p, 'pre-treatment') <- preTreatmentParameters(list(transform = 'TICnorm'))
  data <- data.frame(a = 1:6, b = 7:12)
  info <- data.frame(class = rep(c('A', 'B'), each = 3))

  expect_message(analysis <- metabolyse(data, info, p), 'pretreateR')
  expect_output(print(analysis), 'pretreateR')
  expect_output(result <- reAnalyse(analysis, p), 'pretreateR')
  expect_equal(preTreated(result), preTreated(analysis))
  expect_identical(result@log$packageVersion,
                   as.character(utils::packageVersion('pretreateR')))
})
