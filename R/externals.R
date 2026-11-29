EXTERNAL_ROOT = '~/PhD/Manchester'

to_external_location = function(file) {
  paste(EXTERNAL_ROOT, file, sep = '/')
}

EXTERNAL_SHP_RINGROAD = to_external_location('vectorInsideM60.shp')
EXTERNAL_SHP_SURVEY_SQUARES = to_external_location('Survey/selected_20m_grid_cells/survey.shp')
EXTERNAL_SHP_GRID20 = to_external_location('Survey/grid20_greenspace/Grid_Greenspace_20m.shp')
EXTERNAL_SHP_LARGE_SURVEY_SQUARES = to_external_location('Survey/GridInsideM60_500m.shp')
EXTERNAL_SHP_PRICE_PAID_BY_POSTCODE = to_external_location('grid20m_avg_price_paid_based_on_majority_area_covered_by_postcode.shp')
