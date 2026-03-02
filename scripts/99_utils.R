suppressPackageStartupMessages({
  library(readr)
  library(dplyr)
  library(here)
})

load_port_data <- function() {
  readRDS(here::here("data", "processed", "port_oar_data.rds"))
}

get_authoritative_records <- function(organ = NULL) {
  df <- load_port_data()$oar_evidence
  if (!is.null(organ)) df <- df %>% filter(organ == !!organ)
  df
}

get_sop_summary <- function() {
  load_port_data()$oar_evidence %>%
    filter(evidence_use == "SOP main") %>%
    select(organ, dose_metric, dose_limit, endpoint, risk_text)
}
