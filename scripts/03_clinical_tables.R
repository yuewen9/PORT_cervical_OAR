suppressPackageStartupMessages({
  library(dplyr)
  library(readr)
  library(tibble)
  library(here)
  library(fs)
})

has_openxlsx <- requireNamespace("openxlsx", quietly = TRUE)
has_officer <- requireNamespace("officer", quietly = TRUE)

load_port_data <- function() {
  readRDS(here::here("data", "processed", "port_oar_data.rds"))
}

make_summary_sheet <- function(evidence) {
  evidence %>%
    filter(evidence_use == "SOP main") %>%
    transmute(
      器官 = organ,
      结构定义 = structure_definition,
      约束层级 = constraint_level,
      剂量限制 = paste(dose_metric, dose_limit),
      终点 = endpoint,
      风险摘要 = risk_text,
      证据层级 = evidence_tier
    )
}

make_terminal_table_sheet <- function(evidence) {
  evidence %>%
    filter(organ != "General acute patient-reported toxicity") %>%
    transmute(
      器官与结构定义 = paste0(organ, " | ", structure_definition),
      约束分层 = constraint_level,
      剂量限制 = paste(dose_metric, dose_limit),
      `2年风险_G>=2` = risk_2y_g2,
      `2年风险_G>=3` = risk_2y_g3,
      `3年风险_G>=2` = risk_3y_g2,
      `3年风险_G>=3` = risk_3y_g3,
      `5年风险_G>=2` = risk_5y_g2,
      `5年风险_G>=3` = risk_5y_g3,
      毒性定义 = definition,
      终点口径 = endpoint,
      分级口径 = grade_scope,
      时间口径 = timepoint,
      风险说明 = risk_text,
      证据层级 = evidence_tier,
      参考文献 = reference_short
    )
}

make_gap_sheet <- function() {
  tibble(
    器官 = c("Rectum", "Bladder", "Peritoneal cavity / bowel bag", "Small bowel / large bowel loops", "Pelvic bone marrow"),
    证据缺口 = c(
      "缺少术后宫颈 PORT 场景下、器官特异、固定2/3/5年、与单一直肠DVH点稳定绑定的公开概率模型。",
      "缺少术后宫颈 PORT 场景下、膀胱特异、固定2/3/5年、与单一膀胱DVH点稳定绑定的公开概率模型。",
      "现有研究多报告中位随访总体事件率或ROC阈值，不按固定2/3/5年KM给出。",
      "现有研究能给 severe late bowel toxicity threshold，但多为中位随访总体结局，不是固定2/3/5年累计概率。",
      "骨髓毒性主要发生于治疗期，不宜强行换算成2/3/5年累计风险。"
    ),
    当前规范写法 = c(
      "主表保留 RTOG 0418 V30Gy <60% 作为协议锚点；支持性直肠 dose-response 单列附录。",
      "主表保留 RTOG 0418 V45Gy <35% 与 Tsuchida 2019 的总体 late GU anchor；不拆成亚终点DVH模型。",
      "主表以协议硬约束与优化阈值并列，2/3/5年风险列统一标NR。",
      "主表保留终点依赖阈值，2/3/5年风险列统一标NR，并在风险说明列写中位随访总体结果。",
      "主表将2/3/5年列标为NA，并明确为治疗期急性终点。"
    )
  )
}

make_meeting_sheet <- function(evidence) {
  evidence %>%
    filter(evidence_use == "SOP main") %>%
    transmute(
      器官 = organ,
      建议层级 = constraint_level,
      建议阈值 = paste(dose_metric, dose_limit),
      会议提示 = case_when(
        organ == "Peritoneal cavity / bowel bag" & constraint_level == "Hard" ~ "PC体系的协议硬约束",
        organ == "Peritoneal cavity / bowel bag" & constraint_level == "Planning aim" ~ "PC体系的优化阈值",
        organ == "Small bowel / large bowel loops" ~ "loops体系的 severe late bowel toxicity 阈值",
        organ == "Rectum" ~ "协议主锚点，固定年限概率缺口需保留",
        organ == "Bladder" ~ "协议主锚点，症状亚终点不拆成DVH模型",
        organ == "Pelvic bone marrow" ~ "治疗期急性HT关键优化项",
        TRUE ~ "计划学约束"
      ),
      风险摘要 = risk_text,
      备注 = notes
    )
}

make_term_sheet <- function() {
  tibble(
    术语 = c(
      "Peritoneal cavity / bowel bag",
      "Small bowel / large bowel loops",
      "Small bowel loops",
      "NR",
      "NA",
      "direct_postop",
      "supportive_reference",
      "protocol_constraint",
      "Rectum main entry",
      "CTCAE v3.0 symptom term"
    ),
    说明 = c(
      "腹膜腔潜在肠内容空间勾画法，常用于术后盆腔 IMRT/VMAT 协议；与逐袢小肠口径不同。",
      "小肠袢与大肠袢分开勾画的 loops 体系，可使用 V15 SB / V15 LB 这类体积阈值。",
      "仅小肠逐袢勾画体系，适用于低级别慢性 GI 风险讨论；不能直接替代 PC/bowel bag 阈值。",
      "NR = 文献未按固定2/3/5年累计发生率报告。",
      "NA = 该终点本质上不是2/3/5年累计风险，例如治疗期血液学毒性。",
      "术后宫颈癌盆腔放疗场景中的直接证据，可进入 SOP 主表。",
      "非纯术后 IMRT/VMAT 的支持性剂量-毒性参考，只能作为附录或讨论补强。",
      "方案或协议中的计划学限制，优先用于合规与计划审核，不必等同于已验证的临床风险概率。",
      "Rectum 最终主写法采用 RTOG 0418 的 V30Gy <60% 作为协议主锚点；支持性直肠概率单列，不写成术后 PORT 已验证概率。",
      "Bladder/Rectum 症状条目采用 CTCAE v3.0 术语细化，用于事件定义与记录口径；并不等同于已验证的 DVH 亚终点模型。"
    )
  )
}

make_evidence_rules_sheet <- function() {
  tibble(
    字段 = c("SOP main", "Appendix / method note", "Context only"),
    含义 = c(
      "可直接进入主表和规范正文",
      "仅作为结构定义、支持性剂量反应或方法学补充",
      "可用于临床背景说明，但不作为主约束数字"
    )
  )
}

make_specific_vs_pooled_sheet <- function() {
  tibble(
    类别 = c("Specific toxicity risk", "Pooled / composite risk", "本项目处理原则", "参考文献"),
    内容 = c(
      "指单一明确终点风险，例如 late bowel toxicity、late GU toxicity、rectal bleeding、hematologic toxicity。",
      "若未来引入 pooled/composite endpoint，需单独标注，不能用单项终点简单相加替代。当前 PORT 主表以单一终点风险为主。",
      "本项目对术后盆腔放疗 OAR 以结构定义清楚、时间点清楚、终点清楚的单项风险优先；Bowel 按 PC 与 loops 两套结构单独呈现；Rectum supportive dose-response 单列为 reference evidence。",
      "RTOG 0418; Klopp 2013; Tsuchida 2019; Chopra 2014; Chopra 2015; Chen 2014; CTCAE v3.0."
    )
  )
}

make_review_template_sheet <- function() {
  tibble(
    字段 = c(
      "病例编号", "计划日期", "主治医师", "物理师", "技术员/执行人",
      "处方", "是否同步顺铂", "Bowel结构体系", "PC V40", "PC V30", "SB V15", "LB V15", "Rectum V30", "Bladder V45",
      "Femoral head V30", "Pelvic BM V40", "Pelvic BM中位剂量",
      "未满足项", "取舍依据", "替代控制措施", "审核结论", "复核人"
    ),
    填写说明 = c(
      "唯一识别码", "YYYY-MM-DD", "签名/姓名", "签名/姓名", "签名/姓名",
      "45-50.4 Gy / 1.8 Gy or actual regimen", "是/否", "PC/bowel bag or SB/LB loops", "记录百分比或cc", "记录cc", "记录cc", "记录cc", "记录百分比", "记录百分比",
      "记录百分比", "记录百分比", "记录Gy",
      "列出超限指标", "说明肿瘤控制与 OAR 风险权衡", "如摆位优化、重计划、加强随访", "通过/附条件通过/退回优化", "签名/姓名"
    )
  )
}

make_symptom_definition_sheet <- function() {
  tibble(
    器官 = c("Rectum", "Rectum", "Bladder", "Bladder", "Bladder"),
    CTCAE术语 = c("Proctitis", "Hemorrhage, GI - Rectum", "Cystitis", "Hemorrhage, GU - Bladder", "Urinary incontinence"),
    G1 = c(
      "直肠不适，无需干预。",
      "轻微出血，无需干预。",
      "无症状。",
      "轻微或镜下血尿，无需干预。",
      "偶发性漏尿，不需尿垫。"
    ),
    G2 = c(
      "症状存在但不影响日常生活，需要药物或局部处理。",
      "有症状出血，需要药物处理或小范围止血操作。",
      "尿频/尿痛或肉眼血尿。",
      "肉眼血尿，需要药物处理或膀胱冲洗。",
      "自发性尿失禁，需要尿垫。"
    ),
    G3 = c(
      "影响日常生活，或出现大便失禁，或需要操作性干预。",
      "需要输血，或需要介入、内镜或手术止血。",
      "需要输血、静脉镇痛或膀胱冲洗等积极处理。",
      "需要输血、介入、内镜、手术或放疗止血。",
      "影响日常生活，或需要积极干预。"
    ),
    G4 = c(
      "穿孔、坏死或其他危及生命后果。",
      "危及生命，需要紧急重大干预。",
      "灾难性出血或需要重大非择期干预。",
      "危及生命，需要紧急重大干预。",
      "需要手术干预。"
    ),
    适用说明 = c(
      "用于放射性直肠炎/直肠刺激症状记录。",
      "用于直肠出血事件登记，强调是否达到输血或侵入性止血阈值。",
      "用于膀胱炎、尿频尿痛和肉眼血尿记录。",
      "用于膀胱出血/血尿事件记录。",
      "用于放疗后尿控功能受损记录。"
    ),
    参考文献 = rep("CTCAE v3.0", 5)
  )
}

make_authoritative_sheet <- function(evidence) {
  evidence %>%
    transmute(
      器官 = organ,
      结构定义 = structure_definition,
      证据层级 = evidence_tier,
      约束层级 = constraint_level,
      剂量指标 = dose_metric,
      剂量限制 = dose_limit,
      终点 = endpoint,
      分级 = grade_scope,
      时间点 = timepoint,
      风险或发生率 = risk_text,
      `2年_G>=2` = risk_2y_g2,
      `2年_G>=3` = risk_2y_g3,
      `3年_G>=2` = risk_3y_g2,
      `3年_G>=3` = risk_3y_g3,
      `5年_G>=2` = risk_5y_g2,
      `5年_G>=3` = risk_5y_g3,
      终点定义 = definition,
      用途 = evidence_use,
      备注 = notes,
      参考文献 = reference_short
    )
}

rectum_supportive_note <- paste(
  "Rectum 当前公开术后 PORT 直肠特异性剂量-概率证据不足，",
  "因此主表仅保留 RTOG 0418 的 V30Gy <60% 作为协议主锚点。",
  "支持性文献用于说明剂量反应方向：Zhou 2016 提示 D2cc EQD2 73.5 Gy 对应约 10% 的 >=G3 晚期直肠副反应概率；",
  "Ujaimi 2017 报告较高 Rectum V55Gy 与约 3 年 >=G2 晚期直肠毒性相关；",
  "Chun 2004 提供 G2-3 直肠出血约 8.5% 的症状级参考。",
  "这些数字不应写成术后 IMRT/VMAT 已验证的直接概率。"
)

bowel_split_note <- paste(
  "Bowel 现按两套结构体系呈现：",
  "(1) peritoneal cavity / bowel bag 体系，以 RTOG 0418 的 PC V40Gy <30% 为协议硬约束，",
  "并以 Chopra 2015 的 PC V30<900 cc、PC V40<750 cc 作为优化层；",
  "(2) SB/LB loops 体系，以 Chopra 2014 的 V15 SB<275 cc、V15 LB<250 cc 作为 severe late bowel toxicity 的终点依赖阈值。",
  "Chen 2014 仅用于补充 small bowel loops 的慢性 G1-2 GI 风险，不替代 severe late bowel injury 阈值。"
)

create_port_markdown <- function(output_dir = here::here("output", "tables")) {
  fs::dir_create(output_dir, recurse = TRUE)
  data <- load_port_data()
  summary_df <- make_summary_sheet(data$oar_evidence)
  symptom_df <- make_symptom_definition_sheet()
  terminal_df <- make_terminal_table_sheet(data$oar_evidence)
  gap_df <- make_gap_sheet()
  meeting_df <- make_meeting_sheet(data$oar_evidence)

  lines <- c(
    "# 宫颈癌术后盆腔放疗 OAR 科室规范草案",
    "",
    paste0("生成时间: ", Sys.time()),
    "",
    "## 一、目的",
    "本文件用于宫颈癌术后盆腔放疗（以术后盆腔 IMRT/VMAT 为主）场景下 OAR 限制剂量、毒性终点和证据边界的整理，供科室 SOP 起草、计划审核与方法学写作使用。",
    "",
    "## 二、适用范围",
    "适用于术后盆腔外照射 45-50.4 Gy 常规分割场景；如合并同步顺铂，应优先关注骨髓剂量。",
    "",
    "## 三、核心原则",
    "1. 主表优先采用术后宫颈癌直接证据与协议限制。",
    "2. Bowel 必须按结构体系分开写：PC / bowel bag 与 SB/LB loops 不可互换。",
    "3. 固定 2/3/5 年风险列只有在文献明确报告时才填写；其余统一写 NR。",
    "4. Rectum 当前公开的术后特异性事件概率不足，因此将 protocol constraint 与 supportive dose-response 分开呈现。",
    "",
    "## 四、主约束摘要"
  )
  for (i in seq_len(nrow(summary_df))) {
    row <- summary_df[i, ]
    lines <- c(lines, paste0("- ", row$器官, " | ", row$约束层级, " | ", row$剂量限制, " | ", row$终点, " | ", row$风险摘要))
  }

  lines <- c(lines, "", "## 五、终极表格")
  for (i in seq_len(nrow(terminal_df))) {
    row <- terminal_df[i, ]
    lines <- c(lines, paste0(
      "- ", row$器官与结构定义,
      " | 约束分层: ", row$约束分层,
      " | 剂量限制: ", row$剂量限制,
      " | 2y G>=2: ", row$`2年风险_G>=2`,
      " | 2y G>=3: ", row$`2年风险_G>=3`,
      " | 3y G>=2: ", row$`3年风险_G>=2`,
      " | 3y G>=3: ", row$`3年风险_G>=3`,
      " | 5y G>=2: ", row$`5年风险_G>=2`,
      " | 5y G>=3: ", row$`5年风险_G>=3`
    ))
    lines <- c(lines, paste0("  定义：", row$毒性定义, "；终点：", row$终点口径, "；分级：", row$分级口径, "；时间口径：", row$时间口径, "；说明：", row$风险说明, "；证据：", row$参考文献))
  }

  lines <- c(lines, "", "## 六、证据缺口表")
  for (i in seq_len(nrow(gap_df))) {
    row <- gap_df[i, ]
    lines <- c(lines, paste0("- ", row$器官, " | 证据缺口: ", row$证据缺口, " | 当前规范写法: ", row$当前规范写法))
  }

  lines <- c(
    lines,
    "",
    "## 七、结构与终点定义",
    "1. PC / bowel bag：腹膜腔潜在肠内容空间勾画，不等同于逐袢小肠。",
    "2. SB/LB loops：小肠袢与大肠袢分开勾画，可使用 V15 SB / V15 LB 这类体积阈值。",
    "3. NR：文献未按固定2/3/5年累计发生率报告。",
    "4. NA：终点本质上不是2/3/5年累计风险，例如治疗期血液学毒性。",
    "5. supportive reference：非纯术后 IMRT/VMAT 的参考剂量反应数据，仅作趋势与定义补强。",
    "",
    "## 八、Bowel 结构分层说明",
    bowel_split_note,
    "",
    "## 九、Bladder / Rectum 症状定义与 CTCAE 细化"
  )
  for (i in seq_len(nrow(symptom_df))) {
    row <- symptom_df[i, ]
    lines <- c(lines, paste0(
      "- ", row$器官, " | ", row$CTCAE术语,
      " | G1: ", row$G1,
      " | G2: ", row$G2,
      " | G3: ", row$G3,
      " | G4: ", row$G4
    ))
    lines <- c(lines, paste0("  适用说明：", row$适用说明, "；参考：", row$参考文献))
  }

  lines <- c(
    lines,
    "",
    "## 十、Rectum 条目最终写法说明",
    rectum_supportive_note,
    "",
    "## 十一、科室会议版摘要"
  )
  for (i in seq_len(nrow(meeting_df))) {
    row <- meeting_df[i, ]
    lines <- c(lines, paste0("- ", row$器官, " | ", row$建议层级, " | ", row$建议阈值, " | ", row$会议提示, " | ", row$风险摘要))
  }

  lines <- c(
    lines,
    "",
    "## 十二、附录：specific vs pooled toxicity risk 定义",
    "1. 本项目当前主表以单一终点 specific toxicity risk 为主。",
    "2. 若未来引入 pooled/composite endpoint，必须单列定义，不能用单项终点相加替代。",
    "3. supportive rectum dose-response 证据用于补强剂量反应方向，不替代术后 IMRT/VMAT 主证据。",
    "",
    "## 十三、参考文献"
  )
  for (i in seq_len(nrow(data$literature))) {
    lines <- c(lines, paste0(i, ". ", data$literature$citation[i]))
  }
  out <- file.path(output_dir, "PORT_Clinical_Standard_Guideline.md")
  writeLines(lines, out, useBytes = TRUE)
  out
}

create_port_markdown_simplified <- function(output_dir = here::here("output", "tables")) {
  fs::dir_create(output_dir, recurse = TRUE)
  data <- load_port_data()
  meeting_df <- make_meeting_sheet(data$oar_evidence)
  lines <- c(
    "# 宫颈癌术后盆腔放疗 OAR 科室会议版摘要",
    "",
    paste0("生成时间: ", Sys.time()),
    "",
    "## 一、决策摘要"
  )
  for (i in seq_len(nrow(meeting_df))) {
    row <- meeting_df[i, ]
    lines <- c(lines, paste0("- ", row$器官, " | ", row$建议层级, " | ", row$建议阈值, " | ", row$会议提示))
  }
  lines <- c(
    lines,
    "",
    "## 二、说明",
    "1. Bowel 必须先区分 PC/bowel bag 与 SB/LB loops。",
    "2. 固定 2/3/5 年风险未报告时统一写 NR，不补估。",
    "3. Rectum/Bladder 仍以协议主锚点为主，不把旁证外推为术后 PORT 标准。",
    ""
  )
  out <- file.path(output_dir, "PORT_Clinical_Standard_Guideline_简化版.md")
  writeLines(lines, out, useBytes = TRUE)
  out
}

create_port_excel <- function(output_dir = here::here("output", "tables")) {
  if (!has_openxlsx) return(NULL)
  data <- load_port_data()
  fs::dir_create(output_dir, recurse = TRUE)
  wb <- openxlsx::createWorkbook()
  openxlsx::addWorksheet(wb, "封面")
  openxlsx::writeData(wb, "封面", tibble(项目 = "PORT_cervical_OAR", 版本 = data$meta$version, 场景 = data$meta$dose_note))
  openxlsx::addWorksheet(wb, "SOP主表_摘要")
  openxlsx::writeData(wb, "SOP主表_摘要", make_summary_sheet(data$oar_evidence))
  openxlsx::addWorksheet(wb, "终极表格")
  openxlsx::writeData(wb, "终极表格", make_terminal_table_sheet(data$oar_evidence))
  openxlsx::addWorksheet(wb, "证据缺口")
  openxlsx::writeData(wb, "证据缺口", make_gap_sheet())
  openxlsx::addWorksheet(wb, "会议版摘要")
  openxlsx::writeData(wb, "会议版摘要", make_meeting_sheet(data$oar_evidence))
  openxlsx::addWorksheet(wb, "术语说明")
  openxlsx::writeData(wb, "术语说明", make_term_sheet())
  openxlsx::addWorksheet(wb, "证据分层规则")
  openxlsx::writeData(wb, "证据分层规则", make_evidence_rules_sheet())
  openxlsx::addWorksheet(wb, "Specific_vs_Pooled")
  openxlsx::writeData(wb, "Specific_vs_Pooled", make_specific_vs_pooled_sheet())
  openxlsx::addWorksheet(wb, "Bladder_Rectum_CTCAE")
  openxlsx::writeData(wb, "Bladder_Rectum_CTCAE", make_symptom_definition_sheet())
  openxlsx::addWorksheet(wb, "计划审核模板")
  openxlsx::writeData(wb, "计划审核模板", make_review_template_sheet())
  openxlsx::addWorksheet(wb, "OAR_作者明示与参考")
  openxlsx::writeData(wb, "OAR_作者明示与参考", make_authoritative_sheet(data$oar_evidence))
  openxlsx::addWorksheet(wb, "文献信息")
  openxlsx::writeData(wb, "文献信息", data$literature)
  out <- file.path(output_dir, "PORT_Clinical_Standard_Tables.xlsx")
  openxlsx::saveWorkbook(wb, out, overwrite = TRUE)
  out
}

create_port_word <- function(output_dir = here::here("output", "tables")) {
  if (!has_officer) return(NULL)
  data <- load_port_data()
  fs::dir_create(output_dir, recurse = TRUE)
  officer <- asNamespace("officer")
  out <- file.path(output_dir, "PORT_Clinical_Standard_Guideline.docx")
  tmp_out <- file.path(output_dir, "PORT_Clinical_Standard_Guideline.tmp.docx")
  doc <- officer$read_docx()
  doc <- officer$body_add_par(doc, "宫颈癌术后盆腔放疗 OAR 科室规范草案", style = "heading 1")
  doc <- officer$body_add_par(doc, paste("版本:", data$meta$version), style = "Normal")
  doc <- officer$body_add_par(doc, paste("生成时间:", Sys.time()), style = "Normal")
  doc <- officer$body_add_par(doc, "批准: __________    审核: __________    起草: __________", style = "Normal")
  doc <- officer$body_add_par(doc, "一、主约束摘要", style = "heading 2")
  doc <- officer$body_add_table(doc, value = make_summary_sheet(data$oar_evidence))
  doc <- officer$body_add_par(doc, "二、终极表格", style = "heading 2")
  doc <- officer$body_add_table(doc, value = make_terminal_table_sheet(data$oar_evidence))
  doc <- officer$body_add_par(doc, "三、证据缺口表", style = "heading 2")
  doc <- officer$body_add_table(doc, value = make_gap_sheet())
  doc <- officer$body_add_par(doc, "四、Bowel 结构分层说明", style = "heading 2")
  doc <- officer$body_add_par(doc, bowel_split_note, style = "Normal")
  doc <- officer$body_add_par(doc, "五、Rectum 条目最终写法说明", style = "heading 2")
  doc <- officer$body_add_par(doc, rectum_supportive_note, style = "Normal")
  doc <- officer$body_add_par(doc, "六、Bladder / Rectum 症状定义与 CTCAE 细化", style = "heading 2")
  doc <- officer$body_add_table(doc, value = make_symptom_definition_sheet())
  doc <- officer$body_add_par(doc, "七、科室会议版摘要", style = "heading 2")
  doc <- officer$body_add_table(doc, value = make_meeting_sheet(data$oar_evidence))
  doc <- officer$body_add_par(doc, "八、OAR证据总表", style = "heading 2")
  doc <- officer$body_add_table(doc, value = make_authoritative_sheet(data$oar_evidence))
  doc <- officer$body_add_par(doc, "九、参考文献", style = "heading 2")
  doc <- officer$body_add_table(doc, value = data$literature)
  if (file.exists(tmp_out)) unlink(tmp_out)
  print(doc, target = tmp_out)
  if (file.exists(out)) unlink(out)
  file.rename(tmp_out, out)
  out
}

create_port_word_simplified <- function(output_dir = here::here("output", "tables")) {
  if (!has_officer) return(NULL)
  data <- load_port_data()
  fs::dir_create(output_dir, recurse = TRUE)
  officer <- asNamespace("officer")
  out <- file.path(output_dir, "PORT_Clinical_Standard_Guideline_简化版.docx")
  tmp_out <- file.path(output_dir, "PORT_Clinical_Standard_Guideline_简化版.tmp.docx")
  doc <- officer$read_docx()
  doc <- officer$body_add_par(doc, "宫颈癌术后盆腔放疗 OAR 科室会议版摘要", style = "heading 1")
  doc <- officer$body_add_par(doc, paste("版本:", data$meta$version), style = "Normal")
  doc <- officer$body_add_par(doc, paste("生成时间:", Sys.time()), style = "Normal")
  doc <- officer$body_add_par(doc, "一、会议版摘要", style = "heading 2")
  doc <- officer$body_add_table(doc, value = make_meeting_sheet(data$oar_evidence))
  doc <- officer$body_add_par(doc, "二、说明", style = "heading 2")
  for (line in c(
    "1. Bowel 必须先区分 PC/bowel bag 与 SB/LB loops。",
    "2. 固定 2/3/5 年风险未报告时统一写 NR，不补估。",
    "3. Rectum/Bladder 仍以协议主锚点为主，不把旁证外推为术后 PORT 标准。"
  )) doc <- officer$body_add_par(doc, line, style = "Normal")
  if (file.exists(tmp_out)) unlink(tmp_out)
  print(doc, target = tmp_out)
  if (file.exists(out)) unlink(out)
  file.rename(tmp_out, out)
  out
}

main_generate_clinical_tables <- function() {
  list(
    excel = create_port_excel(),
    word = create_port_word(),
    markdown = create_port_markdown(),
    word_simple = create_port_word_simplified(),
    markdown_simple = create_port_markdown_simplified()
  )
}

if (!interactive()) {
  main_generate_clinical_tables()
}
