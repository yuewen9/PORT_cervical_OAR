suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
  library(tibble)
  library(here)
  library(fs)
})

project_name <- "PORT_cervical_OAR"
project_version <- "0.0.1"

dose_unit_note <- "Pelvic PORT IMRT/VMAT context; conventionally 45-50.4 Gy in 1.8 Gy fractions unless otherwise stated"

authority_tags <- c("direct_postop", "supportive_reference", "protocol_constraint")

build_literature <- function() {
  tibble(
    organ_group = c(
      "General", "Bone marrow", "General acute toxicity", "Postoperative cervix",
      "Small bowel", "Bowel review", "Small bowel", "Bowel dose-response",
      "Rectum", "Rectum", "Rectum", "Rectum"
    ),
    short_name = c(
      "RTOG 0418 Protocol", "Klopp 2013 HT", "RTOG 1203", "Tsuchida 2019",
      "QUANTEC 2010", "Jadon 2019", "Stanic 2013", "Yoder 2026",
      "Zhou 2016", "Chun 2004", "Ujaimi 2017", "Mazeron 2016"
    ),
    citation = c(
      "Radiation Therapy Oncology Group (RTOG). RTOG 0418: A Phase II Study of IMRT to the Pelvis +/- Chemotherapy for Post-operative Patients with either Endometrial or Cervical Carcinoma. Protocol. Version date May 15, 2007.",
      "Klopp AH, Moughan J, Portelance L, et al. Hematologic toxicity in RTOG 0418: a phase 2 study of postoperative IMRT for gynecologic cancer. Int J Radiat Oncol Biol Phys. 2013. PMID:23582248.",
      "Klopp AH, Yeung AR, Deshmukh S, et al. Patient-Reported Toxicity During Pelvic Intensity-Modulated Radiation Therapy: NRG Oncology-RTOG 1203. J Clin Oncol. 2018.",
      "Tsuchida K, et al. Postoperative pelvic intensity-modulated radiation therapy reduced the incidence of late gastrointestinal complications for uterine cervical cancer patients. 2019.",
      "Kavanagh BD, et al. Radiation Dose-Volume Effects in the Stomach and Small Bowel. Int J Radiat Oncol Biol Phys. 2010.",
      "Jadon R, Higgins E, Hanna L, et al. A systematic review of dose-volume predictors and constraints for late bowel toxicity following pelvic radiotherapy. Radiat Oncol. 2019;14:57.",
      "Stanic S, et al. Tolerance of the Small Bowel to Therapeutic Irradiation. Int J Gynecol Cancer. 2013.",
      "Yoder A, et al. The impact of radiation dose to bowel on the risk of developing acute GI toxicity. Advances in Radiation Oncology. 2026.",
      "Zhou YC, Yang D, Li F, et al. Late rectal toxicity determined by dose-volume parameters in CT-based brachytherapy for cervical cancer. Cancer Med. 2016;5(10):2840-2848. PMID:26806114.",
      "Chun M. Rectal bleeding and its management after irradiation for pelvic malignancies. Radiation Oncology Journal. 2004;22(4):217-221. PMID:14697426.",
      "Ujaimi R, Milosevic M, et al. Intermediate dose-volume parameters and the development of late rectal toxicity. Gynecol Oncol. 2017.",
      "Mazeron R, et al. Dose-volume effect relationships for late rectal morbidity in cervical cancer patients treated with chemoradiation. Int J Radiat Oncol Biol Phys. 2016."
    )
  )
}

build_oar_evidence <- function() {
  tribble(
    ~organ, ~structure_definition, ~evidence_tier, ~constraint_level, ~dose_metric, ~dose_limit, ~endpoint, ~grade_scope, ~timepoint, ~risk_text, ~definition, ~evidence_use, ~notes, ~reference_short,
    "Small bowel / bowel bag", "Peritoneal cavity / bowel bag contour per RTOG 0418 rather than individual loops", "direct_postop", "Hard", "V40Gy", "<30%", "Late GI toxicity / obstruction", ">=G2 and G3", "Median follow-up about 50 months", ">=G2 7.5%; G3 0%", "Late GI obstruction / ileus focused CTCAE outcome in postoperative cervical IMRT cohort", "SOP main", "Use only when structure is bowel bag or peritoneal cavity; do not interchange with small bowel loops", "RTOG 0418 Protocol + Tsuchida 2019",
    "Small bowel / bowel bag", "Bowel bag / peritoneal cavity", "supportive_reference", "Supportive", "Bowel bag V45Gy", "<195 cc", "Acute GI toxicity association", "Mostly G1-2", "Acute phase", "Association reported; acute G3 uncommon", "Historical bowel bag threshold from QUANTEC-era literature and later reviews", "Appendix / method note", "Cannot be mixed with small bowel loops V15 constraints", "QUANTEC 2010 + Jadon 2019 + Yoder 2026",
    "Rectum", "Whole rectum contoured per postoperative pelvic IMRT protocol", "protocol_constraint", "Hard", "V30Gy", "<60%", "Protocol planning limit", "N/A", "Planning phase", "Protocol constraint without direct postoperative rectal event probability", "RTOG 0418 protocol constraint", "SOP main", "Useful as planning anchor; event-specific postoperative public data remain limited", "RTOG 0418 Protocol",
    "Rectum", "Reference rectal dose-response evidence, not limited to postoperative IMRT", "supportive_reference", "Supportive", "D2cc EQD2", ">=73.5 Gy", "Late rectal adverse event", ">=G3", "Model probability", "About 10% probability", "Late severe rectal side effect probability from CT-based cervical brachytherapy dose-response model", "Appendix / reference note", "Supportive rectal dose-response only; not a postoperative IMRT direct estimate", "Zhou 2016",
    "Rectum", "Reference rectal dose-response evidence, mixed pelvic gynecologic setting", "supportive_reference", "Supportive", "Rectum V55Gy", "Higher volume associated with risk", "Late rectal toxicity", ">=G2", "3 years", "About 29% cumulative incidence", "Late rectal toxicity endpoint linked to intermediate dose-volume parameters", "Appendix / reference note", "Supportive evidence for dose-response direction, not a PORT-only anchor", "Ujaimi 2017",
    "Rectum", "Reference symptom-focused evidence after pelvic irradiation", "supportive_reference", "Supportive", "Dose metric not specified", "Not applicable", "Rectal bleeding", "G2-3", "Late phase", "About 8.5%", "Symptom-specific rectal bleeding rate after pelvic irradiation", "Appendix / reference note", "Useful for symptom definition and intervention threshold context", "Chun 2004",
    "Bladder", "Whole bladder per postoperative pelvic IMRT protocol", "direct_postop", "Hard", "V45Gy", "<35%", "Late GU toxicity", ">=G2", "Median follow-up about 50 months", ">=G2 0%", "Late GU events in postoperative cervical IMRT cohort, mostly urinary symptoms / incontinence framework", "SOP main", "Protocol limit plus postoperative late GU anchor can be cited together", "RTOG 0418 Protocol + Tsuchida 2019",
    "Femoral heads", "Bilateral femoral heads", "protocol_constraint", "Hard", "V30Gy", "<=15%", "Plan compliance", "N/A", "Planning phase", "Protocol constraint; clinical event rate not quantified in this project", "Dose-volume planning safeguard", "SOP main", "Used as planning safeguard rather than toxicity-probability endpoint", "RTOG 0418 Protocol",
    "Pelvic bone marrow", "Pelvic bone marrow composite relevant to concurrent cisplatin", "direct_postop", "Key optimization", "V40 / median dose", "V40<=37% or median dose<=34.2 Gy", "Hematologic toxicity", ">=G2", "During treatment", "75% when V40>37% vs 40% when V40<=37%", "Composite hematologic toxicity under CTCAE v3.0 in postoperative chemoradiation setting", "SOP main", "Should be elevated in priority when concurrent weekly cisplatin is planned", "Klopp 2013 HT",
    "General acute patient-reported toxicity", "Postoperative pelvic IMRT/VMAT context", "direct_postop", "Context", "Dose metric not used", "Not applicable", "Patient-reported acute toxicity", "Patient-reported", "During treatment", "Use as contextual support rather than dose-specific threshold", "RTOG 1203 supports lower patient-reported toxicity burden with IMRT approach", "Context only", "Not used as a dose-constraint anchor in this SOP main table", "RTOG 1203"
  )
}

save_port_data <- function(imported) {
  processed_dir <- here::here("data", "processed")
  fs::dir_create(processed_dir, recurse = TRUE)
  write_csv(imported$literature, file.path(processed_dir, "port_literature.csv"))
  write_csv(imported$oar_evidence, file.path(processed_dir, "port_oar_evidence.csv"))
  saveRDS(imported, file.path(processed_dir, "port_oar_data.rds"))
  invisible(imported)
}

main_import_all <- function() {
  imported <- list(
    meta = list(project = project_name, version = project_version, dose_note = dose_unit_note),
    literature = build_literature(),
    oar_evidence = build_oar_evidence()
  )
  save_port_data(imported)
  message("PORT cervical OAR data import completed.")
  imported
}

if (!interactive()) {
  main_import_all()
}
