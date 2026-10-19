
setMethod('show',signature = 'AnalysisParameters',
          function(object){
            
            elements <- analysisElements()
            elements <- elements[map_lgl(
              elements,
              ~{length(slot(object,.x)) != 0}) == TRUE]
            names(elements) <- elements
            
            if ('pre-treatment' %in% elements) {
              `pre-treatment` <- slot(object,'pre-treatment')
              `pre-treatment` <- lapply(`pre-treatment`,function(x){
                x <- lapply(x,function(y){
                  if (length(y) > 0) {
                    n <- paste('\t\t\t',names(y),' = ',y,'\n',sep = '')
                    n <- paste(n,collapse = '')
                  } else {
                    n <- ''
                  }
                  return(n)
                })
                x <- paste('\t\t',names(x),'\n',x,sep = '')
                x <- paste(x,collapse = '')
                return(x)
              })
              `pre-treatment` <- paste('\t',
                                       names(`pre-treatment`),
                                       '\n',
                                       `pre-treatment`,
                                       sep = '')
              `pre-treatment` <- paste(`pre-treatment`,collapse = '')
            }
            
            elements <- lapply(elements,function(x){
              get(x)
            })
            elements <- paste(names(elements),elements,sep = '\n')
            cat(yellow('Parameters:'),elements,sep = '\n')
          }
)


setMethod('show',signature = 'Analysis',
          function(object){
            elements <- slotNames(object)
            elements <- elements[4:length(elements)]
            elements <- elements[map_lgl(
              elements, 
              ~{length(slot(object,.x)) != 0}) == TRUE]
            names(elements) <- elements
            
            time <- object@log$analysis
            
            r <- raw(object)
            
            rD <- paste('\t\tNo. samples = ',
                        nSamples(r),
                        '\n',
                        '\t\tNo. features = ',
                        nFeatures(r),
                        '\n',
                        sep = '')
            
            cat('\n',
                blue('pretreateR '),
                bold(red(str_c('v',object@log$packageVersion %>% 
                                 as.character()))),
                yellow('\nAnalysis:\n'),
                '\t',
                time,
                '\n',
                sep = '')
            cat('\n\tRaw Data:\n',rD,sep = '')
            
            if ('pre-treated' %in% elements) {
              time <- object@log$preTreatment
              p <- preTreated(object)
              
              pD <- paste('\t\tNo. samples = ',
                          nSamples(p),
                          '\n',
                          '\t\tNo. features = ',
                          nFeatures(p),
                          '\n',
                          sep = '')
              
              cat('\n\tPre-treated Data:\n','\t\t',time,'\n',pD,sep = '')
            }
            
          }
)

setMethod('show',signature = 'AnalysisData',
          function(object){
            cat('\nAnalysisData object containing:\n\n')
            cat('Samples:',nrow(dat(object)),'\n')
            cat('Features:',ncol(dat(object)),'\n')
            cat('Info:',ncol(sinfo(object)),'\n')
            cat('\n')
          }
)
