# QUICK_START

## 版本
当前版本：`0.0.3`

## 一句话原则
- 术后直接证据优先
- 协议约束与临床概率分开写
- bowel 先判定结构体系，再套对应阈值
- supportive rectum references 不冒充术后 PORT 主概率
- Bladder / Rectum 症状定义按 CTCAE 术语拆分记录

## 当前主锚点
- PC / bowel bag: `V40Gy <30%`
- PC optimization: `V30<900 cc`, `V40<750 cc`
- SB/LB loops: `V15 SB<275 cc`, `V15 LB<250 cc`
- Bladder: `V45Gy <35%`
- Rectum: `V30Gy <60%` as protocol anchor
- Femoral heads: `V30Gy <=15%`
- Pelvic bone marrow: `V40<=37%` or `median dose<=34.2 Gy`

## Bowel 写法
主表统一分两套：
- `PC / bowel bag`
- `SB/LB loops`

补充条目：
- `Small bowel loops Dmax<=55.86 Gy and V40 ratio<28%` (`Chen 2014`) 只用于慢性 `G1-2` GI 风险讨论

## Rectum 写法
主表统一写：
- `Rectum: V30Gy <60%`
- `Endpoint: late rectal toxicity control anchor`
- `Risk text: primary planning anchor; direct postoperative rectum-specific dose-probability remains limited`

附录/讨论可写：
- `D2cc EQD2 >=73.5 Gy -> about 10% >=G3` (`Zhou 2016`)
- `Rectum V55Gy higher volume associated with about 29% 3-year >=G2 toxicity` (`Ujaimi 2017`)
- `Rectal bleeding G2-3 about 8.5%` (`Chun 2004`)

## CTCAE 细化
Excel 中新增：
- `Bladder_Rectum_CTCAE`

用于统一记录：
- Proctitis
- Rectal hemorrhage
- Cystitis
- Bladder hemorrhage
- Urinary incontinence
