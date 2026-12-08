# SET UP #######################################################################

## Load packages ---------------------------------------------------------------
library(EVR628tools)
library(tidyverse)
library(ggplot2)
library(sf)
library(rnaturalearth)

## Load data -------------------------------------------------------------------
peng <- penguins

geo <- read_sf("data/penguin_ranges.gpkg") |> 
  filter(sci_name == "Pygoscelis adeliae") |> 
  filter(legend == "Extant (non-breeding)")

land <- ne_countries(geounit = "Antarctica")
# VISUALIZE ####################################################################

p <- ggplot(data = land) +
      geom_sf() +
      geom_sf(data = geo,
              color = "red",
              fill = "pink") +
  labs(title = "Extant (Non-Breeding) for Pygoscelis adeliae")
p

# EXPORT #######################################################################
ggsave("figures/penguin_map.png", p)
