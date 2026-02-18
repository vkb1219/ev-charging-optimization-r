source("R/00_setup.R")
cfg <- yaml::read_yaml("config/config.yml")

proc_dir <- cfg$paths$processed_dir
out_dir <- cfg$paths$outputs_dir

demand <- readr::read_csv(file.path(proc_dir, "demand_grid_tx.csv"), show_col_types = FALSE)
k <- cfg$analysis$k_clusters

set.seed(42)
w <- demand$demand / sum(demand$demand)
sample_n <- min(200000, max(5000, nrow(demand) * 10))
idx <- sample(seq_len(nrow(demand)), size = sample_n, replace = TRUE, prob = w)

train <- demand[idx, ] %>% dplyr::select(lat, lon)
scaled <- scale(train)

km <- kmeans(scaled, centers = k, nstart = 20, iter.max = 100)

centers <- as.data.frame(km$centers)
centers <- as.data.frame(sweep(centers, 2, attr(scaled, "scaled:scale"), `*`))
centers <- as.data.frame(sweep(centers, 2, attr(scaled, "scaled:center"), `+`))
names(centers) <- c("lat", "lon")
centers$cluster <- seq_len(nrow(centers))

readr::write_csv(centers, file.path(proc_dir, "proposed_sites_kmeans.csv"))

png(file.path(out_dir, "figures", "kmeans_elbow.png"), width = 900, height = 600)
factoextra::fviz_nbclust(scale(demand %>% dplyr::select(lat, lon)), kmeans, method = "wss") +
  ggplot2::labs(title = "Elbow method (WSS) on demand grid")
dev.off()

message("Wrote proposed sites to data/processed/proposed_sites_kmeans.csv")
