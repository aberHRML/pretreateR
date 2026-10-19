
test_that('AnalysisParameters show method works',{
  expect_output(new('AnalysisParameters') %>%
                  print(),'Parameters:')
})

test_that('AnalysisData show method works',{
  expect_output(new('AnalysisData') %>%
                  print(),'AnalysisData object containing:')
})

test_that('Analysis show method works',{
  expect_output(new('Analysis') %>%
                  print(),'Analysis:')
})
