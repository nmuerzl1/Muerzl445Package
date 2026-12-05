library(tidyverse)

# Read in the data.  Do some cleaning/verification
Flagstaff_Weather <- read.csv('data-raw/Pulliam_Airport_Weather_Station.csv') %>%
  select(DATE, PRCP, SNOW, TMAX) %>%
  drop_na() %>%
  mutate(DATE = as.Date(DATE, format = "%Y-%m-%d"),
         PRCP = as.numeric(PRCP),
         SNOW = as.numeric(SNOW),
         TMAX = as.numeric(TMAX)) |>
  filter(DATE >= as.Date("2015-01-01") & DATE <= as.Date("2019-12-31"))

# Save the data frame to the data/ directory as Flagstaff_Weather.rda
usethis::use_data(Flagstaff_Weather, overwrite = TRUE)
