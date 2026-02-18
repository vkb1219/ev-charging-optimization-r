source("R/00_setup.R")
cfg <- yaml::read_yaml("config/config.yml")

proc_dir <- cfg$paths$processed_dir
out_dir <- cfg$paths$outputs_dir

demand <- readr::read_csv(file.path(proc_dir, "demand_grid_with_distances.csv"), show_col_types = FALSE)
existing <- readr::read_csv(file.path(proc_dir, "stations_tx.csv"), show_col_types = FALSE)
proposed <- readr::read_csv(file.path(proc_dir, "proposed_sites_kmeans.csv"), show_col_types = FALSE)

p1 <- ggplot2::ggplot(demand, ggplot2::aes(x = lon, y = lat)) +
  ggplot2::geom_point(ggplot2::aes(size = demand), alpha = 0.35) +
  ggplot2::geom_point(data = existing, ggplot2::aes(x = lon, y = lat), shape = 4, size = 1.5, alpha = 0.6) +
  ggplot2::geom_point(data = proposed, ggplot2::aes(x = lon, y = lat), shape = 3, size = 2.2, alpha = 0.9) +
  ggplot2::scale_size_continuous(range = c(0.5, 6)) +
  ggplot2::labs(
    title = "Texas EV Infrastructure Optimization (Proxy Demand + K-Means)",
    subtitle = "Dots = demand grid; X = existing stations; + = proposed sites",
    x = "Longitude", y = "Latitude"
  ) +
  ggplot2::theme_minimal()

ggplot2::ggsave(file.path(out_dir, "figures", "demand_existing_proposed.png"), p1, width = 10, height = 7, dpi = 180)

m <- leaflet::leaflet() %>%
  leaflet::addProviderTiles(leaflet::providers$CartoDB.Positron) %>%
  leaflet::addCircleMarkers(
    lng = demand$lon, lat = demand$lat,
    radius = pmax(2, log1p(demand$demand)),
    stroke = FALSE, fillOpacity = 0.25,
    popup = ~paste0("Demand: ", demand, "<br>",
                    "Existing min dist (km): ", round(min_dist_existing_km, 2), "<br>",
                    "Proposed min dist (km): ", round(min_dist_proposed_km, 2))
  ) %>%
  leaflet::addCircleMarkers(
    lng = existing$lon, lat = existing$lat,
    radius = 3, stroke = FALSE, fillOpacity = 0.6,
    group = "Existing Stations"
  ) %>%
  leaflet::addCircleMarkers(
    lng = proposed$lon, lat = proposed$lat,
    radius = 5, stroke = TRUE, weight = 1, fillOpacity = 0.9,
    group = "Proposed Sites"
  ) %>%
  leaflet::addLayersControl(
    overlayGroups = c("Existing Stations", "Proposed Sites"),
    options = leaflet::layersControlOptions(collapsed = FALSE)
  )

htmlwidgets::saveWidget(m, file.path(out_dir, "maps", "tx_ev_optimization_map.html"), selfcontained = TRUE)
message("Wrote outputs to outputs/")
