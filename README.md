# PORT_cervical_OAR

## 项目概述

本项目用于建立“宫颈癌术后盆腔放疗（以术后盆腔 IMRT/VMAT 为主）”场景下 OAR 剂量限制与毒性证据的科室 SOP 草案。

当前版本聚焦以下器官与结构：
- Small bowel / bowel bag
- Rectum
- Bladder
- Femoral heads
- Pelvic bone marrow

## 当前版本原则

- 主表优先采用术后宫颈癌直接证据与协议限制
- supportive reference 仅作补强，不直接替代术后 IMRT/VMAT 主概率
- bowel bag / peritoneal cavity 与 small bowel loops 口径分开处理
- 直肠 PORT 特异性公开事件概率有限，因此将 protocol constraint 与 supportive rectal dose-response 分开呈现

## 主要输出

- `output/tables/PORT_Clinical_Standard_Tables.xlsx`
- `output/tables/PORT_Clinical_Standard_Guideline.docx`
- `output/tables/PORT_Clinical_Standard_Guideline.md`
- `output/tables/PORT_Clinical_Standard_Guideline_简化版.docx`
- `output/tables/PORT_Clinical_Standard_Guideline_简化版.md`

## 结构化证据边界

- `direct_postop`: 术后宫颈癌盆腔放疗直接证据，可进入主表
- `protocol_constraint`: 协议计划限制，可进入主表，但应与临床风险概率区分
- `supportive_reference`: 支持性剂量反应证据，仅用于附录和方法学讨论

## 术语边界

- `specific toxicity risk`: 单一明确终点风险，如 late GI obstruction、late GU toxicity、rectal bleeding、hematologic toxicity
- `pooled/composite endpoint`: 若未来引入，必须单列定义，不能由单项终点求和替代
- `bowel bag / peritoneal cavity`: 腹膜腔潜在肠内容空间口径
- `small bowel loops`: 逐袢小肠口径

## 主要参考文献来源

- RTOG 0418 protocol
- Klopp 2013 hematologic toxicity in RTOG 0418
- RTOG 1203 patient-reported toxicity
- Tsuchida 2019 postoperative cervical IMRT
- QUANTEC 2010 small bowel
- Jadon 2019 bowel dose-volume review
- Zhou 2016 rectal dose-response
- Ujaimi 2017 rectal late toxicity
- Chun 2004 rectal bleeding

## 使用方法

```r
source("run_analysis.R")
```

