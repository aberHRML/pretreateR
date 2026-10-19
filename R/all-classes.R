#' AnalysisData S4 class
#' @rdname AnalysisData-class
#' @description An S4 class for metabolomic data and sample meta information.
#' @slot data sample metabolomic data
#' @slot info sample meta information
#' @export

setClass('AnalysisData',
         slots = list(
           data = 'tbl_df',
           info = 'tbl_df'
         ),
         prototype = list(data = tibble(),info = tibble())
)

setValidity('AnalysisData',function(object){
  
  data <- dat(object)
  info <- sinfo(object)
  
  if (nrow(data) != nrow(info)) {
    'Number of rows in data should match number of rows in sample information!'
  } else {
    TRUE
  }
})

#' AnalysisParameters S4 class
#' @rdname AnalysisParameters-class
#' @description An S4 class to store pre-treatment parameters.
#' @slot pre-treatment list containing parameters for data pre-treatment
#'@export

setClass('AnalysisParameters',
         slots = list(
           `pre-treatment` = 'list'
         ),
         prototype = list(
           `pre-treatment` = list()
         ))

#' Analysis S4 class
#' @rdname Analysis-class
#' @description An S4 class to store raw data and pre-treatment results.
#' @slot log list containing analysis dates and time
#' @slot parameters class AnalysisParameters containing the analysis parameters
#' @slot raw list containing info and raw data
#' @slot pre-treated list containing preTreated info and raw data 
#'@export

setClass('Analysis',
         slots = list(
           log = 'list',
           parameters = 'AnalysisParameters',
           raw = 'AnalysisData',
           `pre-treated` = 'AnalysisData'
         ),
         prototype = list(
           log = list(packageVersion =  packageVersion('pretreateR') %>%
                        as.character(),
                      analysis = date(),
                      verbose = TRUE)
         )
)
