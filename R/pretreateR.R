#' @importFrom cli console_width
#' @importFrom crayon blue bold green red yellow
#' @importFrom doFuture registerDoFuture
#' @importFrom dplyr across arrange arrange_all bind_cols bind_rows desc distinct filter full_join group_by group_by_all group_by_at left_join mutate n pull rename select summarise ungroup
#' @importFrom furrr furrr_options future_map
#' @importFrom future plan
#' @importFrom ggplot2 aes coord_fixed element_blank element_line element_text geom_boxplot geom_density geom_hline geom_line geom_point geom_vline ggplot ggtitle guides labs scale_colour_manual scale_fill_manual scale_shape_manual stat_ellipse theme theme_bw xlab
#' @importFrom ggrepel geom_text_repel
#' @importFrom ggthemes ptol_pal scale_colour_ptol scale_fill_ptol
#' @importFrom lubridate seconds_to_period
#' @importFrom magrittr %>% set_names
#' @importFrom methods is new slot slot<- slotNames
#' @importFrom missForest missForest
#' @importFrom purrr map map_chr map_dbl map_df map_dfc map_lgl walk
#' @importFrom rlang := sym
#' @importFrom stats median prcomp sd
#' @importFrom stringr str_c str_remove_all
#' @importFrom tibble as_tibble deframe rowid_to_column tibble
#' @importFrom tidyr drop_na gather spread
#' @importFrom tidyselect all_of
#' @importFrom utils capture.output packageVersion
#' @importFrom yaml read_yaml write_yaml
#' @importFrom patchwork plot_layout
#' @keywords internal
NULL


globalVariables(
  c('.', '.data', 'Feature', 'Occupancy', 'Intensity', 'Label', 'RSD',
    'Index', 'TIC', 'batch', 'correction', 'Class', 'Mean', 'SD',
    'Sample', 'N', 'Frequency', 'cs', 'ID')
)
