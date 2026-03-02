# PORT_cervical_OAR Quick Start

## 一键运行

```r
source("run_analysis.R")
```

生成：
- `PORT_Clinical_Standard_Tables.xlsx`
- `PORT_Clinical_Standard_Guideline.docx`
- `PORT_Clinical_Standard_Guideline.md`
- `PORT_Clinical_Standard_Guideline_简化版.docx`
- `PORT_Clinical_Standard_Guideline_简化版.md`

## 当前 SOP 主表重点

- Small bowel / bowel bag: `V40Gy <30%`
- Bladder: `V45Gy <35%`
- Rectum: `V30Gy <60%` as protocol anchor
- Femoral heads: `V30Gy <=15%`
- Pelvic bone marrow: `V40<=37%` or `median dose<=34.2 Gy` when concurrent cisplatin is planned

## 解释规则

- `direct_postop` 可以进入主表
- `protocol_constraint` 可以进入主表，但不等于已验证的概率模型
- `supportive_reference` 只进附录或讨论
- `specific toxicity risk` 优先于不清晰的 pooled/composite 表述

