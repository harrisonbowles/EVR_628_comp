# SET UP #######################################################################

## Load packages ---------------------------------------------------------------
library(EVR628tools)
library(tidyverse)

## Load data -------------------------------------------------------------------
peng <- penguins

# PROCESSING ###################################################################

#2.1
longest_flipper <- peng |> 
  filter(!is.na(flipper_len)) |> 
  group_by(species) |> 
  summarize(avg_len = mean(flipper_len)) |> 
  print("Gentoo: 217.19")


#2.2
longest_flipper <- peng |> 
  filter(!is.na(flipper_len)) |> 
  group_by(species) |> 
  summarize(avg_len = mean(flipper_len))
longest_flipper$species[longest_flipper$avg_len == max(longest_flipper$avg_len)]

#2.3
shortest_bill <- peng |> 
  filter(!is.na(bill_len)) |> 
  group_by(species) |> 
  summarize(avg_len = mean(bill_len))
shortest_bill$species[shortest_bill$avg_len == min(shortest_bill$avg_len)]
  
#2.4
avg_weight <- peng |> 
  filter(species == "Adelie") |> 
  filter(!is.na(body_mass)) |> 
  summarize(avg_wt = mean(body_mass)) |> 
  print()
  
#2.5
avg_bill <- peng |> 
  filter(species == "Gentoo") |> 
  filter(island == "Biscoe") |> 
  filter(!is.na(bill_len)) |> 
  summarize(avg_len = mean(bill_len)) |> 
  print()