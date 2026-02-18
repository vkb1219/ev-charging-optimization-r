source("R/00_setup.R")
cfg <- yaml::read_yaml("config/config.yml")

file.copy("data/sample/demand_grid_tx_sample.csv",
          file.path(cfg$paths$processed_dir, "demand_grid_tx.csv"),
          overwrite = TRUE)

file.copy("data/sample/stations_tx_sample.csv",
          file.path(cfg$paths$processed_dir, "stations_tx.csv"),
          overwrite = TRUE)

message("Sample data copied into data/processed/")
