
library(dplyr)
library(tidyr)
library(rjson)
library(tibble)
library(purrr)
library(tidyverse)

INPUT_DIR = 'input'

ALL_POTENTIAL_SURVEY_SITE_PREDICTORS = 'all_potential_survey_square_clusters.csv'
ALL_SITE_PREDICTORS = "all-habitats-clusters.csv"
CLUSTER_JSON = 'clusters.json'

input_file = function(filename) {
  paste('.', INPUT_DIR, filename, sep = '/')
}

read_input_csv = function(filename) {
  read_csv(input_file(filename), show_col_types = F)
}

read_input_json = function(filename) {
  fromJSON(paste(readLines(input_file(filename)), collapse=""))
}

COLOUR_CLUSTER_0 = "#332288"  # grass with scattered trees (residential/greenspace)
COLOUR_CLUSTER_1 = "#CC6677"  # built-dominated urban with vegetated fragments
COLOUR_CLUSTER_2 = "#117733"  # mixed multi-layer woodland
COLOUR_CLUSTER_3 = "#DDCC77"  # amenity grassland / meadow
COLOUR_CLUSTER_4 = "#88CCEE"  # parkland — mature trees over grass
COLOUR_CLUSTER_5 = "#44AA99"  # mature large-tree canopy / woodland
COLOUR_CLUSTER_6 = "#999933"  # impervious / hard-standing
COLOUR_CLUSTER_7 = "#882255"  # short turf / intensively managed lawn
COLOUR_CLUSTER_8 = "#AA4499"  # shrub–small-tree mosaic / young scrub-woodland

colours_by_id =
  c(
    `0` = COLOUR_CLUSTER_0,
    `1` = COLOUR_CLUSTER_1,
    `2` = COLOUR_CLUSTER_2,
    `3` = COLOUR_CLUSTER_3,
    `4` = COLOUR_CLUSTER_4,
    `5` = COLOUR_CLUSTER_5,
    `6` = COLOUR_CLUSTER_6,
    `7` = COLOUR_CLUSTER_7,
    `8` = COLOUR_CLUSTER_8
  )

append_palette = function(clusters) {
  clusters %>%
    mutate(
      colour = colours_by_id[as.character(cluster_id)]
    )
}

fill_scale = function(clusters_with_colours) {
  scale_fill_manual(
    values = setNames(clusters_with_colours$colour, clusters_with_colours$cluster_name),
    name = "Habitat class",
    na.value = "white",
    na.translate = FALSE,
    breaks  = clusters_with_colours$cluster_name,
    labels = wrap_format(35)
  )
}

colour_scale = function(clusters_with_colours) {
  scale_colour_manual(
    values = setNames(clusters_with_colours$colour, clusters_with_colours$cluster_name),
    name = "Habitat class",
    na.value = "white",
    na.translate = FALSE,
    breaks  = clusters_with_colours$cluster_name,
    labels = wrap_format(35)
  )
}