required <- c(
  "tidyverse", "sf", "yaml", "lubridate", "geosphere",
  "factoextra", "leaflet", "htmlwidgets", "rmarkdown"
)

for (p in required) {
  if (!requireNamespace(p, quietly = TRUE)) install.packages(p)
}
invisible(lapply(required, library, character.only = TRUE))

make_dirs <- function(dirs) {
  for (d in dirs) if (!dir.exists(d)) dir.create(d, recursive = TRUE)
}

cfg <- yaml::read_yaml("config/config.yml")

make_dirs(c(
  cfg$paths$raw_dir,
  cfg$paths$processed_dir,
  file.path(cfg$paths$outputs_dir, "tables"),
  file.path(cfg$paths$outputs_dir, "figures"),
  file.path(cfg$paths$outputs_dir, "maps")
))
