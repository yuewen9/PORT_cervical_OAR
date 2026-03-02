suppressPackageStartupMessages({
  library(here)
})

cat("========================================\n")
cat("PORT 宫颈癌术后盆腔放疗 OAR 分析\n")
cat("========================================\n")
cat("工作目录:", getwd(), "\n")
cat("R版本:", R.version.string, "\n")
cat("========================================\n\n")

source(here::here("scripts", "01_data_import.R"))
source(here::here("scripts", "03_clinical_tables.R"))
source(here::here("scripts", "99_utils.R"))

cat("================================================================================\n")
cat("PORT_cervical_OAR SOP pipeline v0.0.3\n")
cat("================================================================================\n")
cat("Start:", as.character(Sys.time()), "\n\n")

cat("[1/3] Importing structured evidence...\n")
imported <- main_import_all()
cat("Completed data import\n\n")

cat("[2/3] Generating SOP outputs...\n")
outputs <- main_generate_clinical_tables()
cat("Completed SOP output generation\n\n")

cat("[3/3] Loading helper accessors...\n")
cat("Helper accessors ready\n\n")

cat("------------------------------------------------------------\n")
cat("Output summary\n")
cat("------------------------------------------------------------\n")
print(outputs)
