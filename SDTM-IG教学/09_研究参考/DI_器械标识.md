---
title: DI 器械标识（Device Identifiers）
tags:
  - SDTM
  - SDTMIG-MD
  - 研究参考
  - DI
  - 外部标准
category: 研究参考
updated: 2026-12-20
ig_version: SDTMIG-MD（外部标准）
compare_version: SDTMIG v3.4
related:
  - "[[00_SDTM教程总索引]]"
  - "[[AE_不良事件]]"
  - "[[GF_基因组学发现]]"
  - "[[MB_微生物学样本]]"
  - "[[MS_微生物药敏]]"
  - "[[BE_生物样本事件]]"
  - "[[BS_生物样本发现]]"
  - "[[RE_呼吸系统发现]]"
  - "[[OE_眼科检查]]"
  - "[[NV_神经系统发现]]"
  - "[[MK_肌肉骨骼系统发现]]"
  - "[[EG_心电图检查]]"
  - "[[PR_操作与程序]]"
  - "[[OI_非宿主生物标识]]"
  - "[[PB_药物基因组生物标志物标识]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
---

# DI 器械标识（Device Identifiers）

> IG 对照　[IG 第 441 页](../../SDTMIG_v3.4.pdf#page=441) · [来源索引](../../SDTMIG_v3.4_来源索引.md)

> [!summary] 定位：外部标准引用与 v3.4 联动指南（非 v3.4 主 IG 63 域成员）
> - **重要定性**：**`DI` 不属于 SDTMIG v3.4 主 IG 的 63 个标准域**。Section 9.1（PDF p. 441）仅提供指向 **`SDTMIG-MD`**（医疗器械实施指南）的外部引用。**因此本知识库不虚构 v3.4 主 IG 的 `DI_Variables_IG34.csv`。**
> - **但在 v3.4 主 IG 中高频登场**：`AE`（**新增 7 个器械变量**）、`BE`、`BS`、`EG`、`GF`、`RE` 等规范表，以及 `MK`、`NV`、`OE`、`PR`、`MB`、`MS`、`AG` 等示例大量通过 **`SPDEVID`** 关联 `DI`。
> - 本文选取 MB（p.263）和 RE（p.312）的 `di.xpt` 片段。另见 pp.97、225–226、304、311 的示例，列结构为 **`STUDYID, DOMAIN, SPDEVID, DISEQ, DIPARMCD, DIPARM, DIVAL`**——但正式开发与申报的完整规范、Role/Core/CT 仍**必须以项目锁定的 `SDTMIG-MD` 原文为准**。

分类：研究参考（外部标准） ｜ 总索引：[[00_SDTM教程总索引]] ｜ 相关：[[AE_不良事件]]、[[GF_基因组学发现]]、[[RE_呼吸系统发现]]、[[MB_微生物学样本]]、[[BE_生物样本事件]]、[[OI_非宿主生物标识]]、[[PB_药物基因组生物标志物标识]]

---

## 1. 标准归属与历史演变（SDTMIG v3.4 Section 9.1 原文）

**SDTMIG v3.4 Section 9.1（PDF p. 441）** 全文核心要点：

- `DI`（Device Identifiers）用于为器械建立标识，其值用来填充其他域中的 **`SPDEVID`** 变量。
- `DI` 由 **`SDTMIG-MD`**（*SDTMIG for Medical Devices*，官方地址：`https://www.cdisc.org/standards/foundational/medical-devices-sdtmig/`）引入。
- **归类演变**：最初归类为 *special-purpose domain*，自 **SDTM v1.7** 起正式改归为 **`Study Reference`（研究参考）** 数据集。
- **主 IG 边界**：v3.4 主 IG 不收录 `DI` 的变量规范表（Specification）、Assumptions 或完整示例；一切以 `SDTMIG-MD` 为准。

| ✅ 什么时候需要提交 `DI` | ❌ 什么时候不需要 `DI` |
|---|---|
| 试验本身使用研究性器械、伴随诊断设备、给药装置或对照假器械（sham device） | 研究完全无器械，或仅使用无关解释的常规实验室仪器 |
| v3.4 的 `AE`/`GF`/`BE`/`MB`/`MS`/`RE`/`OE`/`NV`/`MK` 等域填充了 **`SPDEVID`** | 只需记录药物暴露 → [[EX_暴露]] / [[EC_按收集方式记录的暴露]] |
| 需区分检测平台、试剂盒型号（如测序仪/肺功能仪/NAAT 试剂盒） | 需记录器械相关不良事件本身 → [[AE_不良事件]]（仅通过 `SPDEVID` 指回 `DI`） |
| 监管提交要求按 `SDTMIG-MD` 建模器械数据 | 无器械数据却造空 `di.xpt`（**禁止空表**） |

---

## 2. `DI` 核心概念与 v3.4 官方引用示意

> [!important] 严格声明：以下仅为 `SDTMIG-MD` 核心概念及 v3.4 正文引用示例
> 完整的 `DI` 变量列表、Type、Length、Role、Core、CT（如 `DIPARMCD`/`DIPARM` 受控术语表）以及假设条件，**必须查阅项目所用的 `SDTMIG-MD` 版本**，切勿直接将下列示意当作完整 Spec 抄写。 本节采用 [器械 IG 1.1 第 13 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=13) 至第 14 页的 DI 规格和假设。

### 2.1 `DI` 核心字段概念（纵表参数结构）

| 概念字段 | 含义与作用 | 关键说明 |
|---|---|---|
| `STUDYID` | 研究唯一标识 | 全研究各域保持一致 |
| `DOMAIN` | 域缩写 | 固定填 `"DI"` |
| `SPDEVID` | 申办方定义的器械引用键 | **跨数据集外键**；必须在所有使用 `SPDEVID` 的域（如 `AE`/`GF`/`RE`）间唯一、稳定、逐字符一致（不含 `USUBJID`） |
| `DISEQ` | 同一器械、同一参数内的序号 | Num、Identifier、Exp。按 `SPDEVID` 和 `DIPARMCD` 的组合保证唯一性。见 [器械 IG 1.1 第 13 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=13)、[器械 IG 1.1 第 14 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=14) 假设 8。 |
| `DIPARMCD` | 器械标识参数短名 | 如示意片段中的 `DEVTYPE`、`TRADENAM`；完整受控术语见 `SDTMIG-MD` / CT |
| `DIPARM` | 器械标识参数全名 | 如示意片段中的 `Device Type`、`Trade Name` |
| `DIVAL` | 该器械在该参数下的取值 | 如 `SPIROMETER`、`NUCLEIC ACID AMPLIFICATION TEST`、`HAIN GENOTYPE MTBDRplus` |

> [!note] 零基础提示：`DI` 没有 `USUBJID`！
> 如同 `OI` 登记非宿主生物一样，`DI` 是“器械名册”（**Study Reference**），不是受试者级数据集。**“哪位受试者使用了哪个器械”**写在受试者级域（`AE`/`BE`/`GF`/`RE`/`PR` 等）里，同时携带 `USUBJID` 与 `SPDEVID`。

### 2.2 主 IG 的 `di.xpt` 示例选摘（两份）

虽然 Section 9.1 不含规范表，但 v3.4 正文在跨表联合示例中直接演示了 `di.xpt` 如何配合主 IG 域使用：

**① 来自 `MB` / `MS` Example 3（PDF p. 263，关联核酸扩增检测平台 `ABC765`）**：

| Row | STUDYID | DOMAIN | SPDEVID | DISEQ | DIPARMCD | DIPARM | DIVAL |
|---:|---|---|---|---:|---|---|---|
| 1 | ABC | DI | ABC765 | 1 | DEVTYPE | Device Type | NUCLEIC ACID AMPLIFICATION TEST |
| 2 | ABC | DI | ABC765 | 2 | TRADENAM | Trade Name | HAIN GENOTYPE MTBDRplus |

> 上表保留 [IG 3.4 第 263 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=263) 的跨参数序号 1、2。[器械 IG 1.1 第 16 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=16) 也有跨参数递增的示例。实施时按 [器械 IG 1.1 第 13 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=13)、[器械 IG 1.1 第 14 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=14) 判断。若每台器械的每项参数均只有一个值，则各行 DISEQ 均取 1。同一参数有多个值时，用序号区分。示例不能推出同一器械内必须连续编号。

**② 来自 `RE` 肺功能检查示例（PDF p. 312，关联肺量计 `ABC001`）**：

| Row | STUDYID | DOMAIN | SPDEVID | DISEQ | DIPARMCD | DIPARM | DIVAL |
|---:|---|---|---|---:|---|---|---|
| 1 | XYZ | DI | ABC001 | 1 | DEVTYPE | Device Type | SPIROMETER |

---

## 3. SDTMIG v3.4 中通过 `SPDEVID` 关联 `DI` 的主域全景

在 SDTMIG v3.4 中，多类主域在**规范表（Specification）**或**示例/说明（Assumptions/Examples）**中直接引用 `SPDEVID` 指向 `DI`：

| 类别 | 主 IG 域 | 在 v3.4 中的体现方式 | 典型关联场景 |
|---|---|---|---|
| **Events** | [[AE_不良事件]] | 规范表 **v3.4 新增 7 器械变量**（详见第 4 节） | 与研究器械或辅助器械相关的 AE、因果与处置 |
| **Events** | [[BE_生物样本事件]] | 规范表含 `SPDEVID`（PDF p. 143） | 采样容器/采集设备标识（p. 145–147） |
| **Findings** | [[BS_生物样本发现]] | 规范表含 `SPDEVID`（PDF p. 196） | 样本分析所用设备/平台 |
| **Findings** | [[EG_心电图检查]] | 规范表含 `SPDEVID`（PDF p. 185） | 心电图采集仪器 |
| **Findings** | [[GF_基因组学发现]] | 规范表含 `SPDEVID`（PDF p. 221） | Assumption 3：测序平台、检测试剂盒/panel（p. 224） |
| **Findings** | [[RE_呼吸系统发现]] | 规范表含 `SPDEVID`（PDF p. 308） | 肺功能测定仪 `SPIROMETER`（p. 310–312） |
| **Findings（示例/说明引用）** | [[MB_微生物学样本]] / [[MS_微生物药敏]] | 示例与说明（PDF pp. 261–263） | NAAT 检测平台 `ABC765` 关联 `DI` |
| **Findings（示例/说明引用）** | [[MK_肌肉骨骼系统发现]] / [[NV_神经系统发现]] / [[OE_眼科检查]] | 示例/说明引用 `SPDEVID`（PDF pp. 27–28, 296–298, 303–304） | 影像/PET/VEP/OCT 等检测器械 |
| **示例引用** | [[AG_操作剂]] / [[PR_操作与程序]] | pp.96–97 的 AG 示例在 RE 记录中使用 `SPDEVID`，pp.303–304 的 PR 示例也使用该标识。AG 与 PR 规范表均未内置此列。 | 先核查器械来源与适用模型，再决定是否追加。 |

---

## 4. 重点联动：`AE` 在 v3.4 新增的 7 个器械相关变量

**SDTMIG v3.4 Appendix E（PDF p. 455）与 Section 6.2.1（PDF pp. 134–136）** 为支持药械组合产品与器械研究，在 **`AE`** 域一次新增了 **7 个 `Perm` 器械相关变量**（全部 `Char`）：

| # | Variable Name | 官方 Variable Label | CT / Codelist | Role | Core | 关键业务含义与法规依据（原文摘录） |
|---:|---|---|---|---|---|---|
| 1 | `SPDEVID` | Sponsor Device Identifier | — | Identifier | Perm | 指向 `DI` 中定义的唯一器械编号（研究性器械或辅助器械均可）。 |
| 2 | `AEACNDEV` | Action Taken with Device | `(DEACNDEV)` | Record Qualifier | Perm | 因该不良事件对器械采取的措施（如移除、调整等）。 |
| 3 | `AEUNANT` | Unanticipated Adverse Device Effect | `(NY)` | Record Qualifier | Perm | 非预期严重器械不良效应（UADE），仅适用于 SAE，存收集值而非派生值；依据 **21 CFR Part 812.3(s)**。 |
| 4 | `AERLPRC` | Rel of AE to Device-Related Procedure | `*` | Record Qualifier | Perm | AE 与**器械相关操作**（植入、调整、取出等）的因果关系；EU 遵循 **MEDDEV 2.7/3**，US 无强制 CT。 |
| 5 | `AERLPRT` | Rel of AE to Non-Dev-Rel Study Activity | `*` | Record Qualifier | Perm | AE 与**非器械相关方案活动**（如合用药物调整、其他检查）的因果关系；EU 遵循 **MEDDEV 2.7/3**。 |
| 6 | `AERLDEV` | Relationship of Event to Device | `*` | Record Qualifier | Perm | AE 与**器械本身**的因果关系（器械须有 `SPDEVID`）；EU 遵循 **MEDDEV 2.7/3**，US 无强制 CT。 |
| 7 | `AESINTV` | Needs Intervention to Prevent Impairment | `(NY)` | Record Qualifier | Perm | 是否需要医疗或外科干预以预防永久性功能障碍或结构损伤（严重性判定之一）；依据 **21 CFR Part 803.3(w)(3)**。 |

> [!tip] 审阅提醒
> `AERLDEV`、`AERLPRC`、`AERLPRT` 均要求涉事器械在数据中有对应的 **`SPDEVID`**；若使用了 `SPDEVID`，就必须在提交包中配套提供 **`di.xpt`**（按 `SDTMIG-MD` 构建）！

---

## 5. `cSDRG` 与 `Define-XML` 声明要点（可直接改写复用）

### 5.1 `cSDRG` 声明模板

```text
3.X Device Identifiers (DI) Dataset
Although SDTMIG v3.4 (Section 9.1) does not include the specification table for the
Device Identifiers (DI) dataset, this study utilizes medical devices/assay platforms
referenced via SPDEVID in [list domains, e.g., AE, BE, GF, RE]. Therefore, the DI
dataset (di.xpt) has been created in accordance with SDTMIG for Medical Devices
(SDTMIG-MD) Version [X.X] and classified as a Study Reference dataset (no USUBJID).
The sponsor-defined SPDEVID values uniquely identify each device/platform and match
exactly across DI and all referencing subject-level domains.
```

### 5.2 `Define-XML` 核对要点

1. **双标准声明**：除 `SDTMIG v3.4` 外，需在 `cSDRG`（及相应 Metadata 注释）中明确 **`SDTMIG-MD` 的具体版本号**。
2. **数据集属性**　`DI` 为 `Study Reference`，标记 `IsReferenceData="Yes"`，无 `USUBJID`。按 `STUDYID + SPDEVID + DIPARMCD + DISEQ` 组合查重。仅凭跨参数的 DISEQ 重复不能判错。见 [器械 IG 1.1 第 13 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG-MD_v1.1.pdf#page=13) 至第 14 页。
3. **跨表一致性**：用自动化程序核验所有域（`AE`/`BE`/`BS`/`EG`/`GF`/`RE` 等）中出现的非空 `SPDEVID` **100% 存在于 `DI.SPDEVID` 中**（无孤儿引用、无大小写/空格差异）。

---

## 6. 常见错误与 P21 核查清单

| # | 常见错误 | 风险 / P21 提示方向 | 正确处理 |
|---:|---|---|---|
| 1 | 在 `AE`/`GF`/`RE` 填了 `SPDEVID`，但漏交 `di.xpt` | 孤儿引用 / 找不到器械定义 | 配套提交按 `SDTMIG-MD` 生成的 `di.xpt` |
| 2 | 把 `DI` 当成受试者域强加 `USUBJID`、`--DTC` | 变量不属于该数据集 | `DI` 仅保留器械级参考结构，受试者关联放受试者域 |
| 3 | 无器械数据却提交空 `di.xpt` | 冗余空数据集 | 无需求明确不提交 |
| 4 | 混淆 `SPDEVID`（内部引用键）与厂商 `UDI-DI` | 跨表连接失败/重复键值 | 明确构造规则并在 `cSDRG` 披露，保证全库一致 |
| 5 | 只声明 `SDTMIG v3.4`，不注明 `SDTMIG-MD` 版本 | 审阅者无法核查变量规范依据 | `cSDRG` 必须注明所用 `SDTMIG-MD` 具体版本 |
| 6 | 凭记忆套用网络旧版 `DI` 变量表 | Role/Core/CT 偏差 | 必须核对项目锁定的 `SDTMIG-MD` 原文 |

---

## 7. 折叠自测题（6 题，点击展开核对答案）

<details>
<summary>1. `DI` 是否属于 SDTMIG v3.4 主 IG 的 63 个标准域？v3.4 主 IG 如何定位 `DI`？</summary>

**不属于**。SDTMIG v3.4 Section 9.1 仅提供指向外部标准 **`SDTMIG-MD`** 的引用，说明自 SDTM v1.7 起 `DI` 归类为 `Study Reference`，并用于填充 `SPDEVID`。
</details>

<details>
<summary>2. 为什么本知识库不提供 `DI_Variables_IG34.csv`？</summary>

因为 SDTMIG v3.4 主 IG 并未收录 `DI` 的变量规范表（完整规范、Role/Core/CT 均在外部 `SDTMIG-MD`）。不造不存在的 v3.4 主 IG 变量 CSV 以防误导。
</details>

<details>
<summary>3. v3.4 正文的联合示例（`MB` p. 263、`RE` p. 312）中展示了 `di.xpt` 的哪些列？</summary>

展示了 **`STUDYID, DOMAIN, SPDEVID, DISEQ, DIPARMCD, DIPARM, DIVAL`**（例如 `DEVTYPE = SPIROMETER`、`TRADENAM = HAIN GENOTYPE MTBDRplus`）。正式 Spec 仍须查 `SDTMIG-MD`。
</details>

<details>
<summary>4. SDTMIG v3.4 在 `AE` 域新增了哪 7 个与器械相关的变量？它们的 Core 属性是什么？</summary>

**`SPDEVID`、`AEACNDEV`、`AEUNANT`、`AERLPRC`、`AERLPRT`、`AERLDEV`、`AESINTV`**，7 个变量全部为 **`Perm`（`Char`）**。
</details>

<details>
<summary>5. `AE` 中 `AERLDEV`、`AERLPRC`、`AERLPRT` 在欧盟和美国分别遵循什么术语要求？</summary>

在欧盟遵循 **MEDDEV 2.7/3** 术语（如 Not Related, Unlikely, Possible, Probable, Causal Relationship）；在美国无强制受控术语。
</details>

<details>
<summary>6. 某项目在 `GF` 中填了测序仪 `SPDEVID = "SEQ01"`，但没有 `AE` 与器械相关，还需要提交 `di.xpt` 吗？`cSDRG` 应写什么？</summary>

**需要**（只要其他提交域使用了 `SPDEVID`，就应在 `di.xpt` 中定义它）。`cSDRG` 须注明引用了 `SPDEVID` 的域清单（如 `GF`）及构建 `di.xpt` 所遵循的 **`SDTMIG-MD` 版本号**。
</details>

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[AE_不良事件]]
- [[GF_基因组学发现]]
- [[BE_生物样本事件]]
- [[BS_生物样本发现]]
- [[EG_心电图检查]]
- [[RE_呼吸系统发现]]
- [[MB_微生物学样本]]
- [[MS_微生物药敏]]
- [[MK_肌肉骨骼系统发现]]
- [[NV_神经系统发现]]
- [[OE_眼科检查]]
- [[PR_操作与程序]]
- [[EX_暴露]]
- [[EC_按收集方式记录的暴露]]
- [[OI_非宿主生物标识]]
- [[PB_药物基因组生物标志物标识]]
- [[09_DefineXML与Pinnacle21]]
- [[10_版本差异_v3.3与v3.4]]
