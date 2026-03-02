# QUICK_START

## 版本
当前版本：`0.0.2`

## 一句话原则
- 术后直接证据优先
- 协议约束与临床概率分开写
- supportive rectum references 不冒充术后 PORT 主概率
- Bladder / Rectum 症状定义按 CTCAE 术语拆分记录

## 当前主锚点
- Small bowel / bowel bag: `V40Gy <30%`
- Bladder: `V45Gy <35%`
- Rectum: `V30Gy <60%` as protocol anchor
- Femoral heads: `V30Gy <=15%`
- Pelvic bone marrow: `V40<=37%` or `median dose<=34.2 Gy`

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
