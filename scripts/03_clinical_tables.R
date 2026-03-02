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

make_term_sheet <- function() {
  tibble(
    术语 = c(
      "Bowel bag / peritoneal cavity",
      "Small bowel loops",
      "direct_postop",
      "supportive_reference",
      "protocol_constraint"
    ),
    说明 = c(
      "腹膜腔潜在肠内容空间勾画法，常用于术后盆腔 IMRT/VMAT 协议；与逐袢小肠口径不同。",
      "逐袢小肠勾画法，常见于某些历史小肠 DVH 阈值；不能与 bowel bag 阈值直接互换。",
      "术后宫颈癌盆腔放疗场景中的直接证据，可进入 SOP 主表。",
      "非纯术后 IMRT/VMAT 的支持性剂量-毒性参考，只能作为附录或讨论补强。",
      "方案或协议中的计划学限制，优先用于合规与计划审核，不必等同于已验证的临床风险概率。"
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
      "指单一明确终点风险，例如 rectal bleeding、late GU toxicity、GI obstruction、hematologic toxicity。",
      "若未来引入 pooled/composite endpoint，需单独标注，不能用单项终点简单相加替代。当前 PORT 主表以单一终点风险为主。",
      "本项目对术后盆腔放疗 OAR 以结构定义清楚、时间点清楚、终点清楚的单项风险优先；对支持性 rectum dose-response 证据单列为 reference evidence。",
      "RTOG 0418; Klopp 2013; Tsuchida 2019; Zhou 2016; Ujaimi 2017."
    )
  )
}

make_review_template_sheet <- function() {
  tibble(
    字段 = c(
      "病例编号", "计划日期", "主治医师", "物理师", "技术员/执行人",
      "处方", "是否同步顺铂", "Bowel bag结构口径", "Rectum结构口径", "Bladder V45", "Rectum V30",
      "Bowel bag V40", "Femoral head V30", "Pelvic BM V40", "Pelvic BM中位剂量",
      "未满足项", "取舍依据", "替代控制措施", "审核结论", "复核人"
    ),
    填写说明 = c(
      "唯一识别码", "YYYY-MM-DD", "签名/姓名", "签名/姓名", "签名/姓名",
      "45-50.4 Gy / 1.8 Gy or actual regimen", "是/否", "bowel bag / peritoneal cavity or loops", "按协议说明", "记录百分比", "记录百分比",
      "记录百分比", "记录百分比", "记录百分比", "记录Gy",
      "列出超限指标", "说明肿瘤控制与 OAR 风险权衡", "如摆位优化、重计划、加强随访", "通过/附条件通过/退回优化", "签名/姓名"
    )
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
      终点定义 = definition,
      用途 = evidence_use,
      备注 = notes,
      参考文献 = reference_short
    )
}

create_port_markdown <- function(output_dir = here::here("output", "tables")) {
  fs::dir_create(output_dir, recurse = TRUE)
  data <- load_port_data()
  summary_df <- make_summary_sheet(data$oar_evidence)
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
    "2. supportive reference 仅作补强，不直接等同于术后 IMRT/VMAT 主概率。",
    "3. bowel bag / peritoneal cavity 与 small bowel loops 属不同勾画口径，不可互换。",
    "4. 直肠当前公开的术后特异性事件概率不足，因此将 protocol constraint 与 supportive dose-response 分开呈现。",
    "",
    "## 四、主约束摘要"
  )
  for (i in seq_len(nrow(summary_df))) {
    row <- summary_df[i, ]
    lines <- c(lines, paste0("- ", row$器官, " | ", row$约束层级, " | ", row$剂量限制, " | ", row$终点, " | ", row$风险摘要))
  }
  lines <- c(
    lines,
    "",
    "## 五、建议写入 SOP 的条款草案",
    "1. 小肠/肠袋：若采用 bowel bag / peritoneal cavity 口径，优先满足 V40Gy <30%。",
    "2. 膀胱：优先满足 V45Gy <35%。",
    "3. 直肠：按协议先控制 V30Gy <60%，并在附录中保留 supportive rectal dose-response 证据，不直接写成 PORT 特异性概率。",
    "4. 股骨头：V30Gy <=15% 作为计划学硬约束。",
    "5. 骨髓：若同步顺铂，建议将 BM V40<=37% 或 BM 中位剂量 <=34.2 Gy 作为关键优化目标。",
    "",
    "## 六、结构与终点定义",
    "1. bowel bag / peritoneal cavity：腹膜腔潜在肠内容空间勾画，不等同于逐袢小肠。",
    "2. specific toxicity risk：指单一明确终点风险，例如 late GI obstruction、late GU toxicity、rectal bleeding、hematologic toxicity。",
    "3. supportive reference：非纯术后 IMRT/VMAT 的参考剂量反应数据，仅作趋势与定义补强。",
    "",
    "## 七、各器官主表"
  )
  for (organ_name in unique(data$oar_evidence$organ)) {
    organ_df <- data$oar_evidence %>% filter(organ == organ_name)
    lines <- c(lines, paste0("### ", organ_name))
    for (i in seq_len(nrow(organ_df))) {
      row <- organ_df[i, ]
      lines <- c(lines, paste0(
        "- ", row$dose_metric, " ", row$dose_limit,
        " | ", row$endpoint,
        " | ", row$grade_scope,
        " | ", row$timepoint,
        " | ", row$risk_text,
        " | ", row$evidence_tier,
        " | ", row$reference_short
      ))
      lines <- c(lines, paste0("  说明：", row$definition, "；备注：", row$notes))
    }
    lines <- c(lines, "")
  }
  lines <- c(
    lines,
    "## 八、附录：specific vs pooled toxicity risk 定义",
    "1. 本项目当前主表以单一终点 specific toxicity risk 为主。",
    "2. 若未来引入 pooled/composite endpoint，必须单列定义，不能用单项终点相加替代。",
    "3. supportive rectum dose-response 证据用于补强剂量反应方向，不替代术后 IMRT/VMAT 主证据。",
    "",
    "## 九、参考文献"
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
  summary_df <- make_summary_sheet(data$oar_evidence)
  lines <- c(
    "# 宫颈癌术后盆腔放疗 OAR 草案（简化版）",
    "",
    paste0("生成时间: ", Sys.time()),
    "",
    "## 一、主约束摘要"
  )
  for (i in seq_len(nrow(summary_df))) {
    row <- summary_df[i, ]
    lines <- c(lines, paste0("- ", row$器官, " | ", row$剂量限制, " | ", row$终点, " | ", row$风险摘要))
  }
  lines <- c(
    lines,
    "",
    "## 二、审核要点",
    "1. 先确认 bowel bag / peritoneal cavity 与 small bowel loops 的勾画口径。",
    "2. 同步顺铂时，骨髓优化优先级显著提高。",
    "3. 直肠 dose-response 的概率性数字以 supportive reference 单列，不直接写成术后 IMRT 主风险。",
    "",
    "## 三、附注",
    "1. specific toxicity risk 指单一终点风险。",
    "2. pooled/composite endpoint 若后续采用，需单列定义。",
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
  openxlsx::addWorksheet(wb, "术语说明")
  openxlsx::writeData(wb, "术语说明", make_term_sheet())
  openxlsx::addWorksheet(wb, "证据分层规则")
  openxlsx::writeData(wb, "证据分层规则", make_evidence_rules_sheet())
  openxlsx::addWorksheet(wb, "Specific_vs_Pooled")
  openxlsx::writeData(wb, "Specific_vs_Pooled", make_specific_vs_pooled_sheet())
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
  blocks <- list(
    "一、适用范围" = c(
      "适用于宫颈癌术后盆腔 IMRT/VMAT 45-50.4 Gy 常规分割场景。",
      "若合并同步顺铂，应提升骨髓约束优先级。"
    ),
    "二、核心原则" = c(
      "1. 主表优先采用术后宫颈癌直接证据与协议限制。",
      "2. supportive reference 仅作补强，不直接等同于术后 IMRT/VMAT 主概率。",
      "3. bowel bag / peritoneal cavity 与 small bowel loops 口径不得互换。"
    ),
    "三、主约束摘要" = NULL,
    "四、条款草案" = c(
      "1. 若采用 bowel bag / peritoneal cavity 口径，小肠 / 肠袋优先满足 V40Gy <30%。",
      "2. 膀胱优先满足 V45Gy <35%。",
      "3. 直肠按协议先控制 V30Gy <60%；supportive rectal dose-response 证据仅作附录参考。",
      "4. 股骨头 V30Gy <=15%。",
      "5. 同步顺铂时，建议将骨髓 V40<=37% 或中位剂量 <=34.2 Gy 作为关键优化目标。"
    ),
    "五、附录：specific vs pooled 定义" = c(
      "1. 本项目主表以单一终点 specific toxicity risk 为主。",
      "2. pooled/composite endpoint 若后续采用，需单列定义，不用单项终点相加替代。"
    )
  )
  for (nm in names(blocks)) {
    doc <- officer$body_add_par(doc, nm, style = "heading 2")
    if (nm == "三、主约束摘要") {
      doc <- officer$body_add_table(doc, value = make_summary_sheet(data$oar_evidence))
    } else {
      for (line in blocks[[nm]]) doc <- officer$body_add_par(doc, line, style = "Normal")
    }
  }
  doc <- officer$body_add_par(doc, "六、OAR证据总表", style = "heading 2")
  doc <- officer$body_add_table(doc, value = make_authoritative_sheet(data$oar_evidence))
  doc <- officer$body_add_par(doc, "七、参考文献", style = "heading 2")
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
  doc <- officer$body_add_par(doc, "宫颈癌术后盆腔放疗 OAR 草案（简化版）", style = "heading 1")
  doc <- officer$body_add_par(doc, paste("版本:", data$meta$version), style = "Normal")
  doc <- officer$body_add_par(doc, paste("生成时间:", Sys.time()), style = "Normal")
  doc <- officer$body_add_par(doc, "一、主约束摘要", style = "heading 2")
  doc <- officer$body_add_table(doc, value = make_summary_sheet(data$oar_evidence))
  doc <- officer$body_add_par(doc, "二、审核要点", style = "heading 2")
  for (line in c(
    "1. 先确认 bowel bag/peritoneal cavity 与 small bowel loops 的勾画口径。",
    "2. 同步顺铂时优先优化骨髓。",
    "3. 直肠 supportive dose-response 证据不能直接替代术后 IMRT 主风险。",
    "4. specific toxicity risk 与 future pooled/composite endpoint 需分开解释。"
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
