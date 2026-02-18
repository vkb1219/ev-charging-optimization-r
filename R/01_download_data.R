source("R/00_setup.R")
cfg <- yaml::read_yaml("config/config.yml")
raw_dir <- cfg$paths$raw_dir

kaggle_slugs <- c(
  traffic = "sobhanmoosavi/us-traffic-congestions-2016-2022",
  stations = "devkambhampati/usa-alternative-fuel-stations"
)

download_one <- function(slug, dest_dir) {
  cmd <- sprintf('kaggle datasets download -d "%s" -p "%s" --force', slug, dest_dir)
  message("Running: ", cmd)
  system(cmd)
  zips <- list.files(dest_dir, pattern = "\\.zip$", full.names = TRUE)
  for (z in zips) utils::unzip(z, exdir = dest_dir)
}

if (Sys.which("kaggle") == "") {
  stop("kaggle CLI not found. Install: pip install kaggle OR download manually from Kaggle.")
}

download_one(kaggle_slugs["traffic"], raw_dir)
download_one(kaggle_slugs["stations"], raw_dir)
message("Download complete.")
