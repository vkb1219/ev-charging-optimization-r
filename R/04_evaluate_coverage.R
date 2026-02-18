source("R/00_setup.R")
cfg <- yaml::read_yaml("config/config.yml")

proc_dir <- cfg$paths$processed_dir
out_dir <- cfg$paths$outputs_dir

demand <- readr::read_csv(file.path(proc_dir, "demand_grid_tx.csv"), show_col_types = FALSE)
existing <- readr::read_csv(file.path(proc_dir, "stations_tx.csv"), show_col_types = FALSE) %>%
  dplyr::select(lat, lon)
proposed <- readr::read_csv(file.path(proc_dir, "proposed_sites_kmeans.csv"), show_col_types = FALSE) %>%
  dplyr::select(lat, lon)

radius_km <- cfg$evaluation$coverage_radius_km

min_dist_km <- function(points, centers) {
  p <- as.matrix(points[, c("lon", "lat")])
  c <- as.matrix(centers[, c("lon", "lat")])
  d <- geosphere::distm(p, c, fun = geosphere::distHaversine) / 1000
  apply(d, 1, min)
}

d_pts <- demand %>% dplyr::select(lat, lon)
d_existing <- min_dist_km(d_pts, existing)
d_proposed <- min_dist_km(d_pts, proposed)

coverage_tbl <- tibble::tibble(
  metric = c("coverage_within_radius", "avg_min_distance_km", "median_min_distance_km"),
  existing = c(mean(d_existing <= radius_km), mean(d_existing), median(d_existing)),
  proposed = c(mean(d_proposed <= radius_km), mean(d_proposed), median(d_proposed))
)

readr::write_csv(coverage_tbl, file.path(out_dir, "tables", "coverage_comparison.csv"))

demand_aug <- demand %>%
  dplyr::mutate(
    min_dist_existing_km = d_existing,
    min_dist_proposed_km = d_proposed,
    covered_existing = min_dist_existing_km <= radius_km,
    covered_proposed = min_dist_proposed_km <= radius_km
  )

readr::write_csv(demand_aug, file.path(proc_dir, "demand_grid_with_distances.csv"))
message("Coverage table written to outputs/tables/coverage_comparison.csv")
