# 宫颈癌术后盆腔放疗 OAR 科室规范草案

生成时间: 2026-03-02 22:38:50.220527

## 一、目的
本文件用于宫颈癌术后盆腔放疗（以术后盆腔 IMRT/VMAT 为主）场景下 OAR 限制剂量、毒性终点和证据边界的整理，供科室 SOP 起草、计划审核与方法学写作使用。

## 二、适用范围
适用于术后盆腔外照射 45-50.4 Gy 常规分割场景；如合并同步顺铂，应优先关注骨髓剂量。

## 三、核心原则
1. 主表优先采用术后宫颈癌直接证据与协议限制。
2. supportive reference 仅作补强，不直接等同于术后 IMRT/VMAT 主概率。
3. bowel bag / peritoneal cavity 与 small bowel loops 属不同勾画口径，不可互换。
4. 直肠当前公开的术后特异性事件概率不足，因此将 protocol constraint 与 supportive dose-response 分开呈现。

## 四、主约束摘要
- Small bowel / bowel bag | Hard | V40Gy <30% | Late GI toxicity / obstruction | >=G2 7.5%; G3 0%
- Rectum | Hard | V30Gy <60% | Protocol planning limit | Protocol constraint without direct postoperative rectal event probability
- Bladder | Hard | V45Gy <35% | Late GU toxicity | >=G2 0%
- Femoral heads | Hard | V30Gy <=15% | Plan compliance | Protocol constraint; clinical event rate not quantified in this project
- Pelvic bone marrow | Key optimization | V40 / median dose V40<=37% or median dose<=34.2 Gy | Hematologic toxicity | 75% when V40>37% vs 40% when V40<=37%

## 五、建议写入 SOP 的条款草案
1. 小肠/肠袋：若采用 bowel bag / peritoneal cavity 口径，优先满足 V40Gy <30%。
2. 膀胱：优先满足 V45Gy <35%。
3. 直肠：按协议先控制 V30Gy <60%，并在附录中保留 supportive rectal dose-response 证据，不直接写成 PORT 特异性概率。
4. 股骨头：V30Gy <=15% 作为计划学硬约束。
5. 骨髓：若同步顺铂，建议将 BM V40<=37% 或 BM 中位剂量 <=34.2 Gy 作为关键优化目标。

## 六、结构与终点定义
1. bowel bag / peritoneal cavity：腹膜腔潜在肠内容空间勾画，不等同于逐袢小肠。
2. specific toxicity risk：指单一明确终点风险，例如 late GI obstruction、late GU toxicity、rectal bleeding、hematologic toxicity。
3. supportive reference：非纯术后 IMRT/VMAT 的参考剂量反应数据，仅作趋势与定义补强。

## 七、各器官主表
### Small bowel / bowel bag
- V40Gy <30% | Late GI toxicity / obstruction | >=G2 and G3 | Median follow-up about 50 months | >=G2 7.5%; G3 0% | direct_postop | RTOG 0418 Protocol + Tsuchida 2019
  说明：Late GI obstruction / ileus focused CTCAE outcome in postoperative cervical IMRT cohort；备注：Use only when structure is bowel bag or peritoneal cavity; do not interchange with small bowel loops
- Bowel bag V45Gy <195 cc | Acute GI toxicity association | Mostly G1-2 | Acute phase | Association reported; acute G3 uncommon | supportive_reference | QUANTEC 2010 + Jadon 2019 + Yoder 2026
  说明：Historical bowel bag threshold from QUANTEC-era literature and later reviews；备注：Cannot be mixed with small bowel loops V15 constraints

### Rectum
- V30Gy <60% | Protocol planning limit | N/A | Planning phase | Protocol constraint without direct postoperative rectal event probability | protocol_constraint | RTOG 0418 Protocol
  说明：RTOG 0418 protocol constraint；备注：Useful as planning anchor; event-specific postoperative public data remain limited
- D2cc EQD2 >=73.5 Gy | Late rectal adverse event | >=G3 | Model probability | About 10% probability | supportive_reference | Zhou 2016
  说明：Late severe rectal side effect probability from CT-based cervical brachytherapy dose-response model；备注：Supportive rectal dose-response only; not a postoperative IMRT direct estimate
- Rectum V55Gy Higher volume associated with risk | Late rectal toxicity | >=G2 | 3 years | About 29% cumulative incidence | supportive_reference | Ujaimi 2017
  说明：Late rectal toxicity endpoint linked to intermediate dose-volume parameters；备注：Supportive evidence for dose-response direction, not a PORT-only anchor
- Dose metric not specified Not applicable | Rectal bleeding | G2-3 | Late phase | About 8.5% | supportive_reference | Chun 2004
  说明：Symptom-specific rectal bleeding rate after pelvic irradiation；备注：Useful for symptom definition and intervention threshold context

### Bladder
- V45Gy <35% | Late GU toxicity | >=G2 | Median follow-up about 50 months | >=G2 0% | direct_postop | RTOG 0418 Protocol + Tsuchida 2019
  说明：Late GU events in postoperative cervical IMRT cohort, mostly urinary symptoms / incontinence framework；备注：Protocol limit plus postoperative late GU anchor can be cited together

### Femoral heads
- V30Gy <=15% | Plan compliance | N/A | Planning phase | Protocol constraint; clinical event rate not quantified in this project | protocol_constraint | RTOG 0418 Protocol
  说明：Dose-volume planning safeguard；备注：Used as planning safeguard rather than toxicity-probability endpoint

### Pelvic bone marrow
- V40 / median dose V40<=37% or median dose<=34.2 Gy | Hematologic toxicity | >=G2 | During treatment | 75% when V40>37% vs 40% when V40<=37% | direct_postop | Klopp 2013 HT
  说明：Composite hematologic toxicity under CTCAE v3.0 in postoperative chemoradiation setting；备注：Should be elevated in priority when concurrent weekly cisplatin is planned

### General acute patient-reported toxicity
- Dose metric not used Not applicable | Patient-reported acute toxicity | Patient-reported | During treatment | Use as contextual support rather than dose-specific threshold | direct_postop | RTOG 1203
  说明：RTOG 1203 supports lower patient-reported toxicity burden with IMRT approach；备注：Not used as a dose-constraint anchor in this SOP main table

## 八、附录：specific vs pooled toxicity risk 定义
1. 本项目当前主表以单一终点 specific toxicity risk 为主。
2. 若未来引入 pooled/composite endpoint，必须单列定义，不能用单项终点相加替代。
3. supportive rectum dose-response 证据用于补强剂量反应方向，不替代术后 IMRT/VMAT 主证据。

## 九、参考文献
1. Radiation Therapy Oncology Group (RTOG). RTOG 0418: A Phase II Study of IMRT to the Pelvis +/- Chemotherapy for Post-operative Patients with either Endometrial or Cervical Carcinoma. Protocol. Version date May 15, 2007.
2. Klopp AH, Moughan J, Portelance L, et al. Hematologic toxicity in RTOG 0418: a phase 2 study of postoperative IMRT for gynecologic cancer. Int J Radiat Oncol Biol Phys. 2013. PMID:23582248.
3. Klopp AH, Yeung AR, Deshmukh S, et al. Patient-Reported Toxicity During Pelvic Intensity-Modulated Radiation Therapy: NRG Oncology-RTOG 1203. J Clin Oncol. 2018.
4. Tsuchida K, et al. Postoperative pelvic intensity-modulated radiation therapy reduced the incidence of late gastrointestinal complications for uterine cervical cancer patients. 2019.
5. Kavanagh BD, et al. Radiation Dose-Volume Effects in the Stomach and Small Bowel. Int J Radiat Oncol Biol Phys. 2010.
6. Jadon R, Higgins E, Hanna L, et al. A systematic review of dose-volume predictors and constraints for late bowel toxicity following pelvic radiotherapy. Radiat Oncol. 2019;14:57.
7. Stanic S, et al. Tolerance of the Small Bowel to Therapeutic Irradiation. Int J Gynecol Cancer. 2013.
8. Yoder A, et al. The impact of radiation dose to bowel on the risk of developing acute GI toxicity. Advances in Radiation Oncology. 2026.
9. Zhou YC, Yang D, Li F, et al. Late rectal toxicity determined by dose-volume parameters in CT-based brachytherapy for cervical cancer. Cancer Med. 2016;5(10):2840-2848. PMID:26806114.
10. Chun M. Rectal bleeding and its management after irradiation for pelvic malignancies. Radiation Oncology Journal. 2004;22(4):217-221. PMID:14697426.
11. Ujaimi R, Milosevic M, et al. Intermediate dose-volume parameters and the development of late rectal toxicity. Gynecol Oncol. 2017.
12. Mazeron R, et al. Dose-volume effect relationships for late rectal morbidity in cervical cancer patients treated with chemoradiation. Int J Radiat Oncol Biol Phys. 2016.
