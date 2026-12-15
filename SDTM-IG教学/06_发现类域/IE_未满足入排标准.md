---
title: IE 未满足入排标准（Inclusion/Exclusion Criteria Not Met）
tags:
  - SDTM
  - SDTMIG34
  - 发现类
  - IE
category: 发现类域
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[TI_入排标准]]"
  - "[[DM_人口学]]"
  - "[[DV_方案偏离]]"
  - "[[SUPP_补充限定]]"
created: 2026-12-06
---

# IE 未满足入排标准（Inclusion/Exclusion Criteria Not Met）

> 一句话：IE 只记录“受试者没满足的那几条入排标准”，不是把全部入排标准抄一遍；全部标准的“计划清单”在 TI，IE 是“实际未满足”的发现。
>
> 读者定位：零基础。读完能看懂 IE 的 spec，理解 `IEORRES` 的 Y/N 到底怎么填、IE 与 TI/DV 的边界，能判断一条“入排问题”该不该进 IE。
>
> 版本：SDTMIG v3.4；与 v3.3 的差异见第 8 节。

分类：发现类域 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[TI_入排标准]]、[[DM_人口学]]、[[DV_方案偏离]]、[[SUPP_补充限定]]、[[SV_受试者访视]]

---

## 1. 用途与适用场景

IE（Inclusion/Exclusion Criteria Not Met）属于 **Findings（发现类）** 域，原文定义非常克制：包含**导致受试者违反入排标准（in violation of the inclusion/exclusion criteria）的那些标准**。也就是说，IE 不是“入排标准全集”，而是“这个受试者具体卡在哪几条”。

IE 回答的问题：

1. **这个受试者没满足哪条入选标准**：如“可接受的乳腺 X 线片”没满足。
2. **这个受试者触犯了哪条排除标准**：如“心室率”这条排除标准被触发。
3. **这条标准属于入选还是排除**：`IECAT = INCLUSION` / `EXCLUSION`。
4. **是主要还是次要例外**：`IESCAT = MAJOR` / `MINOR`（按项目约定）。
5. **在什么时间点判定、对应哪个访视**：`IEDTC`、`VISITNUM`/`VISIT`/`VISITDY`。

**什么时候用 IE：**

- 筛选期/导入期结束时判定受试者是否符合入排标准，且存在“未满足”的条目；
- 受试者带着某些例外被纳入研究（原文示例就是“failed to meet all inclusion/exclusion criteria but who were included in the study”）；
- 需要把“哪条标准没满足”作为结构化数据提交，供审阅者判断入组合理性。

**什么时候不用 IE：**

- **全部入排标准的清单** → 进 [[TI_入排标准]]。TI 是“计划”，IE 是“实际未满足”，两者不是一回事。
- **随机后/给药后发生的方案偏离**（漏服、访视超窗、违禁用药） → 进 [[DV_方案偏离]]。原文明确：IE 只用于“入组资格判定时点”的例外，不用于收集研究过程中发生的 protocol deviations/violations。
- **入组资格的整体结论**（合格/不合格） → 不是 IE 的职责；受试者是否入组体现在 DM/DS 等域。
- **筛败原因的详细叙述** → 可以用 IE 结构化记录“哪条没满足”，自由文本放 [[CO_评论]] 或 SUPPIE。

> **零基础提示：IE 与 TI 到底什么关系？**
> 把它们想成“考卷”和“错题本”：
> - **TI（Trial Inclusion/Exclusion Criteria）** 是“考卷”——方案里计划好的全部入排标准，一条一条列清楚，是试验设计域；
> - **IE** 是“错题本”——这个受试者实际没满足的那几条，是发现类域。
> 所以 TI 里可以有 20 条标准，IE 里只有 2 条，完全正常；IE 里出现的标准应当能在 TI 里找到对应条目，但 IE 绝不需要把 20 条都抄一遍。原文 Assumption 第一句就说得很清楚：这个域的意图是“只收集受试者没满足的那些标准的回答，而不是所有标准的回答”。

> **零基础提示：`IEORRES` 的 Y/N 到底表示“满足”还是“未满足”？**
> `IEORRES` 是“对入排标准问题的原始回答”，不是“是否合格”的总结。要结合 `IECAT` 看：
> - **入选标准（INCLUSION）**：问题是“是否满足该入选标准”，没满足就填 `N`；
> - **排除标准（EXCLUSION）**：问题是“是否触发该排除标准”，触发了就填 `Y`。
> 原文示例中，`INCL03`（可接受的乳腺 X 线片）填 `N`，`EXCL17`（心室率）填 `Y`，正好说明这一点。**同样是“未满足入排”，入选标准填 N、排除标准填 Y**，不要一律填 N 或一律填 Y。

IE 的“判定时点”通常是一个很具体的窗口：导入期结束、随机前、首次给药前。方案可能允许多次筛选访视，但 IE 记录的是“最终判定不符合”的那几条标准，而不是每次筛选的流水账。若受试者先不符合、复查后又符合，应按项目约定记录最终判定结果，或在 SUPPIE/CO 中说明过程；不要把“曾经不符合但后来符合”的条目当作最终未满足提交。

---

## 2. 数据集结构

| 项目 | 内容 |
|---|---|
| 所属类别 | Findings（发现类） |
| 数据集文件 | `ie.xpt` |
| 数据集 Label | Inclusion/Exclusion Criteria Not Met |
| 数据集版本 | SDTMIG 3.4（对应 SDTM 2.0） |
| 结构（one record per …） | One record per inclusion/exclusion criterion not met per subject（每个受试者每条未满足的入排标准一行） |
| Key | `STUDYID, USUBJID, IETESTCD`（取自 v3.4 structures.txt） |
| 是否有 `--SEQ` | **有**，即 `IESEQ`，Req |
| 典型记录量级 | 很小：筛败者可能 1–5 行，入组者可能 0 行或 1–2 行 |
| 排序 | 常按 `USUBJID, IESEQ`，或按 `IECAT`（入选在前/排除在前）+ `IETESTCD` |
| 变量前缀 | `IE` |

**一句话判断“什么进 IE、什么不进”**：只有在“入组资格判定时点”被判定为**未满足**的入选/排除标准，才进 IE；全部标准清单进 TI，随机后的方案偏离进 DV。

IE 的记录量通常很小，而且很多受试者可能一条都没有（全部满足）。它是“例外清单”，不是“常规清单”。原文示例中三个受试者共 4 条记录，就是这个量级。



---

## 3. 变量逐个说明

下面按 v3.4 规范表顺序列出 **全部 18 个变量**，`Perm` 变量一个不省。

### 3.1 标识类（Identifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| STUDYID | Study Identifier | Char | Identifier | Req | 研究编号 | 全研究统一的研究标识 |
| DOMAIN | Domain Abbreviation | Char | Identifier | Req | 固定值 `IE` | 本域缩写 |
| USUBJID | Unique Subject Identifier | Char | Identifier | Req | 全研究唯一 | 必须是 DM 中存在的受试者 |
| IESEQ | Sequence Number | Num | Identifier | Req | 任意有效整数 | 域内序号，保证同一受试者记录唯一 |
| IESPID | Sponsor-Defined Identifier | Char | Identifier | Perm | 申办方自定义 | CRF 上的入排标准编号（如 `17`、`3`），便于回溯原始 CRF |

### 3.2 主题与分组（Topic / Synonym / Grouping）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| IETESTCD | Inclusion/Exclusion Criterion Short Name | Char | Topic | Req | `*`（项目自定义/CT） | 标准短名，≤8 字符、不能以数字开头；如 `INCL03`、`EXCL17` |
| IETEST | Inclusion/Exclusion Criterion | Char | Synonym Qualifier | Req | 自由文本，≤200 字符 | 未满足标准的原文描述，如 `Acceptable mammogram from local radiologist?` |
| IECAT | Inclusion/Exclusion Category | Char | Grouping Qualifier | Req | C66797（IECAT）：`INCLUSION` / `EXCLUSION` | 该标准是入选还是排除；Req，不能空 |
| IESCAT | Inclusion/Exclusion Subcategory | Char | Grouping Qualifier | Perm | `*`，如 `MAJOR`、`MINOR` | 进一步分类，可用于区分主/次要例外，或子研究标准 |

### 3.3 结果类（Result Qualifier）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| IEORRES | I/E Criterion Original Result | Char | Result Qualifier | Req | `(NY)`：`Y`/`N` | 对入排标准问题的原始回答；入选未满足填 `N`，排除被触发填 `Y` |
| IESTRESC | I/E Criterion Result in Std Format | Char | Result Qualifier | Req | `(NY)`：`Y`/`N` | 标准化后的回答；通常与 `IEORRES` 一致，若有原始值映射则在此统一 |

### 3.4 时间类（Timing）

| 变量 | Label | 类型 | 角色 | Core | 取值 / CT | 说明 |
|---|---|---|---|---|---|---|
| VISITNUM | Visit Number | Num | Timing | Perm | 访视编号 | 判定发生时的访视编号 |
| VISIT | Visit Name | Char | Timing | Perm | 访视名称 | 如 `WEEK -8`、`SCREENING` |
| VISITDY | Planned Study Day of Visit | Num | Timing | Perm | 计划研究日 | 以 `RFSTDTC` 为基准的计划访视日 |
| TAETORD | Planned Order of Element within Arm | Num | Timing | Perm | 整数 | 该评估所在元素在臂内的计划顺序 |
| EPOCH | Epoch | Char | Timing | Perm | `(EPOCH)` | 评估所属研究阶段，常为筛选期 |
| IEDTC | Date/Time of Collection | Char | Timing | Perm | ISO 8601 | 入排标准判定/收集的日期时间 |
| IEDY | Study Day of Collection | Num | Timing | Perm | 整数，无 0 | 相对 `RFSTDTC` 的研究日 |

### 3.5 易混变量补充说明

- **`IETESTCD` vs `IETEST`**：短名/长名一对。IE 的 `IETESTCD` 在源表中标为 `*`（可受 CT 约束，但项目常自定义），常见写法是 `INCL01`、`EXCL01` 这类“入选/排除 + 编号”。`IETEST` 是标准的原文描述，≤200 字符。原文 Assumption 特别说明：**`IETEST` 只用于原文描述**；若原文超过 200 字符，`IETEST` 放有意义的摘要，完整文本放研究元数据。
- **`IECAT` vs `IESCAT`**：`IECAT` 是入选/排除（`INCLUSION`/`EXCLUSION`），Req；`IESCAT` 是进一步分类（如 `MAJOR`/`MINOR`），Perm。不要用 `IESCAT` 代替 `IECAT`，也不要只填 `IECAT` 却把主/次要信息塞进 `IETEST`。
- **`IEORRES` vs `IESTRESC`**：原值/标准值。两者都是 `(NY)`，且都是 Req。通常直接相同；若 CRF 用了 `Y`/`N` 之外的勾选方式，`IEORRES` 保留原样（但 CT 要求最终为 Y/N），`IESTRESC` 统一为标准值。**注意 Y/N 的方向**：入选未满足 = N，排除被触发 = Y。
- **`IESPID` vs `IETESTCD`**：`IESPID` 是 CRF 上的原始编号（如“第 17 条”），`IETESTCD` 是 SDTM 的标准短名（如 `EXCL17`）。两者可以相同也可以不同，但都应能回溯到同一条标准。
- **`IEDTC` vs `VISITDY`**：`IEDTC` 是实际判定日期，`VISITDY` 是计划访视日；两者可以差几天（原文示例 `IEDTC = 1999-01-10`，`VISITDY = -56`，`IEDY = -58`，就体现了这种差异）。
- **IE 没有 `--STAT`**：原文的 Assumption 明确把 `--STAT` 列入“一般不会使用”的限定变量。IE 的记录本身就是“未满足”的发现，不需要用 `NOT DONE` 表达。

---

## 4. 关键派生规则

1. **记录何时创建**：只有当受试者在“入组资格判定时点”被判定为未满足某条入选标准或触发某条排除标准时，才建 IE 记录。全部满足的受试者不建任何 IE 记录，这是正常的。
2. **只收“未满足”的条目**：原文 Assumption 第一句明确：域模型的意图是“只收集受试者没满足的那些标准的回答，而不是所有标准的回答”。不要把 TI 的全部条目复制进 IE。
3. **`IETESTCD` 的确定**：建议与 TI 的条目编号体系对齐，采用 `INCLxx`/`EXCLxx` 形式（原文示例用 `INCL03`、`EXCL17`）。同一条标准在全研究内应使用同一个 `IETESTCD`，不能这个受试者叫 `INCL03`、那个受试者叫 `INC3`。
4. **`IETEST` 的填写**：原样填写未满足标准的描述，≤200 字符。若原文超过 200 字符，`IETEST` 放有意义的摘要，完整文本放研究元数据/define。原文明确 `IETEST` 只用于原文描述，不要在这里写判定理由或评论。
5. **`IECAT` 的确定**：入选标准填 `INCLUSION`，排除标准填 `EXCLUSION`，必须来自 `(IECAT)`。这是 Req，不能空。
6. **`IEORRES` 的方向**：入选标准未满足填 `N`；排除标准被触发（即存在排除情形）填 `Y`。这是最容易错的地方，务必结合 `IECAT` 判断，不能机械地“未满足就填 N”。
7. **`IESTRESC` 的标准化**：把 `IEORRES` 统一到 `(NY)` 的 `Y`/`N`。若 CRF 收集的是“是/否”“满足/不满足”等，先映射为 Y/N，再写入 `IESTRESC`；`IEORRES` 可保留原始符号（但最终 CT 仍要求 Y/N）。
8. **`IESPID` 的回溯**：把 CRF 上的入排标准编号填入 `IESPID`，保证审阅者能从 SDTM 追回原始 CRF 条目。它与 `IETESTCD` 不要求相同。
9. **`IESCAT` 的使用**：若方案区分主要/次要例外，或区分主研究与子研究的入排标准，用 `IESCAT` 标注（如 `MAJOR`、`MINOR`）。没有这种区分就留空，不要硬造分类。
10. **`IEDTC` 的填写**：填入排标准判定/收集的日期时间，ISO 8601。它通常早于 `RFSTDTC`（筛选期），所以 `IEDY` 常为负数。
11. **`IEDY` 的计算**：`IEDY = IEDTC - RFSTDTC`，规则同其他域：给药前为负、给药当天及以后为正、没有 0。`IEDTC` 或 `RFSTDTC` 不完整时不计算。
12. **与 TI 的对应**：IE 中出现的每条 `IETESTCD` 应能在 TI 中找到对应条目（或至少在方案/研究元数据中有定义）。TI 是计划全集，IE 是实际未满足子集；IE 不应出现 TI 里完全没有的“新标准”，除非在研究元数据中补充说明。
13. **与 DV 的边界**：随机后发生的方案偏离（访视超窗、漏服、违禁用药）进 DV，不进 IE。IE 只处理“入组资格判定时点”的例外。原文对此有明确区分。
14. **筛败受试者的处理**：筛败者也可能有 IE 记录（记录其未满足的标准），同时应在 DM 中体现 `ARMNRS = SCREEN FAILURE`。IE 本身不负责“是否入组”的结论。

---

## 5. 与其他域的关系

- **与 [[TI_入排标准]]**：这是 IE 的“计划对照”。TI 列出全部入排标准（`IETESTCD`/`IETEST`/`IECAT` 等），IE 记录实际未满足的子集。两者的 `IETESTCD` 口径应一致，便于对照“计划 vs 实际”。
- **与 [[DM_人口学]]**：`USUBJID` 必须存在于 DM；`IEDY` 依赖 DM 的 `RFSTDTC`。筛败者的 DM 记录应体现 `ARMNRS = SCREEN FAILURE`，IE 只说明“卡在哪条标准”。
- **与 [[DV_方案偏离]]**：IE 处理“入组资格判定时点”的例外；DV 处理“随机后/给药后”的方案偏离。二者时间点和用途不同，不能互相替代。原文明确 IE 不用于收集研究过程中的 protocol deviations/violations。
- **与 [[SV_受试者访视]]**：`VISITNUM`/`VISIT`/`VISITDY` 应与 SV 的计划访视一致；IE 的判定常发生在筛选访视。
- **与 [[SE_受试者元素]]**：若入排判定与筛选期元素相关，可用 `TAETORD`/`EPOCH` 与 SE 的元素顺序对齐，但 IE 本身不记录元素。
- **与 [[SUPP_补充限定]]（SUPPIE）**：非标准信息（如判定理由、额外说明、标准全文的超长文本）放 SUPPIE，不要擅自给 IE 加列。IE 的 Assumption 列出了“一般不用”的限定变量（`--ORRESU`、`--STRESN`、`--STRESU`、`--STAT`、`--METHOD`、`--BLFL` 等）。
- **与 [[CO_评论]]**：对未满足标准的自由文本叙述放 CO，不要塞进 `IETEST`。

---

## 6. 完整示例记录

下面演示受试者 `ABC-001-001` 在筛选期有 3 条未满足的入排标准：一条入选标准未满足（填 N）、两条排除标准被触发（填 Y）。假设 `RFSTDTC = 2024-03-01`，判定日期为 2024-02-20，因此 `IEDY = -10`。

| STUDYID | DOMAIN | USUBJID | IESEQ | IESPID | IETESTCD | IETEST | IECAT | IESCAT | IEORRES | IESTRESC | VISITNUM | VISIT | VISITDY | IEDTC | IEDY |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ABC-001 | IE | ABC-001-001 | 1 | 3 | INCL03 | Acceptable mammogram from local radiologist? | INCLUSION | MAJOR | N | N | 1 | SCREENING | -10 | 2024-02-20 | -10 |
| ABC-001 | IE | ABC-001-001 | 2 | 17 | EXCL17 | Ventricular Rate | EXCLUSION | MAJOR | Y | Y | 1 | SCREENING | -10 | 2024-02-20 | -10 |
| ABC-001 | IE | ABC-001-001 | 3 | 5 | EXCL05 | History of significant cardiovascular disease | EXCLUSION | MINOR | Y | Y | 1 | SCREENING | -10 | 2024-02-20 | -10 |

**这个例子在演示什么**：

- 行 1：入选标准 `INCL03` 未满足，`IEORRES = N`、`IESTRESC = N`，表示“这条入选标准没有满足”。
- 行 2–3：两条排除标准被触发，`IEORRES = Y`、`IESTRESC = Y`，表示“存在该排除情形”。同样是“未满足入排”，排除标准填 Y，与入选标准的 N 形成对照。
- `IECAT` 必填，分别写 `INCLUSION`/`EXCLUSION`；`IESCAT` 用 `MAJOR`/`MINOR` 标注主/次要例外。
- `IESPID` 保留 CRF 上的原始编号（3、17、5），`IETESTCD` 是 SDTM 短名（`INCL03`、`EXCL17`、`EXCL05`），二者可不同但都指向同一条标准。
- `IEDTC = 2024-02-20` 早于 `RFSTDTC = 2024-03-01`，所以 `IEDY = -10`；`VISITDY` 也是 -10（计划筛选日与实际判定日相同）。

---

## 7. 常见错误与 Pinnacle 21 常报问题

1. **把全部入排标准都放进 IE**：20 条标准全抄一遍，违反“只收未满足条目”的 Assumption。应只保留未满足的条目，全集放 TI。
2. **`IEORRES` 方向搞反**：入选标准未满足填 `Y`、排除标准被触发填 `N`。应结合 `IECAT`：入选未满足 = N，排除触发 = Y。
3. **`IECAT` 为空**：`IECAT` 是 Req，必须填 `INCLUSION`/`EXCLUSION`。P21 常见提示大意是“必需变量缺失”。
4. **`IECAT` 取值不在 `(IECAT)`**：写成 `INC`、`EXC`、`入选`。应使用标准 Submission Value。
5. **`IETESTCD` 超过 8 字符或以数字开头**：如 `INCLUSION03`、`3INCL`。变量命名规则不允许。
6. **`IETEST` 超过 200 字符或写成判定理由**：`IETEST` 只放标准原文描述，超长时放摘要并把全文放元数据；不要写“受试者因……不符合”。
7. **`IEORRES`/`IESTRESC` 用了非 Y/N 值**：如 `YES`、`NO`、`满足`、`不满足`。`(NY)` 要求 `Y`/`N`。
8. **`IEORRES` 与 `IESTRESC` 不一致且无说明**：两者通常应一致；若做了映射，应在 define/cSDRG 说明。
9. **把随机后的方案偏离写进 IE**：访视超窗、漏服、违禁用药应进 DV。P21/审阅常见提示大意是“IE 只用于入组资格判定”。
10. **`IEDTC` 非 ISO 8601**：写成 `2024/02/20`、`20-FEB-2024`，或把不完整日期补全。
11. **`IEDY` 算成 0 或差一天**：`IEDTC = RFSTDTC` 时应为 1；筛选期通常为负数。
12. **`IESEQ` 重复**：同一 `USUBJID` 内两条记录 `IESEQ` 相同。P21 常见提示大意是“--SEQ 在受试者内不唯一”。
13. **`USUBJID` 不在 DM 中**：P21 常见提示大意是“USUBJID 不在 DM 中”。筛败者也必须有 DM 记录。
14. **IE 与 TI 的 `IETESTCD` 口径不一致**：TI 用 `INCL03`，IE 用 `INCL3` 或 `INC03`，导致无法对照。应在研究层面统一编号。
15. **给 IE 擅自加列**：如 `IEREASON`、`IESTAT`。非标信息应进 SUPPIE。

---

## 8. v3.4 与 v3.3 差异（对照）

**v3.4 基线**：IE 在 SDTMIG v3.4（对应 SDTM v2.0）中属于 Findings 类，结构为“One record per inclusion/exclusion criterion not met per subject”，Key 为 `STUDYID, USUBJID, IETESTCD`，共 **18 个变量**；`IETESTCD`/`IETEST` 为 Topic/Synonym，`IECAT` 区分入选/排除，`IEORRES`/`IESTRESC` 为结果。

v3.4 与本域 v3.3 的变量集/结构一致；差异仅在 CT 版本与 define 的版本声明（SDTMIG 3.4 / SDTM 2.0）。

**从 3.3 升级到 3.4 的动作**：无需改变量结构；复核 `(IECAT)`（C66797）的 `INCLUSION`/`EXCLUSION` 写法、`(NY)`（C66742）取值，以及项目自定义 `IETESTCD` 与 TI 的一致性；define 声明 SDTMIG 3.4 / SDTM 2.0。全项目级差异（含 GF/CP/BE/BS/RELSPEC 新增、MO 退役、IS 修订）见 [[10_版本差异_v3.3与v3.4]]。

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[03_域的分类与数据集结构]]
- [[04_变量角色与Core属性]]
- [[05_变量命名与派生规则]]
- [[06_日期时间与ISO8601]]
- [[07_受控术语与编码]]
- [[TI_入排标准]]
- [[DM_人口学]]
- [[DV_方案偏离]]
- [[SV_受试者访视]]
- [[SE_受试者元素]]
- [[CO_评论]]
- [[SUPP_补充限定]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
