# PORT_cervical_OAR

宫颈癌术后盆腔放疗 OAR 科室规范项目。

当前版本：`0.0.3`

## 项目目标
- 建立术后盆腔 IMRT/VMAT 场景的 OAR SOP 工作底稿
- 区分协议约束、术后直接证据、支持性剂量-毒性参考
- 输出可直接用于科室规范、计划审核和方法学写作的表格与文档

## 当前覆盖器官
- Peritoneal cavity / bowel bag
- Small bowel / large bowel loops
- Small bowel loops
- Rectum
- Bladder
- Femoral heads
- Pelvic bone marrow

## 当前证据分层
- `direct_postop`: 术后宫颈癌场景的直接证据
- `protocol_constraint`: RTOG/方案中的计划学锚点
- `supportive_reference`: 非纯术后 IMRT/VMAT 的补强证据，仅用于趋势、定义和附录

## Bowel 当前处理原则
- `PC / bowel bag` 与 `SB/LB loops` 分开写，阈值不互换
- `PC / bowel bag`：
  - `RTOG 0418 V40Gy <30%` 作为协议硬约束
  - `Chopra 2015` 的 `PC V30<900 cc`、`PC V40<750 cc` 作为优化层
- `SB/LB loops`：
  - `Chopra 2014` 的 `V15 SB<275 cc`、`V15 LB<250 cc` 作为 severe late bowel toxicity 的 preferred threshold
- `Small bowel loops only`：
  - `Chen 2014` 的 `Dmax<=55.86 Gy`、`V40 ratio<28%` 只用于慢性 `G1-2` GI 风险讨论

## Rectum 当前处理原则
- 主条目统一采用 `RTOG 0418` 的 `V30Gy <60%`
- 当前公开文献缺少稳定的术后 PORT 直肠特异性 `2-5 年` 剂量-概率锚点
- `Zhou 2016`、`Ujaimi 2017`、`Chun 2004` 仅作为支持性直肠 dose-response / symptom 参考
- 这些支持性数字不直接写成术后 IMRT/VMAT 已验证概率

## Bladder / Rectum 症状定义
项目已补入按 `CTCAE v3.0` 细化的症状条目，当前包括：
- Rectum: `Proctitis`, `Hemorrhage, GI - Rectum`
- Bladder: `Cystitis`, `Hemorrhage, GU - Bladder`, `Urinary incontinence`

## 输出文件
- `output/tables/PORT_Clinical_Standard_Tables.xlsx`
- `output/tables/PORT_Clinical_Standard_Guideline.docx`
- `output/tables/PORT_Clinical_Standard_Guideline.md`
- `output/tables/PORT_Clinical_Standard_Guideline_简化版.docx`
- `output/tables/PORT_Clinical_Standard_Guideline_简化版.md`

## 运行方式
```bash
Rscript run_analysis.R
```
