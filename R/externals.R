EXTERNAL_ROOT = '~/PhD/Manchester'

to_external_location = function(file) {
  paste(EXTERNAL_ROOT, file, sep = '/')
}

EXTERNAL_SHP_RINGROAD = to_external_location('vectorInsideM60.shp')
EXTERNAL_SHP_SURVEY_SQUARES = to_external_location('Survey/selected_20m_grid_cells/survey.shp')
EXTERNAL_SHP_LARGE_SURVEY_SQUARES = to_external_location('Survey/GridInsideM60_500m.shp')
