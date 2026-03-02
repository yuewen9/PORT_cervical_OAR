# 宫颈癌术后盆腔放疗 OAR 科室规范草案

生成时间: 2026-03-03 00:45:51.570801

## 一、目的
本文件用于宫颈癌术后盆腔放疗（以术后盆腔 IMRT/VMAT 为主）场景下 OAR 限制剂量、毒性终点和证据边界的整理，供科室 SOP 起草、计划审核与方法学写作使用。

## 二、适用范围
适用于术后盆腔外照射 45-50.4 Gy 常规分割场景；如合并同步顺铂，应优先关注骨髓剂量。

## 三、核心原则
1. 主表优先采用术后宫颈癌直接证据与协议限制。
2. Bowel 必须按结构体系分开写：PC / bowel bag 与 SB/LB loops 不可互换。
3. supportive reference 仅作补强，不直接等同于术后 IMRT/VMAT 主概率。
4. Rectum 当前公开的术后特异性事件概率不足，因此将 protocol constraint 与 supportive dose-response 分开呈现。

## 四、主约束摘要
- Peritoneal cavity / bowel bag | Hard | V40Gy <30% | Protocol planning limit | Protocol constraint; NR as fixed 2/3/5-year event probability
- Peritoneal cavity / bowel bag | Planning aim | PC V30 / V40 <900 cc / <750 cc | Late bowel toxicity and acute GI toxicity signal | Late bowel toxicity grades I/II/III/IV/V: 35.9%/45.6%/11.7%/4.8%/1.9%; PC V30>=900 cc predicted acute >=G2; PC V40>=750 cc associated with late toxicity
- Small bowel / large bowel loops | Preferred | V15Gy SB / V15Gy LB <275 cc / <250 cc | Late bowel toxicity | >=G2 30.9%; >=G3 12.6%; restricting V15 SB and V15 LB below thresholds can reduce late >=G3 toxicity to <5%
- Rectum | Hard | V30Gy <60% | Late rectal toxicity control anchor | Primary planning anchor; direct postoperative rectum-specific dose-probability remains limited
- Bladder | Hard | V45Gy <35% | Late GU toxicity | >=G2 0%
- Femoral heads | Hard | V30Gy <=15% | Plan compliance | Protocol constraint; clinical event rate not quantified in this project
- Pelvic bone marrow | Key optimization | V40 / median dose V40<=37% or median dose<=34.2 Gy | Hematologic toxicity | 75% when V40>37% vs 40% when V40<=37%

## 五、建议写入 SOP 的条款草案
1. 若采用 PC / bowel bag 口径，优先满足 RTOG 0418 的 V40Gy <30%；可进一步以 PC V30<900 cc、PC V40<750 cc 作为优化阈值。
2. 若采用 SB/LB loops 口径，可将 V15 SB<275 cc 与 V15 LB<250 cc 作为 severe late bowel toxicity 的 preferred threshold。
3. 膀胱：优先满足 V45Gy <35%；晚期 GU >=G2 的术后锚点可引用 Tsuchida 2019，但不拆解成已验证的 V45-specific 亚终点概率。
4. 直肠：统一按 RTOG 0418 的 V30Gy <60% 作为主条目写入；支持性直肠剂量反应概率仅保留在附录或方法学讨论中。
5. 股骨头：V30Gy <=15% 作为计划学硬约束。
6. 骨髓：若同步顺铂，建议将 BM V40<=37% 或 BM 中位剂量 <=34.2 Gy 作为关键优化目标。

## 六、结构与终点定义
1. PC / bowel bag：腹膜腔潜在肠内容空间勾画，不等同于逐袢小肠。
2. SB/LB loops：小肠袢与大肠袢分开勾画，可使用 V15 SB / V15 LB 这类体积阈值。
3. specific toxicity risk：指单一明确终点风险，例如 late bowel toxicity、late GU toxicity、rectal bleeding、hematologic toxicity。
4. supportive reference：非纯术后 IMRT/VMAT 的参考剂量反应数据，仅作趋势与定义补强。
5. Rectum 最终主写法采用协议主锚点，不把支持性文献中的直肠概率误写成 PORT 已验证结果。

## 七、Bowel 结构分层说明
Bowel 现按两套结构体系呈现： (1) peritoneal cavity / bowel bag 体系，以 RTOG 0418 的 PC V40Gy <30% 为协议硬约束， 并以 Chopra 2015 的 PC V30<900 cc、PC V40<750 cc 作为优化层； (2) SB/LB loops 体系，以 Chopra 2014 的 V15 SB<275 cc、V15 LB<250 cc 作为 severe late bowel toxicity 的终点依赖阈值。 Chen 2014 仅用于补充 small bowel loops 的慢性 G1-2 GI 风险，不替代 severe late bowel injury 阈值。

## 八、Bladder / Rectum 症状定义与 CTCAE 细化
- Rectum | Proctitis | G1: 直肠不适，无需干预。 | G2: 症状存在但不影响日常生活，需要药物或局部处理。 | G3: 影响日常生活，或出现大便失禁，或需要操作性干预。 | G4: 穿孔、坏死或其他危及生命后果。
  适用说明：用于放射性直肠炎/直肠刺激症状记录。；参考：CTCAE v3.0
- Rectum | Hemorrhage, GI - Rectum | G1: 轻微出血，无需干预。 | G2: 有症状出血，需要药物处理或小范围止血操作。 | G3: 需要输血，或需要介入、内镜或手术止血。 | G4: 危及生命，需要紧急重大干预。
  适用说明：用于直肠出血事件登记，强调是否达到输血或侵入性止血阈值。；参考：CTCAE v3.0
- Bladder | Cystitis | G1: 无症状。 | G2: 尿频/尿痛或肉眼血尿。 | G3: 需要输血、静脉镇痛或膀胱冲洗等积极处理。 | G4: 灾难性出血或需要重大非择期干预。
  适用说明：用于膀胱炎、尿频尿痛和肉眼血尿记录。；参考：CTCAE v3.0
- Bladder | Hemorrhage, GU - Bladder | G1: 轻微或镜下血尿，无需干预。 | G2: 肉眼血尿，需要药物处理或膀胱冲洗。 | G3: 需要输血、介入、内镜、手术或放疗止血。 | G4: 危及生命，需要紧急重大干预。
  适用说明：用于膀胱出血/血尿事件记录。；参考：CTCAE v3.0
- Bladder | Urinary incontinence | G1: 偶发性漏尿，不需尿垫。 | G2: 自发性尿失禁，需要尿垫。 | G3: 影响日常生活，或需要积极干预。 | G4: 需要手术干预。
  适用说明：用于放疗后尿控功能受损记录。；参考：CTCAE v3.0

## 九、Rectum 条目最终写法说明
Rectum 当前公开术后 PORT 直肠特异性剂量-概率证据不足， 因此主表仅保留 RTOG 0418 的 V30Gy <60% 作为协议主锚点。 支持性文献用于说明剂量反应方向：Zhou 2016 提示 D2cc EQD2 73.5 Gy 对应约 10% 的 >=G3 晚期直肠副反应概率； Ujaimi 2017 报告较高 Rectum V55Gy 与约 3 年 >=G2 晚期直肠毒性相关； Chun 2004 提供 G2-3 直肠出血约 8.5% 的症状级参考。 这些数字不应写成术后 IMRT/VMAT 已验证的直接概率。

## 十、各器官主表
### Peritoneal cavity / bowel bag
- V40Gy <30% | Protocol planning limit | N/A | Planning phase | Protocol constraint; NR as fixed 2/3/5-year event probability | protocol_constraint | RTOG 0418 Protocol
  说明：RTOG 0418 protocol constraint for postoperative pelvic IMRT planning compliance；备注：Use only when structure is peritoneal cavity / bowel bag; do not interchange with small bowel loops
- PC V30 / V40 <900 cc / <750 cc | Late bowel toxicity and acute GI toxicity signal | >=G2 and >=G3 late bowel toxicity | Median follow-up 26 months | Late bowel toxicity grades I/II/III/IV/V: 35.9%/45.6%/11.7%/4.8%/1.9%; PC V30>=900 cc predicted acute >=G2; PC V40>=750 cc associated with late toxicity | direct_postop | Chopra 2015
  说明：Comparative contouring study using actual event data and logistic threshold plots in postoperative cervical chemoradiation；备注：Use as optimization thresholds only in PC contouring workflows; fixed 2/3/5-year KM values were not reported
- Bowel bag V45Gy <195 cc | Acute GI toxicity association | Mostly G1-2 | Acute phase | Association reported; acute G3 uncommon | supportive_reference | QUANTEC 2010 + Jadon 2019 + Yoder 2026
  说明：Historical bowel bag threshold from QUANTEC-era literature and later reviews；备注：Cannot be mixed with small bowel loops V15 constraints

### Small bowel / large bowel loops
- V15Gy SB / V15Gy LB <275 cc / <250 cc | Late bowel toxicity | >=G3 | Median follow-up 18 months | >=G2 30.9%; >=G3 12.6%; restricting V15 SB and V15 LB below thresholds can reduce late >=G3 toxicity to <5% | direct_postop | Chopra 2014
  说明：Prospective postoperative cervical radiation study with CTCAE v3.0 bowel toxicity scoring；备注：Applies only to loop-based contouring. PubMed abstract provides the strongest usable summary threshold.

### Small bowel loops
- Dmax / V40 ratio <=55.86 Gy / <28% | Chronic GI complications | G1-2 | Median follow-up 16 months | G1 26%; G2 7%; G3 0% | direct_postop | Chen 2014
  说明：Postoperative IMRT study linking small bowel loop maximum dose and V40 ratio with chronic grade 1-2 GI complications；备注：Useful for chronic low-grade GI risk discussion; not a severe late bowel injury threshold

### Rectum
- V30Gy <60% | Late rectal toxicity control anchor | Protocol anchor | Planning phase | Primary planning anchor; direct postoperative rectum-specific dose-probability remains limited | protocol_constraint | RTOG 0418 Protocol
  说明：RTOG 0418 protocol constraint used as the main postoperative planning anchor for rectal protection；备注：Use as the final Rectum main entry in SOP. Public postoperative IMRT literature does not provide a stable rectum-specific 2-5 year dose-probability anchor.
- D2cc EQD2 >=73.5 Gy | Late severe rectal side effect | >=G3 | Model probability | About 10% probability | supportive_reference | Zhou 2016
  说明：Late severe rectal side effect probability from CT-based cervical brachytherapy dose-response model；备注：Supportive rectal dose-response only; not a postoperative IMRT direct estimate
- Rectum V55Gy Higher volume associated with risk | Late rectal toxicity | >=G2 | 3 years | About 29% cumulative incidence | supportive_reference | Ujaimi 2017
  说明：Intermediate rectal dose-volume parameter associated with Grade 2 or higher late rectal toxicity；备注：Supportive evidence for dose-response direction, not a PORT-only anchor
- Dose metric not specified Not applicable | Rectal bleeding | G2-3 | Late phase | About 8.5% | supportive_reference | Chun 2004
  说明：Symptom-specific rectal bleeding rate after pelvic irradiation, useful for intervention-threshold context；备注：Use for symptom interpretation only; not a postoperative IMRT planning threshold

### Bladder
- V45Gy <35% | Late GU toxicity | >=G2 | Median follow-up about 50 months | >=G2 0% | direct_postop | RTOG 0418 Protocol + Tsuchida 2019
  说明：Late GU events in postoperative cervical IMRT cohort; symptom-level composition was not reported as a stable dose-response model；备注：Protocol limit plus postoperative late GU anchor can be cited together. Symptom details should be interpreted through CTCAE terms rather than as validated V45-specific sub-event probabilities.

### Femoral heads
- V30Gy <=15% | Plan compliance | N/A | Planning phase | Protocol constraint; clinical event rate not quantified in this project | protocol_constraint | RTOG 0418 Protocol
  说明：Dose-volume planning safeguard；备注：Used as planning safeguard rather than toxicity-probability endpoint

### Pelvic bone marrow
- V40 / median dose V40<=37% or median dose<=34.2 Gy | Hematologic toxicity | >=G2 | During treatment | 75% when V40>37% vs 40% when V40<=37% | direct_postop | Klopp 2013 HT
  说明：Composite hematologic toxicity under CTCAE v3.0 in postoperative chemoradiation setting；备注：Should be elevated in priority when concurrent weekly cisplatin is planned

### General acute patient-reported toxicity
- Dose metric not used Not applicable | Patient-reported acute toxicity | Patient-reported | During treatment | Use as contextual support rather than dose-specific threshold | direct_postop | RTOG 1203
  说明：RTOG 1203 supports lower patient-reported toxicity burden with IMRT approach；备注：Not used as a dose-constraint anchor in this SOP main table

## 十一、附录：specific vs pooled toxicity risk 定义
1. 本项目当前主表以单一终点 specific toxicity risk 为主。
2. 若未来引入 pooled/composite endpoint，必须单列定义，不能用单项终点相加替代。
3. supportive rectum dose-response 证据用于补强剂量反应方向，不替代术后 IMRT/VMAT 主证据。

## 十二、参考文献
1. Radiation Therapy Oncology Group (RTOG). RTOG 0418: A Phase II Study of IMRT to the Pelvis +/- Chemotherapy for Post-operative Patients with either Endometrial or Cervical Carcinoma. Protocol. Version date May 15, 2007.
2. Klopp AH, Moughan J, Portelance L, et al. Hematologic toxicity in RTOG 0418: a phase 2 study of postoperative IMRT for gynecologic cancer. Int J Radiat Oncol Biol Phys. 2013. PMID:23582248.
3. Klopp AH, Yeung AR, Deshmukh S, et al. Patient-Reported Toxicity During Pelvic Intensity-Modulated Radiation Therapy: NRG Oncology-RTOG 1203. J Clin Oncol. 2018.
4. Tsuchida K, Murakami N, Kato T, et al. Postoperative pelvic intensity-modulated radiation therapy reduced the incidence of late gastrointestinal complications for uterine cervical cancer patients. J Radiat Res. 2019;60(5):650-657. PMID:31251358.
5. Kavanagh BD, Pan CC, Dawson LA, et al. Radiation Dose-Volume Effects in the Stomach and Small Bowel. Int J Radiat Oncol Biol Phys. 2010.
6. Jadon R, Higgins E, Hanna L, et al. A systematic review of dose-volume predictors and constraints for late bowel toxicity following pelvic radiotherapy. Radiat Oncol. 2019;14:57.
7. Chopra S, Dora T, Chinnachamy AN, et al. Predictors of grade 3 or higher late bowel toxicity in patients undergoing pelvic radiation for cervical cancer: results from a prospective study. Int J Radiat Oncol Biol Phys. 2014;88(3):630-635. PMID:24521678.
8. Chopra S, Dora T, Chinnachamy AN, et al. Predictors of late bowel toxicity using three different methods of contouring in patients undergoing post-operative radiation for cervical cancer. Br J Radiol. 2015;88(1057):20150054. PMCID:PMC4743445.
9. Chen Z, Zhu L, Zhang Y, et al. Dose-volume histogram predictors of chronic gastrointestinal complications after radical hysterectomy and postoperative intensity modulated radiotherapy for early-stage cervical cancer. Radiat Oncol. 2014;9:284. PMCID:PMC4226909.
10. Yoder A, et al. The impact of radiation dose to bowel on the risk of developing acute GI toxicity. Advances in Radiation Oncology. 2026.
11. Zhou YC, Zhao LN, Wang N, et al. Late rectal toxicity determined by dose-volume parameters in CT-based brachytherapy for locally advanced cervical cancer. Cancer Med. 2016;5(3):434-441. PMID:26806114.
12. Chun M. Rectal bleeding and its management after irradiation for pelvic malignancies. J Korean Soc Ther Radiol Oncol. 2004;22(4):217-221. PMID:14697426.
13. Ujaimi R, Milosevic M, Fyles A, et al. Intermediate dose-volume parameters and the development of late rectal toxicity after MRI-guided brachytherapy for locally advanced cervix cancer. Brachytherapy. 2017;16(5):968-975.e2. PMID:28757404.
14. Mazeron R, Fokdal LU, Kirchheiner K, et al. Dose-volume effect relationships for late rectal morbidity in patients treated with chemoradiation and MRI-guided adaptive brachytherapy for locally advanced cervical cancer. Radiother Oncol. 2016;120(3):412-419. PMID:27396811.
15. Trotti A, Colevas AD, Setser A, et al. CTCAE v3.0: development of a comprehensive grading system for the adverse effects of cancer treatment. Semin Radiat Oncol. 2003;13(3):176-181. NCI CTCAE v3.0 reference terminology.
