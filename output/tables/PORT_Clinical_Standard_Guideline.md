# 宫颈癌术后盆腔放疗 OAR 科室规范草案

生成时间: 2026-03-02 22:59:46.649511

## 一、目的
本文件用于宫颈癌术后盆腔放疗（以术后盆腔 IMRT/VMAT 为主）场景下 OAR 限制剂量、毒性终点和证据边界的整理，供科室 SOP 起草、计划审核与方法学写作使用。

## 二、适用范围
适用于术后盆腔外照射 45-50.4 Gy 常规分割场景；如合并同步顺铂，应优先关注骨髓剂量。

## 三、核心原则
1. 主表优先采用术后宫颈癌直接证据与协议限制。
2. supportive reference 仅作补强，不直接等同于术后 IMRT/VMAT 主概率。
3. bowel bag / peritoneal cavity 与 small bowel loops 属不同勾画口径，不可互换。
4. Rectum 当前公开的术后特异性事件概率不足，因此将 protocol constraint 与 supportive dose-response 分开呈现。

## 四、主约束摘要
- Small bowel / bowel bag | Hard | V40Gy <30% | Late GI toxicity / obstruction | >=G2 7.5%; G3 0%
- Rectum | Hard | V30Gy <60% | Late rectal toxicity control anchor | Primary planning anchor; direct postoperative rectum-specific dose-probability remains limited
- Bladder | Hard | V45Gy <35% | Late GU toxicity | >=G2 0%
- Femoral heads | Hard | V30Gy <=15% | Plan compliance | Protocol constraint; clinical event rate not quantified in this project
- Pelvic bone marrow | Key optimization | V40 / median dose V40<=37% or median dose<=34.2 Gy | Hematologic toxicity | 75% when V40>37% vs 40% when V40<=37%

## 五、建议写入 SOP 的条款草案
1. 小肠/肠袋：若采用 bowel bag / peritoneal cavity 口径，优先满足 V40Gy <30%。
2. 膀胱：优先满足 V45Gy <35%；晚期 GU >=G2 的术后锚点可引用 Tsuchida 2019，但不拆解成已验证的 V45-specific 亚终点概率。
3. 直肠：统一按 RTOG 0418 的 V30Gy <60% 作为主条目写入；支持性直肠剂量反应概率仅保留在附录或方法学讨论中。
4. 股骨头：V30Gy <=15% 作为计划学硬约束。
5. 骨髓：若同步顺铂，建议将 BM V40<=37% 或 BM 中位剂量 <=34.2 Gy 作为关键优化目标。

## 六、结构与终点定义
1. bowel bag / peritoneal cavity：腹膜腔潜在肠内容空间勾画，不等同于逐袢小肠。
2. specific toxicity risk：指单一明确终点风险，例如 late GI obstruction、late GU toxicity、rectal bleeding、hematologic toxicity。
3. supportive reference：非纯术后 IMRT/VMAT 的参考剂量反应数据，仅作趋势与定义补强。
4. Rectum 最终主写法采用协议主锚点，不把支持性文献中的直肠概率误写成 PORT 已验证结果。

## 七、Bladder / Rectum 症状定义与 CTCAE 细化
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

## 八、Rectum 条目最终写法说明
Rectum 当前公开术后 PORT 直肠特异性剂量-概率证据不足， 因此主表仅保留 RTOG 0418 的 V30Gy <60% 作为协议主锚点。 支持性文献用于说明剂量反应方向：Zhou 2016 提示 D2cc EQD2 73.5 Gy 对应约 10% 的 >=G3 晚期直肠副反应概率； Ujaimi 2017 报告较高 Rectum V55Gy 与约 3 年 >=G2 晚期直肠毒性相关； Chun 2004 提供 G2-3 直肠出血约 8.5% 的症状级参考。 这些数字不应写成术后 IMRT/VMAT 已验证的直接概率。

## 九、各器官主表
### Small bowel / bowel bag
- V40Gy <30% | Late GI toxicity / obstruction | >=G2 and G3 | Median follow-up about 50 months | >=G2 7.5%; G3 0% | direct_postop | RTOG 0418 Protocol + Tsuchida 2019
  说明：Late GI obstruction / ileus focused CTCAE outcome in postoperative cervical IMRT cohort；备注：Use only when structure is bowel bag or peritoneal cavity; do not interchange with small bowel loops
- Bowel bag V45Gy <195 cc | Acute GI toxicity association | Mostly G1-2 | Acute phase | Association reported; acute G3 uncommon | supportive_reference | QUANTEC 2010 + Jadon 2019 + Yoder 2026
  说明：Historical bowel bag threshold from QUANTEC-era literature and later reviews；备注：Cannot be mixed with small bowel loops V15 constraints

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

## 十、附录：specific vs pooled toxicity risk 定义
1. 本项目当前主表以单一终点 specific toxicity risk 为主。
2. 若未来引入 pooled/composite endpoint，必须单列定义，不能用单项终点相加替代。
3. supportive rectum dose-response 证据用于补强剂量反应方向，不替代术后 IMRT/VMAT 主证据。

## 十一、参考文献
1. Radiation Therapy Oncology Group (RTOG). RTOG 0418: A Phase II Study of IMRT to the Pelvis +/- Chemotherapy for Post-operative Patients with either Endometrial or Cervical Carcinoma. Protocol. Version date May 15, 2007.
2. Klopp AH, Moughan J, Portelance L, et al. Hematologic toxicity in RTOG 0418: a phase 2 study of postoperative IMRT for gynecologic cancer. Int J Radiat Oncol Biol Phys. 2013. PMID:23582248.
3. Klopp AH, Yeung AR, Deshmukh S, et al. Patient-Reported Toxicity During Pelvic Intensity-Modulated Radiation Therapy: NRG Oncology-RTOG 1203. J Clin Oncol. 2018.
4. Tsuchida K, Murakami N, Kato T, et al. Postoperative pelvic intensity-modulated radiation therapy reduced the incidence of late gastrointestinal complications for uterine cervical cancer patients. J Radiat Res. 2019;60(5):650-657. PMID:31251358.
5. Kavanagh BD, Pan CC, Dawson LA, et al. Radiation Dose-Volume Effects in the Stomach and Small Bowel. Int J Radiat Oncol Biol Phys. 2010.
6. Jadon R, Higgins E, Hanna L, et al. A systematic review of dose-volume predictors and constraints for late bowel toxicity following pelvic radiotherapy. Radiat Oncol. 2019;14:57.
7. Stanic S, Mayadev J, Tinkle C, et al. Tolerance of the Small Bowel to Therapeutic Irradiation. Int J Gynecol Cancer. 2013.
8. Yoder A, et al. The impact of radiation dose to bowel on the risk of developing acute GI toxicity. Advances in Radiation Oncology. 2026.
9. Zhou YC, Zhao LN, Wang N, et al. Late rectal toxicity determined by dose-volume parameters in CT-based brachytherapy for locally advanced cervical cancer. Cancer Med. 2016;5(3):434-441. PMID:26806114.
10. Chun M. Rectal bleeding and its management after irradiation for pelvic malignancies. J Korean Soc Ther Radiol Oncol. 2004;22(4):217-221. PMID:14697426.
11. Ujaimi R, Milosevic M, Fyles A, et al. Intermediate dose-volume parameters and the development of late rectal toxicity after MRI-guided brachytherapy for locally advanced cervix cancer. Brachytherapy. 2017;16(5):968-975.e2. PMID:28757404.
12. Mazeron R, Fokdal LU, Kirchheiner K, et al. Dose-volume effect relationships for late rectal morbidity in patients treated with chemoradiation and MRI-guided adaptive brachytherapy for locally advanced cervical cancer. Radiother Oncol. 2016;120(3):412-419. PMID:27396811.
13. Trotti A, Colevas AD, Setser A, et al. CTCAE v3.0: development of a comprehensive grading system for the adverse effects of cancer treatment. Semin Radiat Oncol. 2003;13(3):176-181. NCI CTCAE v3.0 reference terminology.
