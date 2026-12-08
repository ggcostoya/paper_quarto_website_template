## Process raw data into the dataset used by the vignettes ##
#
# Pattern: raw files (large, private, or not ours to share) live in raw_data/,
# which is gitignored. Scripts in scripts/ turn them into small, clean .rds
# files in data/, which ARE committed and are what the vignettes read.
#
# Run from the project root:
#   Rscript scripts/process-example-data.R
#
# In this example the "raw data" is R's built-in iris dataset, so the script
# runs anywhere. In a real project you would read e.g.
#   read.csv("raw_data/measurements.csv")

library(dplyr)

raw <- datasets::iris

example_data <- raw |>
  as_tibble() |>
  rename(
    sepal_length = Sepal.Length,
    sepal_width = Sepal.Width,
    petal_length = Petal.Length,
    petal_width = Petal.Width,
    species = Species
  ) |>
  mutate(
    species = as.character(species),
    individual = row_number(),
    .before = 1
  )

saveRDS(example_data, "data/example_data.rds")
