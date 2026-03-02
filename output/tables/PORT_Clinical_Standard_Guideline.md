# 宫颈癌术后盆腔放疗 OAR 科室规范草案

生成时间: 2026-03-03 07:22:37.353144

## 一、目的
本文件用于宫颈癌术后盆腔放疗（以术后盆腔 IMRT/VMAT 为主）场景下 OAR 限制剂量、毒性终点和证据边界的整理，供科室 SOP 起草、计划审核与方法学写作使用。

## 二、适用范围
适用于术后盆腔外照射 45-50.4 Gy 常规分割场景；如合并同步顺铂，应优先关注骨髓剂量。

## 三、核心原则
1. 主表优先采用术后宫颈癌直接证据与协议限制。
2. Bowel 必须按结构体系分开写：PC / bowel bag 与 SB/LB loops 不可互换。
3. 固定 2/3/5 年风险列只有在文献明确报告时才填写；其余统一写 NR。
4. Rectum 当前公开的术后特异性事件概率不足，因此将 protocol constraint 与 supportive dose-response 分开呈现。

## 四、主约束摘要
- Peritoneal cavity / bowel bag | Hard | V40Gy <30% | Protocol planning limit | Protocol constraint; NR as fixed 2/3/5-year event probability
- Peritoneal cavity / bowel bag | Planning aim | PC V30 / V40 <900 cc / <750 cc | Late bowel toxicity and acute GI toxicity signal | Late bowel toxicity grades I/II/III/IV/V: 35.9%/45.6%/11.7%/4.8%/1.9%; PC V30>=900 cc predicted acute >=G2; PC V40>=750 cc associated with late toxicity
- Small bowel / large bowel loops | Preferred | V15Gy SB / V15Gy LB <275 cc / <250 cc | Late bowel toxicity | >=G2 30.9%; >=G3 12.6%; restricting V15 SB and V15 LB below thresholds can reduce late >=G3 toxicity to <5%
- Rectum | Hard | V30Gy <60% | Late rectal toxicity control anchor | Primary planning anchor; direct postoperative rectum-specific dose-probability remains limited
- Bladder | Hard | V45Gy <35% | Late GU toxicity | >=G2 0%
- Femoral heads | Hard | V30Gy <=15% | Plan compliance | Protocol constraint; clinical event rate not quantified in this project
- Pelvic bone marrow | Key optimization | V40 / median dose V40<=37% or median dose<=34.2 Gy | Hematologic toxicity | 75% when V40>37% vs 40% when V40<=37%

## 五、终极表格（固定2/3/5年列）
- Peritoneal cavity / bowel bag | V40Gy <30% | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | RTOG 0418 Protocol
  结构定义：Peritoneal cavity / bowel bag contour per RTOG 0418 rather than individual loops；毒性定义：RTOG 0418 protocol constraint for postoperative pelvic IMRT planning compliance；备注：Protocol constraint; NR as fixed 2/3/5-year event probability
- Peritoneal cavity / bowel bag | PC V30 / V40 <900 cc / <750 cc | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | Chopra 2015
  结构定义：Peritoneal cavity (PC) contour in postoperative cervical radiation；毒性定义：Comparative contouring study using actual event data and logistic threshold plots in postoperative cervical chemoradiation；备注：Late bowel toxicity grades I/II/III/IV/V: 35.9%/45.6%/11.7%/4.8%/1.9%; PC V30>=900 cc predicted acute >=G2; PC V40>=750 cc associated with late toxicity
- Small bowel / large bowel loops | V15Gy SB / V15Gy LB <275 cc / <250 cc | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | Chopra 2014
  结构定义：Separate small bowel and large bowel loops contoured 2 cm above target volume；毒性定义：Prospective postoperative cervical radiation study with CTCAE v3.0 bowel toxicity scoring；备注：>=G2 30.9%; >=G3 12.6%; restricting V15 SB and V15 LB below thresholds can reduce late >=G3 toxicity to <5%
- Small bowel loops | Dmax / V40 ratio <=55.86 Gy / <28% | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | Chen 2014
  结构定义：Small bowel loops contoured slice-by-slice; rectum, bladder and large bowel excluded；毒性定义：Postoperative IMRT study linking small bowel loop maximum dose and V40 ratio with chronic grade 1-2 GI complications；备注：G1 26%; G2 7%; G3 0%
- Peritoneal cavity / bowel bag | Bowel bag V45Gy <195 cc | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | QUANTEC 2010 + Jadon 2019 + Yoder 2026
  结构定义：Bowel bag / peritoneal cavity；毒性定义：Historical bowel bag threshold from QUANTEC-era literature and later reviews；备注：Association reported; acute G3 uncommon
- Rectum | V30Gy <60% | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | RTOG 0418 Protocol
  结构定义：Whole rectum contoured per postoperative pelvic IMRT protocol；毒性定义：RTOG 0418 protocol constraint used as the main postoperative planning anchor for rectal protection；备注：Primary planning anchor; direct postoperative rectum-specific dose-probability remains limited
- Rectum | D2cc EQD2 >=73.5 Gy | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | Zhou 2016
  结构定义：Reference rectal dose-response evidence, not limited to postoperative IMRT；毒性定义：Late severe rectal side effect probability from CT-based cervical brachytherapy dose-response model；备注：About 10% probability
- Rectum | Rectum V55Gy Higher volume associated with risk | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: 29% | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | Ujaimi 2017
  结构定义：Reference rectal dose-response evidence, mixed gynecologic brachytherapy setting；毒性定义：Intermediate rectal dose-volume parameter associated with Grade 2 or higher late rectal toxicity；备注：About 29% cumulative incidence
- Rectum | Dose metric not specified Not applicable | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | Chun 2004
  结构定义：Reference symptom-focused evidence after pelvic irradiation；毒性定义：Symptom-specific rectal bleeding rate after pelvic irradiation, useful for intervention-threshold context；备注：About 8.5%
- Bladder | V45Gy <35% | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | RTOG 0418 Protocol + Tsuchida 2019
  结构定义：Whole bladder per postoperative pelvic IMRT protocol；毒性定义：Late GU events in postoperative cervical IMRT cohort; symptom-level composition was not reported as a stable dose-response model；备注：>=G2 0%
- Femoral heads | V30Gy <=15% | 2y G>=2: NR | 2y G>=3: NR | 3y G>=2: NR | 3y G>=3: NR | 5y G>=2: NR | 5y G>=3: NR | RTOG 0418 Protocol
  结构定义：Bilateral femoral heads；毒性定义：Dose-volume planning safeguard；备注：Protocol constraint; clinical event rate not quantified in this project
- Pelvic bone marrow | V40 / median dose V40<=37% or median dose<=34.2 Gy | 2y G>=2: NA | 2y G>=3: NA | 3y G>=2: NA | 3y G>=3: NA | 5y G>=2: NA | 5y G>=3: NA | Klopp 2013 HT
  结构定义：Pelvic bone marrow composite relevant to concurrent cisplatin；毒性定义：Composite hematologic toxicity under CTCAE v3.0 in postoperative chemoradiation setting；备注：75% when V40>37% vs 40% when V40<=37%

## 六、建议写入 SOP 的条款草案
1. 若采用 PC / bowel bag 口径，优先满足 RTOG 0418 的 V40Gy <30%；可进一步以 PC V30<900 cc、PC V40<750 cc 作为优化阈值。
2. 若采用 SB/LB loops 口径，可将 V15 SB<275 cc 与 V15 LB<250 cc 作为 severe late bowel toxicity 的 preferred threshold。
3. 膀胱：优先满足 V45Gy <35%；晚期 GU >=G2 的术后锚点可引用 Tsuchida 2019，但不拆解成已验证的 V45-specific 亚终点概率。
4. 直肠：统一按 RTOG 0418 的 V30Gy <60% 作为主条目写入；支持性直肠剂量反应概率仅保留在附录或方法学讨论中。
5. 股骨头：V30Gy <=15% 作为计划学硬约束。
6. 骨髓：若同步顺铂，建议将 BM V40<=37% 或 BM 中位剂量 <=34.2 Gy 作为关键优化目标。

## 七、证据缺口表
- Rectum | 缺口：缺少术后宫颈 PORT 场景下、器官特异、固定2/3/5年、与单一直肠DVH点稳定绑定的公开概率模型。 | 当前处理：主表保留 RTOG 0418 V30Gy <60% 作为协议锚点；支持性直肠 dose-response 单列附录。 | 说明：可写进SOP的，是安全主锚点，不是术后直肠器官特异NTCP。
- Bladder | 缺口：缺少术后宫颈 PORT 场景下、膀胱特异、固定2/3/5年、与单一膀胱DVH点稳定绑定的公开概率模型。 | 当前处理：主表保留 RTOG 0418 V45Gy <35% 与 Tsuchida 2019 的总体 late GU anchor；不拆成亚终点DVH模型。 | 说明：可写进SOP的，是协议+总体风险锚点，不是 validated bladder sub-endpoint model。
- Peritoneal cavity / bowel bag | 缺口：现有研究多报告中位随访总体事件率或ROC阈值，不按固定2/3/5年KM给出。 | 当前处理：主表以协议硬约束与优化阈值并列，2/3/5年风险列统一标NR。 | 说明：结构定义必须先于阈值应用。
- Small bowel / large bowel loops | 缺口：现有研究能给 severe late bowel toxicity threshold，但多为中位随访总体结局，不是固定2/3/5年累计概率。 | 当前处理：主表保留终点依赖阈值，2/3/5年风险列统一标NR，并在备注列写中位随访总体结果。 | 说明：SB/LB loops 阈值不能替代 PC / bowel bag 阈值。
- Pelvic bone marrow | 缺口：骨髓毒性主要发生于治疗期，不宜强行换算成2/3/5年累计风险。 | 当前处理：主表将2/3/5年列标为NA，并明确为治疗期急性终点。 | 说明：不建议把急性HT表述成长期累计发生率。

## 八、结构与终点定义
1. PC / bowel bag：腹膜腔潜在肠内容空间勾画，不等同于逐袢小肠。
2. SB/LB loops：小肠袢与大肠袢分开勾画，可使用 V15 SB / V15 LB 这类体积阈值。
3. NR：文献未按固定2/3/5年累计发生率报告。
4. NA：终点本质上不是2/3/5年累计风险，例如治疗期血液学毒性。
5. supportive reference：非纯术后 IMRT/VMAT 的参考剂量反应数据，仅作趋势与定义补强。

## 九、Bowel 结构分层说明
Bowel 现按两套结构体系呈现： (1) peritoneal cavity / bowel bag 体系，以 RTOG 0418 的 PC V40Gy <30% 为协议硬约束， 并以 Chopra 2015 的 PC V30<900 cc、PC V40<750 cc 作为优化层； (2) SB/LB loops 体系，以 Chopra 2014 的 V15 SB<275 cc、V15 LB<250 cc 作为 severe late bowel toxicity 的终点依赖阈值。 Chen 2014 仅用于补充 small bowel loops 的慢性 G1-2 GI 风险，不替代 severe late bowel injury 阈值。

## 十、Bladder / Rectum 症状定义与 CTCAE 细化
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

## 十一、Rectum 条目最终写法说明
Rectum 当前公开术后 PORT 直肠特异性剂量-概率证据不足， 因此主表仅保留 RTOG 0418 的 V30Gy <60% 作为协议主锚点。 支持性文献用于说明剂量反应方向：Zhou 2016 提示 D2cc EQD2 73.5 Gy 对应约 10% 的 >=G3 晚期直肠副反应概率； Ujaimi 2017 报告较高 Rectum V55Gy 与约 3 年 >=G2 晚期直肠毒性相关； Chun 2004 提供 G2-3 直肠出血约 8.5% 的症状级参考。 这些数字不应写成术后 IMRT/VMAT 已验证的直接概率。

## 十二、附录：specific vs pooled toxicity risk 定义
1. 本项目当前主表以单一终点 specific toxicity risk 为主。
2. 若未来引入 pooled/composite endpoint，必须单列定义，不能用单项终点相加替代。
3. supportive rectum dose-response 证据用于补强剂量反应方向，不替代术后 IMRT/VMAT 主证据。

## 十三、参考文献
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
