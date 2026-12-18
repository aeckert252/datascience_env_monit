# read_era5.R — read the daily ERA5 file (1981-2025) of each tower
# Midterm report · Environmental Monitoring and Data Analysis · Anna Eckert
#
# The FLUXNET zips in data/raw contain <SITE>_FLUXNET_ERA5_DD_1981-2025_...csv.
# read_era5_dd() first looks for an already unzipped copy anywhere below
# data/raw; if there is none, it reads the file directly from the zip.
# -9999 is read as missing. Only complete years are kept.

library(here)

find_era5_dd <- function(site, raw_dir = here("data", "raw")) {
  pattern <- paste0("_", site, "_FLUXNET_ERA5_DD_.*\\.csv$")
  # 1. unzipped copy (e.g. data/raw/unzipped/...)
  csv <- list.files(raw_dir, pattern = pattern, recursive = TRUE, full.names = TRUE)
  if (length(csv) > 0) return(list(type = "csv", path = csv[1]))
  # 2. inside the zip of this site
  zips <- list.files(raw_dir, pattern = paste0("_", site, "_.*\\.zip$"),
                     recursive = TRUE, full.names = TRUE)
  for (z in zips) {
    inner <- grep(pattern, unzip(z, list = TRUE)$Name, value = TRUE)
    if (length(inner) > 0) return(list(type = "zip", path = z, inner = inner[1]))
  }
  stop("No ERA5_DD file found for ", site, " below ", raw_dir,
       ". Run get_my_towers.R first (data are not stored in Git).")
}

read_era5_dd <- function(site, raw_dir = here("data", "raw")) {
  src <- find_era5_dd(site, raw_dir)
  con <- if (src$type == "csv") src$path else unz(src$path, src$inner)
  d <- read.csv(con, na.strings = c("-9999", "-9999.0"))
  d[d == -9999] <- NA
  d$date <- as.Date(as.character(d$TIMESTAMP), format = "%Y%m%d")
  d$year <- as.integer(format(d$date, "%Y"))
  d$site_id <- site
  # keep complete years only (drops e.g. empty 2026 rows)
  n_ok <- tapply(!is.na(d$TA_ERA) & !is.na(d$P_ERA), d$year, sum)
  n_days <- tapply(d$date, d$year, length)
  full <- as.integer(names(n_ok)[n_ok >= 365 & n_ok == n_days])
  d[d$year %in% full, ]
}
