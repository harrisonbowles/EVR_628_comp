# SET UP #######################################################################

## Load packages ---------------------------------------------------------------
library(EVR628tools)
library(tidyverse)
library(ggplot2)

## Load data -------------------------------------------------------------------
peng <- penguins

# VISUALIZE ####################################################################

point <- ggplot(data = peng,
           aes(x = bill_len,
               y = bill_dep,
               color = species)) +
      geom_point() +
      labs(x = "Bill Length",
           y = "Bill Depth")
peng |> 
  add_count(species)

bar <- ggplot(data = peng,
              aes(x = species,
                  y = species,
                  color = species)) +
  stat_summary(geom = "bar", fun = "count")

bar

# ANALYSIS #####################################################################

## Almost last step ------------------------------------------------------------


# EXPORT #######################################################################
ggsave("figures/scatter.png", point)

ggsave("figures/bar.png", bar)
