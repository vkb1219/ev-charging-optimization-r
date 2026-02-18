source("R/00_setup.R")
cfg <- yaml::read_yaml("config/config.yml")

raw_dir <- cfg$paths$raw_dir
proc_dir <- cfg$paths$processed_dir

pick_first <- function(glob_hint) {
  files <- list.files(raw_dir, full.names = TRUE, recursive = TRUE)
  hint <- stringr::str_replace_all(tolower(glob_hint), "\\*", "")
  hits <- files[stringr::str_detect(tolower(files), hint)]
  if (length(hits) == 0) stop("Couldn't find raw data files in data/raw. Download first.")
  hits[1]
}

traffic_file <- pick_first(cfg$datasets$traffic$file_glob)
stations_file <- pick_first(cfg$datasets$stations$file_glob)

traffic <- readr::read_csv(traffic_file, show_col_types = FALSE)
stations <- readr::read_csv(stations_file, show_col_types = FALSE)

t <- cfg$datasets$traffic
s <- cfg$datasets$stations
state <- cfg$analysis$state_filter

traffic_tx <- traffic %>%
  dplyr::filter(.data[[t$state_col]] == state) %>%
  dplyr::transmute(
    state = .data[[t$state_col]],
    lat = as.numeric(.data[[t$lat_col]]),
    lon = as.numeric(.data[[t$lon_col]]),
    severity = as.numeric(.data[[t$severity_col]]),
    start_time = suppressWarnings(lubridate::ymd_hms(.data[[t$starttime_col]], quiet = TRUE))
  ) %>%
  dplyr::filter(is.finite(lat), is.finite(lon))

stations_tx <- stations %>%
  dplyr::filter(.data[[s$state_col]] == state) %>%
  dplyr::transmute(
    state = .data[[s$state_col]],
    lat = as.numeric(.data[[s$lat_col]]),
    lon = as.numeric(.data[[s$lon_col]]),
    fuel_type = as.character(.data[[s$fuel_type_col]])
  ) %>%
  dplyr::filter(is.finite(lat), is.finite(lon)) %>%
  dplyr::distinct()

grid_km <- cfg$analysis$grid_km
deg_per_km <- 1/111

traffic_tx <- traffic_tx %>%
  dplyr::mutate(
    lat_bin = floor(lat / (grid_km * deg_per_km)) * (grid_km * deg_per_km),
    lon_bin = floor(lon / (grid_km * deg_per_km)) * (grid_km * deg_per_km)
  )

demand_grid <- traffic_tx %>%
  dplyr::group_by(lat_bin, lon_bin) %>%
  dplyr::summarise(
    demand = dplyr::n(),
    avg_severity = mean(severity, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  dplyr::rename(lat = lat_bin, lon = lon_bin) %>%
  dplyr::arrange(dplyr::desc(demand))

max_pts <- cfg$analysis$max_demand_points
if (nrow(demand_grid) > max_pts) demand_grid <- dplyr::slice_head(demand_grid, n = max_pts)

readr::write_csv(demand_grid, file.path(proc_dir, "demand_grid_tx.csv"))
readr::write_csv(stations_tx, file.path(proc_dir, "stations_tx.csv"))
message("Wrote processed files to data/processed/")
