suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
  library(tibble)
  library(here)
  library(fs)
})

project_name <- "PORT_cervical_OAR"
project_version <- "0.0.4"

dose_unit_note <- "Pelvic PORT IMRT/VMAT context; conventionally 45-50.4 Gy in 1.8 Gy fractions unless otherwise stated"

authority_tags <- c("direct_postop", "supportive_reference", "protocol_constraint")

build_literature <- function() {
  tibble(
    organ_group = c(
      "General", "Bone marrow", "General acute toxicity", "Postoperative cervix",
      "Bowel", "Bowel", "Bowel", "Bowel", "Bowel", "Bowel",
      "Rectum", "Rectum", "Rectum", "Rectum", "Toxicity grading"
    ),
    short_name = c(
      "RTOG 0418 Protocol", "Klopp 2013 HT", "RTOG 1203", "Tsuchida 2019",
      "QUANTEC 2010", "Jadon 2019", "Chopra 2014", "Chopra 2015", "Chen 2014", "Yoder 2026",
      "Zhou 2016", "Chun 2004", "Ujaimi 2017", "Mazeron 2016", "CTCAE v3.0"
    ),
    citation = c(
      "Radiation Therapy Oncology Group (RTOG). RTOG 0418: A Phase II Study of IMRT to the Pelvis +/- Chemotherapy for Post-operative Patients with either Endometrial or Cervical Carcinoma. Protocol. Version date May 15, 2007.",
      "Klopp AH, Moughan J, Portelance L, et al. Hematologic toxicity in RTOG 0418: a phase 2 study of postoperative IMRT for gynecologic cancer. Int J Radiat Oncol Biol Phys. 2013. PMID:23582248.",
      "Klopp AH, Yeung AR, Deshmukh S, et al. Patient-Reported Toxicity During Pelvic Intensity-Modulated Radiation Therapy: NRG Oncology-RTOG 1203. J Clin Oncol. 2018.",
      "Tsuchida K, Murakami N, Kato T, et al. Postoperative pelvic intensity-modulated radiation therapy reduced the incidence of late gastrointestinal complications for uterine cervical cancer patients. J Radiat Res. 2019;60(5):650-657. PMID:31251358.",
      "Kavanagh BD, Pan CC, Dawson LA, et al. Radiation Dose-Volume Effects in the Stomach and Small Bowel. Int J Radiat Oncol Biol Phys. 2010.",
      "Jadon R, Higgins E, Hanna L, et al. A systematic review of dose-volume predictors and constraints for late bowel toxicity following pelvic radiotherapy. Radiat Oncol. 2019;14:57.",
      "Chopra S, Dora T, Chinnachamy AN, et al. Predictors of grade 3 or higher late bowel toxicity in patients undergoing pelvic radiation for cervical cancer: results from a prospective study. Int J Radiat Oncol Biol Phys. 2014;88(3):630-635. PMID:24521678.",
      "Chopra S, Dora T, Chinnachamy AN, et al. Predictors of late bowel toxicity using three different methods of contouring in patients undergoing post-operative radiation for cervical cancer. Br J Radiol. 2015;88(1057):20150054. PMCID:PMC4743445.",
      "Chen Z, Zhu L, Zhang Y, et al. Dose-volume histogram predictors of chronic gastrointestinal complications after radical hysterectomy and postoperative intensity modulated radiotherapy for early-stage cervical cancer. Radiat Oncol. 2014;9:284. PMCID:PMC4226909.",
      "Yoder A, et al. The impact of radiation dose to bowel on the risk of developing acute GI toxicity. Advances in Radiation Oncology. 2026.",
      "Zhou YC, Zhao LN, Wang N, et al. Late rectal toxicity determined by dose-volume parameters in CT-based brachytherapy for locally advanced cervical cancer. Cancer Med. 2016;5(3):434-441. PMID:26806114.",
      "Chun M. Rectal bleeding and its management after irradiation for pelvic malignancies. J Korean Soc Ther Radiol Oncol. 2004;22(4):217-221. PMID:14697426.",
      "Ujaimi R, Milosevic M, Fyles A, et al. Intermediate dose-volume parameters and the development of late rectal toxicity after MRI-guided brachytherapy for locally advanced cervix cancer. Brachytherapy. 2017;16(5):968-975.e2. PMID:28757404.",
      "Mazeron R, Fokdal LU, Kirchheiner K, et al. Dose-volume effect relationships for late rectal morbidity in patients treated with chemoradiation and MRI-guided adaptive brachytherapy for locally advanced cervical cancer. Radiother Oncol. 2016;120(3):412-419. PMID:27396811.",
      "Trotti A, Colevas AD, Setser A, et al. CTCAE v3.0: development of a comprehensive grading system for the adverse effects of cancer treatment. Semin Radiat Oncol. 2003;13(3):176-181. NCI CTCAE v3.0 reference terminology."
    )
  )
}

build_oar_evidence <- function() {
  tribble(
    ~organ, ~structure_definition, ~evidence_tier, ~constraint_level, ~dose_metric, ~dose_limit, ~endpoint, ~grade_scope, ~timepoint, ~risk_text, ~definition, ~evidence_use, ~notes, ~reference_short, ~risk_2y_g2, ~risk_2y_g3, ~risk_3y_g2, ~risk_3y_g3, ~risk_5y_g2, ~risk_5y_g3,
    "Peritoneal cavity / bowel bag", "Peritoneal cavity / bowel bag contour per RTOG 0418 rather than individual loops", "protocol_constraint", "Hard", "V40Gy", "<30%", "Protocol planning limit", "N/A", "Planning phase", "Protocol constraint; NR as fixed 2/3/5-year event probability", "RTOG 0418 protocol constraint for postoperative pelvic IMRT planning compliance", "SOP main", "Use only when structure is peritoneal cavity / bowel bag; do not interchange with small bowel loops", "RTOG 0418 Protocol", "NR", "NR", "NR", "NR", "NR", "NR",
    "Peritoneal cavity / bowel bag", "Peritoneal cavity (PC) contour in postoperative cervical radiation", "direct_postop", "Planning aim", "PC V30 / V40", "<900 cc / <750 cc", "Late bowel toxicity and acute GI toxicity signal", ">=G2 and >=G3 late bowel toxicity", "Median follow-up 26 months", "Late bowel toxicity grades I/II/III/IV/V: 35.9%/45.6%/11.7%/4.8%/1.9%; PC V30>=900 cc predicted acute >=G2; PC V40>=750 cc associated with late toxicity", "Comparative contouring study using actual event data and logistic threshold plots in postoperative cervical chemoradiation", "SOP main", "Use as optimization thresholds only in PC contouring workflows; fixed 2/3/5-year KM values were not reported", "Chopra 2015", "NR", "NR", "NR", "NR", "NR", "NR",
    "Small bowel / large bowel loops", "Separate small bowel and large bowel loops contoured 2 cm above target volume", "direct_postop", "Preferred", "V15Gy SB / V15Gy LB", "<275 cc / <250 cc", "Late bowel toxicity", ">=G3", "Median follow-up 18 months", ">=G2 30.9%; >=G3 12.6%; restricting V15 SB and V15 LB below thresholds can reduce late >=G3 toxicity to <5%", "Prospective postoperative cervical radiation study with CTCAE v3.0 bowel toxicity scoring", "SOP main", "Applies only to loop-based contouring. PubMed abstract provides the strongest usable summary threshold.", "Chopra 2014", "NR", "NR", "NR", "NR", "NR", "NR",
    "Small bowel loops", "Small bowel loops contoured slice-by-slice; rectum, bladder and large bowel excluded", "direct_postop", "Evidence note", "Dmax / V40 ratio", "<=55.86 Gy / <28%", "Chronic GI complications", "G1-2", "Median follow-up 16 months", "G1 26%; G2 7%; G3 0%", "Postoperative IMRT study linking small bowel loop maximum dose and V40 ratio with chronic grade 1-2 GI complications", "Appendix / method note", "Useful for chronic low-grade GI risk discussion; not a severe late bowel injury threshold", "Chen 2014", "NR", "NR", "NR", "NR", "NR", "NR",
    "Peritoneal cavity / bowel bag", "Bowel bag / peritoneal cavity", "supportive_reference", "Supportive", "Bowel bag V45Gy", "<195 cc", "Acute GI toxicity association", "Mostly G1-2", "Acute phase", "Association reported; acute G3 uncommon", "Historical bowel bag threshold from QUANTEC-era literature and later reviews", "Appendix / method note", "Cannot be mixed with small bowel loops V15 constraints", "QUANTEC 2010 + Jadon 2019 + Yoder 2026", "NR", "NR", "NR", "NR", "NR", "NR",
    "Rectum", "Whole rectum contoured per postoperative pelvic IMRT protocol", "protocol_constraint", "Hard", "V30Gy", "<60%", "Late rectal toxicity control anchor", "Protocol anchor", "Planning phase", "Primary planning anchor; direct postoperative rectum-specific dose-probability remains limited", "RTOG 0418 protocol constraint used as the main postoperative planning anchor for rectal protection", "SOP main", "Use as the final Rectum main entry in SOP. Public postoperative IMRT literature does not provide a stable rectum-specific 2-5 year dose-probability anchor.", "RTOG 0418 Protocol", "NR", "NR", "NR", "NR", "NR", "NR",
    "Rectum", "Reference rectal dose-response evidence, not limited to postoperative IMRT", "supportive_reference", "Supportive", "D2cc EQD2", ">=73.5 Gy", "Late severe rectal side effect", ">=G3", "Model probability", "About 10% probability", "Late severe rectal side effect probability from CT-based cervical brachytherapy dose-response model", "Appendix / reference note", "Supportive rectal dose-response only; not a postoperative IMRT direct estimate", "Zhou 2016", "NR", "NR", "NR", "NR", "NR", "NR",
    "Rectum", "Reference rectal dose-response evidence, mixed gynecologic brachytherapy setting", "supportive_reference", "Supportive", "Rectum V55Gy", "Higher volume associated with risk", "Late rectal toxicity", ">=G2", "3 years", "About 29% cumulative incidence", "Intermediate rectal dose-volume parameter associated with Grade 2 or higher late rectal toxicity", "Appendix / reference note", "Supportive evidence for dose-response direction, not a PORT-only anchor", "Ujaimi 2017", "NR", "NR", "29%", "NR", "NR", "NR",
    "Rectum", "Reference symptom-focused evidence after pelvic irradiation", "supportive_reference", "Supportive", "Dose metric not specified", "Not applicable", "Rectal bleeding", "G2-3", "Late phase", "About 8.5%", "Symptom-specific rectal bleeding rate after pelvic irradiation, useful for intervention-threshold context", "Appendix / reference note", "Use for symptom interpretation only; not a postoperative IMRT planning threshold", "Chun 2004", "NR", "NR", "NR", "NR", "NR", "NR",
    "Bladder", "Whole bladder per postoperative pelvic IMRT protocol", "direct_postop", "Hard", "V45Gy", "<35%", "Late GU toxicity", ">=G2", "Median follow-up about 50 months", ">=G2 0%", "Late GU events in postoperative cervical IMRT cohort; symptom-level composition was not reported as a stable dose-response model", "SOP main", "Protocol limit plus postoperative late GU anchor can be cited together. Symptom details should be interpreted through CTCAE terms rather than as validated V45-specific sub-event probabilities.", "RTOG 0418 Protocol + Tsuchida 2019", "NR", "NR", "NR", "NR", "NR", "NR",
    "Femoral heads", "Bilateral femoral heads", "protocol_constraint", "Hard", "V30Gy", "<=15%", "Plan compliance", "N/A", "Planning phase", "Protocol constraint; clinical event rate not quantified in this project", "Dose-volume planning safeguard", "SOP main", "Used as planning safeguard rather than toxicity-probability endpoint", "RTOG 0418 Protocol", "NR", "NR", "NR", "NR", "NR", "NR",
    "Pelvic bone marrow", "Pelvic bone marrow composite relevant to concurrent cisplatin", "direct_postop", "Key optimization", "V40 / median dose", "V40<=37% or median dose<=34.2 Gy", "Hematologic toxicity", ">=G2", "During treatment", "75% when V40>37% vs 40% when V40<=37%", "Composite hematologic toxicity under CTCAE v3.0 in postoperative chemoradiation setting", "SOP main", "Should be elevated in priority when concurrent weekly cisplatin is planned", "Klopp 2013 HT", "NA", "NA", "NA", "NA", "NA", "NA",
    "General acute patient-reported toxicity", "Postoperative pelvic IMRT/VMAT context", "direct_postop", "Context", "Dose metric not used", "Not applicable", "Patient-reported acute toxicity", "Patient-reported", "During treatment", "Use as contextual support rather than dose-specific threshold", "RTOG 1203 supports lower patient-reported toxicity burden with IMRT approach", "Context only", "Not used as a dose-constraint anchor in this SOP main table", "RTOG 1203", "NA", "NA", "NA", "NA", "NA", "NA"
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
