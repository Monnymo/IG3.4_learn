---
title: 09 Define-XML 与 Pinnacle 21 校验
tags:
  - SDTM
  - SDTMIG34
  - 基础
  - DefineXML
  - DefineXML21
  - Pinnacle21
  - cSDRG
category: 基础
ig_version: SDTMIG v3.4
compare_version: SDTMIG v3.3
related:
  - "[[00_SDTM教程总索引]]"
  - "[[02_IG_Model_CT_DefineXML的关系]]"
  - "[[04_变量角色与Core属性]]"
  - "[[07_受控术语与编码]]"
  - "[[08_关系结构总览_SUPP_RELREC_POOLDEF]]"
  - "[[10_版本差异_v3.3与v3.4]]"
created: 2026-12-06
updated: 2026-12-20
---

# 09 Define-XML 与 Pinnacle 21 校验

> IG 对照　[IG 第 17 页](../../SDTMIG_v3.4.pdf#page=17)、[IG 第 22 页](../../SDTMIG_v3.4.pdf#page=22)、[IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36) · [Define 2.1 XSD](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/schema/cdisc-define-2.1/define2-1-0.xsd) · [来源索引](../../SDTMIG_v3.4_来源索引.md) · [规则及行号](../../SDTMIG_v3.4_来源文件/校验规则出处.md)

> [!summary] 一句话与手册定位（Define-XML 2.1 × SDTMIG v3.4 × SDTM v2.0）
> - **数据集是事实，Define-XML 是事实的机器可读说明书，Pinnacle 21（P21）核验“事实、标准、说明书”三方一致性，cSDRG 解释无法清零的合理差异。**
> - 本篇为**「编写 Spec → 生成 Define-XML 2.1 → P21 校验（SDTMIG 3.4）→ 撰写 cSDRG」完整闭环实战手册**，涵盖 Define-XML 2.1 相比 2.0 的关键升级、分步 XML 示例与依赖说明、P21 高频规则核查对照表、英文 cSDRG 标准说明话术模板、提交包最终 QC Checklist 及 8 道自测题。

分类：基础 ｜ 总索引：[[00_SDTM教程总索引]] ｜ 上一篇：[[08_关系结构总览_SUPP_RELREC_POOLDEF]] ｜ 下一篇：[[10_版本差异_v3.3与v3.4]]

---

## 1. 端到端闭环工作流与提交包交付物

### 1.1 完整闭环流程图

```mermaid
flowchart LR
    A["1. 编写并锁定 Spec<br/>(Datasets / Variables / VLM /<br/>CodeLists / Methods / Comments)"] --> B["2. 主编程产出 *.xpt<br/>+ 独立 QC 双端比对"]
    B --> C["3. 由 Spec 自动生成<br/>Define-XML 2.1 + Define.pdf"]
    C --> D["4. P21 校验<br/>(选 SDTMIG 3.4 + 锁定 CT + Define 2.1)"]
    D --> E{"发现 Error / Warning?"}
    E -- "真错 (True Issue)" --> F["定位并修复源端<br/>(数据 / Spec / Define / aCRF)"]
    F --> B
    E -- "已知冲突或合理偏差<br/>(Justifiable Issue)" --> G["5. 撰写 cSDRG 英文说明<br/>(同步更新 Define CommentDef)"]
    G --> H["6. 最终一致性核对<br/>(XPT / Define / TS / aCRF / cSDRG)"]
    H --> I["7. 锁定提交包"]
```

> [!tip] 三条工程铁律
> 1. **先锁 Spec，再写程序与 Define**：Spec 是单一事实来源（SSOT）；若后期改 Spec，程序、独立 QC、Define 与 aCRF 必须联动重跑。
> 2. **维护一致的元数据来源**。建议从受控 Spec 生成 Define。修改后核对元素顺序、OID 引用和数据集实物，再做 XSD 与适用规则校验。
> 3. **P21 要“逐域增量跑”，不要等到锁库前一天**：每完成一批域就跑一次 P21，早期发现 `SD0059`、`SD1079`、`CT2001` 的修复成本最低。

### 1.2 提交包元数据交付件矩阵

| 文件 | 作用 | 核心对齐对象 | 责任方 |
|---|---|---|---|
| `*.xpt` | 遵循 SAS Transport v5（XPT）的 SDTM 数据集 | IG 3.4 / Model 2.0 / 锁定 CT | 编程 / 独立 QC |
| `define.xml` | 机器可读元数据说明书（Define-XML 2.1） | `*.xpt` 物理结构、aCRF、CT、TS | 编程 / 标准团队 |
| `define.pdf`（推荐） | `define.xml` 的可读 PDF 样式渲染版 | 与 `define.xml` 完全同源导出 | 工具自动生成 |
| `acrf.pdf` | 注释版 CRF（标注每个采集字段去向及域/变量） | 研究者或受试者采集时的 `def:DocumentRef`，见 [Define 2.1 第 83 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83) | 数据管理 / 编程 |
| `csdrg.pdf` | 临床研究数据审阅者指南（Clinical Study Data Reviewer's Guide） | P21 遗留差异、CT/词典版本、特殊约定 | 统计 / 编程 |
| `ts.xpt` | 试验摘要数据集（按接收方要求核对 `SDTIGVER`、`SDTMVER`、`INDIC` 等参数） | 与 `define.xml` `<def:Standards>` 及 cSDRG 一致 | 统计 / 编程 |

> 监管审阅者通常先读 **cSDRG + `define.xml`**，再下钻查验 `*.xpt`。说明书与实物不符，或版本声明互相打架，是最先被退回或发问的问题。

---

## 2. Define-XML 2.1 相比 2.0 的关键升级

SDTMIG v3.4（对应 SDTM v2.0）项目推荐且默认配套 **Define-XML 2.1**（命名空间 `xmlns:def="http://www.cdisc.org/ns/def/v2.1"`）。相比 Define-XML 2.0，2.1 带来了结构级与语义级升级：

| 升级维度 | Define-XML 2.0（旧） | Define-XML 2.1（当前基准） | 实战影响与注意点 |
|---|---|---|---|
| **标准声明（`def:Standards`）** | 仅在 `MetaDataVersion` 上写 `@def:StandardName` 与 `@def:StandardVersion`，整个文件只能声明一套标准 | 新增 **`<def:Standards>`** 容器与多个 **`<def:Standard>`** 子元素（区分 `Type="IG"` 与 `Type="CT"`，CT 可带 `PublishingSet="SDTM"`）；在 `ItemGroupDef` / `CodeList` 上用 **`def:StandardOID`** 精确关联 | 本例声明 SDTMIG 3.4 和实际锁定的 CDISC CT。对应的 SDTM 2.0 基础模型可在描述和 cSDRG 中交代。 |
| **来源拆分（`def:Origin`）** | 仅用单一 `@Type`（如 `CRF`、`eDT`、`Derived`、`Assigned`、`Protocol`、`Predecessor`） | 拆分为 **`@Type`**（如何产生）+ **`@Source`**（谁/何系统提供）；2.0 的 `CRF`/`eDT` 统一升级为 **`Type="Collected"`** 搭配 `@Source` | 按 Define-XML v2.1 §4.3.2.1，SDTM 中 `Collected`/`Derived`/`Assigned`/`Protocol` 的 **`Source` 均为必填**（唯独 `Predecessor` 不填 `Source`）；混合来源仍须在 **VLM** 中拆分（见 [[04_变量角色与Core属性]]） |
| **无数据与非标准标记** | 空数据集或预期但无数据的变量无原生布尔标记，仅靠文字注释 | 新增 **`def:HasNoData="Yes"`**（可用在 `ItemGroupDef` 与 `ItemRef`）和 **`def:IsNonStandard="Yes"`**（标注自定义域/非标准变量） | 对收集了但全空的 `Exp`/`Perm` 变量或空表，配合 `def:CommentOID` 显式告知审阅者 |
| **注释系统（`def:CommentDef`）** | 已有 `def:CommentDef` / `def:CommentOID` | 扩展挂载范围，可直接挂载到 `def:Standard`、`def:WhereClauseDef`、`ItemGroupDef`、`ItemRef`、`ItemDef`、`CodeList` | 解释 `Exp` 空列原因、CT 扩展/冲突背景、特殊衍生规则 |
| **值级元数据（VLM）** | `def:ValueListDef` + `def:WhereClauseDef` | 延续并强化支持 `def:HasNoData`、`def:Origin` 的 `Type`/`Source` 细粒度声明；`WhereClauseDef` 支持 `EQ`、`IN`、`NE`、`LT`/`GT` 等比较器 | Findings 域（`--ORRES`/`--STRESC`/`--STRESN`/`--STRESU`）、`SUPP--.QVAL`、`TS.TSVAL` 及混合 Origin 变量必写 |
| **派生方法（`MethodDef`）** | `MethodDef` + `Description` + `FormalExpression` | 与 2.0 结构一致，继续在 `ItemRef/@MethodOID` 引用；推荐写清 `Type="Computation"` 及精确逻辑与缺失值规则 | 须与实际算法一致 |
| **代码表（`CodeList`）** | 使用 `<Alias Context="nci:ExtCodeID" Name="..."/>`、`def:ExtendedValue="Yes"` | 新增 **`CodeList/@def:StandardOID`** 绑定具体 CT 标准版本；继续用 **`<Alias Context="nci:ExtCodeID"/>`** 关联 NCI C-Code、用 **`def:ExtendedValue="Yes"`** 标记可扩展词表中的申办方新增词条 | 不可扩展（`Extensible=No`）码表**严禁**出现 `def:ExtendedValue="Yes"`；见下文 2.2 的 `nciodm:CodeListOID` 兼容说明 |
| **文件位置（`def:leaf`）** | `def:leaf` + `def:title` | 维持 `def:leaf`（`ID="LF.AE"`，`xlink:href="ae.xpt"`）与 `ItemGroupDef/@def:ArchiveLocationID` 关联 | 文件名须全小写且与实际 `.xpt` 大小写一致 |

### 2.1 `def:Origin` 在 Define-XML 2.1 中的 `Type` × `Source` 组合速查

| `def:Origin/@Type` | `def:Origin/@Source` 要求（§4.3.2.1） | 典型 SDTM 场景 | 是否挂 aCRF `DocumentRef`？ |
|---|---|---|---|
| **`Collected`** | **必填**：`Subject` / `Investigator` / `Vendor` | `AETERM`（`Investigator`）、ePRO `QSORRES`（`Subject`）、中心实验室 `LBORRES`（`Vendor`） | 当 Type 为 Collected，且 Source 为 Investigator 或 Subject 时，必须通过 `def:DocumentRef` 指向 aCRF 对应的 `def:leaf`。用 `def:PDFPageRef` 定位表单页。Vendor 电子传输不一律要求 aCRF 页码。见 [Define 2.1 第 32 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=32)、[Define 2.1 第 83 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83)。 |
| **`Derived`** | **必填**：`Sponsor` 或 `Vendor` | `AESTDY`、`AGE`、`LBSTRESN`、`DM.RFXSTDTC`、`--LOBXFL` | 否（改在 `ItemRef/@MethodOID` 挂 `MethodDef`） |
| **`Assigned`** | **必填**：`Sponsor` 或 `Vendor` | `DOMAIN`、`LBTESTCD`、`SUPP--.QNAM`、受控映射常量 | 否（必要时挂 `MethodDef` 或 `CommentDef`） |
| **`Protocol`** | **必填**：`Sponsor` | `TA.ARM`、`TI.IETEST`、`TS` 方案参数 | 否 |
| **`Predecessor`** | **不填 `@Source`**（唯一例外） | ADaM 直接从 SDTM 继承的变量（SDTM 极少用） | 否 |

> [!note] 关于 `Not Available` 与 XSD 语法层差异
> - 按 Define-XML v2.1 §4.3.2.1 SDTM 组合规则，**`Not Available` 不适用于标准 SDTM 数据集**；研究未收集但需保留的 `Exp` 空列（或已收集但全空的 `Perm` 列）应在 `ItemRef` 标记 `def:HasNoData="Yes"`，并在对应 `ItemDef` 挂 `def:CommentOID` 指向 `CommentDef` 说明原因。
> - 在 XML Schema（XSD）语法层，`@Source` 属性本身为 optional；切勿把“违反 §4.3.2.1 组合规则”等同于“缺 `@Source` 必然报 XML 语法错（`DD0001`）”。

> [!warning] `def:Origin` 必须对齐全列语义
> 如果某列同时包含采集值与派生值（例如 `QS.QSSTRESN` 中单题为 `Collected`、总分为 `Derived`），**严禁**只在数据集级笼统写一个 `Derived`，必须在 **`def:ValueListDef`** 中按 `WhereClauseDef` 拆分声明各自 `def:Origin`。 依据 [IG 3.4 第 26 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=26) §4.1.8.2、[Define 2.1 第 44 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=44) 至第 45 页。

### 2.2 关于 `<Alias Context="nci:ExtCodeID">` 与 `nciodm:CodeListOID`

- **Define-XML 2.1 官方标准写法**：通过 `<Alias Context="nci:ExtCodeID" Name="C66769"/>` 在 `<CodeList>` 和 `<CodeListItem>` 上挂载 NCI EVS Concept Code（P21 官方验证引擎默认读取此字段）。
- **与 `nciodm:CodeListOID` 的区别与兼容说明**：部分外部术语导入工具或基于 NCI EVS ODM 扩展（命名空间 `xmlns:nciodm="http://ncicb.nci.nih.gov/xml/odm/EVS/CDISC"`）的系统会使用 `nciodm:CodeListOID` 或 `nciodm:ExtCodeID` 标识 NCI 代码表 ID。**正式提交给 FDA / PMDA / NMPA 的 `define.xml` 应严格遵循 CDISC Define-XML 2.1 Schema**（使用 `def:` 命名空间 + `<Alias Context="nci:ExtCodeID"/>` + `def:ExtendedValue="Yes"`），切勿在无 Schema 声明的情况下混写自定义 `nciodm:` 属性，否则会触发 `DD0001` Schema 校验错误。

---

## 3. Define-XML 2.1 分步示例

> [!important] 这是六组教学片段，各自演示一个结构，不能直接拼成提交文件。
> 第 3.1 节提供命名空间和文档外壳。其余片段共用这套声明。实际使用时按 [Define-XML 2.1](https://www.cdisc.org/standards/data-exchange/define-xml/define-xml-v2-1) 的元素顺序组织文档，并补齐下列依赖。

| 省略的内容 | 组装完整文档时要补充的对象 |
|---|---|
| AE 变量定义 | `IT.AE.STUDYID`、`IT.AE.DOMAIN`、`IT.AE.USUBJID`、`IT.AE.AESEQ`、`IT.AE.AETERM`、`IT.AE.AEDECOD`、`IT.AE.AESTDTC`、`IT.AE.AEENDTC` |
| 值级条件引用的变量 | `IT.LB.LBTESTCD`、`IT.LB.LBSPEC`、`IT.SUPPDM.QNAM` |
| 代码表 | `CL.AESEV`、`CL.QUALRES` |

还须完整描述实际提交的各域、变量、来源和外部文件。在最终 Define 中验证每个引用都能定位到相应定义，按 XSD 校验并与数据集逐列比对。

### 3.1 根元素、`MetaDataVersion` 与 `def:Standards` 声明

```xml
<?xml version="1.0" encoding="UTF-8"?>
<?xml-stylesheet type="text/xsl" href="define2-1.xsl"?>
<ODM xmlns="http://www.cdisc.org/ns/odm/v1.3"
     xmlns:xlink="http://www.w3.org/1999/xlink"
     xmlns:def="http://www.cdisc.org/ns/def/v2.1"
     ODMVersion="1.3.2"
     FileOID="FILE.STUDY001.SDTM.DEFINE21"
     FileType="Snapshot"
     CreationDateTime="2026-12-20T10:00:00+08:00"
     def:Context="Submission">

  <Study OID="STUDY.001">
    <GlobalVariables>
      <StudyName>STUDY001</StudyName>
      <StudyDescription>A Phase 3 Randomized Study of Drug X in Patients with Condition Y</StudyDescription>
      <ProtocolName>PROTO-001-CN</ProtocolName>
    </GlobalVariables>

    <MetaDataVersion OID="MDV.STUDY001.SDTM.3.4"
                     Name="Study 001 SDTM Data Definitions"
                     Description="SDTM Data Definitions following SDTMIG v3.4 / SDTM v2.0"
                     def:DefineVersion="2.1.0">

      <!-- 1. Define-XML 2.1 标准声明块（替代 2.0 的 MetaDataVersion 全局属性） -->
      <def:Standards>
        <def:Standard OID="STD.SDTMIG.3.4"
                      Name="SDTMIG"
                      Type="IG"
                      Status="Final"
                      Version="3.4"/>
        <def:Standard OID="STD.CT.SDTM"
                      Name="CDISC/NCI"
                      Type="CT"
                      PublishingSet="SDTM"
                      Status="Final"
                      Version="2024-09-27"
                      def:CommentOID="COM.STD.CT"/>
      </def:Standards>

      <!-- 2. 外部注释文档引用（aCRF 与 cSDRG） -->
      <def:AnnotatedCRF>
        <def:DocumentRef leafID="LF.ACRF"/>
      </def:AnnotatedCRF>
      <def:SupplementalDoc>
        <def:DocumentRef leafID="LF.CSDRG"/>
      </def:SupplementalDoc>

      <!-- 以下放入 ValueListDef / WhereClauseDef / ItemGroupDef / ItemDef / CodeList / MethodDef / CommentDef / leaf -->

    </MetaDataVersion>
  </Study>
</ODM>
```

> **标准版本**　按 [Define CT 第 14 页](../../SDTMIG_v3.4_来源文件/DefineCT_2026-03-27.pdf#page=14)、[Define CT 第 16 页](../../SDTMIG_v3.4_来源文件/DefineCT_2026-03-27.pdf#page=16) 的标准名和类型声明 IG 及 CT。SDTM 2.0 是基础模型，不另写成 `Name="SDTM" Type="IG"`。CT 发布日期应与已锁定版本、cSDRG 和校验配置一致。`SDTMCTVER` 不是 C66738 的标准短码，也超过 8 字符。只有 TS 确实采用合规的对应参数时才交叉核对。

### 3.2 `ItemGroupDef`（数据集定义示例：`AE`）

```xml
<ItemGroupDef OID="IG.AE"
              Name="AE"
              Domain="AE"
              SASDatasetName="AE"
              Repeating="Yes"
              IsReferenceData="No"
              Purpose="Tabulation"
              def:Structure="One record per adverse event per subject"
              def:StandardOID="STD.SDTMIG.3.4"
              def:ArchiveLocationID="LF.AE">
  <Description>
    <TranslatedText xml:lang="en">Adverse Events</TranslatedText>
  </Description>
  <ItemRef ItemOID="IT.AE.STUDYID" Role="Identifier" OrderNumber="1" Mandatory="Yes" KeySequence="1"/>
  <ItemRef ItemOID="IT.AE.DOMAIN"  Role="Identifier" OrderNumber="2" Mandatory="Yes"/>
  <ItemRef ItemOID="IT.AE.USUBJID" Role="Identifier" OrderNumber="3" Mandatory="Yes" KeySequence="2"/>
  <ItemRef ItemOID="IT.AE.AESEQ"   Role="Identifier" OrderNumber="4" Mandatory="Yes" KeySequence="3"
           MethodOID="MT.AE.AESEQ"/>
  <ItemRef ItemOID="IT.AE.AETERM"  Role="Topic" OrderNumber="5" Mandatory="Yes"/>
  <ItemRef ItemOID="IT.AE.AEDECOD" Role="Synonym Qualifier" OrderNumber="6" Mandatory="Yes"/>
  <ItemRef ItemOID="IT.AE.AESEV"   Role="Record Qualifier" OrderNumber="7" Mandatory="No"/>
  <ItemRef ItemOID="IT.AE.AESTDTC" Role="Timing" OrderNumber="8" Mandatory="No"/>
  <ItemRef ItemOID="IT.AE.AEENDTC" Role="Timing" OrderNumber="9" Mandatory="No"
           def:HasNoData="Yes"/>
  <ItemRef ItemOID="IT.AE.AESTDY"  Role="Timing" OrderNumber="10" Mandatory="No"
           MethodOID="MT.AE.AESTDY"/>
  <def:Class Name="EVENTS"/>

  <!-- 数据集文件通过 def:ArchiveLocationID 关联到对应的 leaf。 -->
  <def:leaf ID="LF.AE" xlink:href="ae.xpt">
    <def:title>ae.xpt</def:title>
  </def:leaf>
</ItemGroupDef>
<!-- 示例仅展示部分列。AEENDTC 的 ItemDef 应通过 def:CommentOID 引用 COM.AE.AEENDTC。 -->
```

> 此处仅示范 AE 的部分列和引用。`AESTDY` 的来源包括 `AE.AESTDTC` 与 `DM.RFSTDTC`。实交时按 AE 规范表保留全部 Req、Exp 列及适用的 Perm 列，按物理列序重新编号。`def:Class` 描述数据集类别，`def:ArchiveLocationID` 引用本例的 `LF.AE`。

> **结构核对**　先排 `Description`、`ItemRef` 和适用的 `Alias`，再排 `def:Class`、`def:leaf`。`Role` 是 `ItemRef` 的可选原生属性，本例显式展示，勿加 `def:`。见 [ODM 第 531、1590–1593 行](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/schema/cdisc-odm-1.3.2/ODM1-3-2-foundation.xsd)、[Define 扩展第 77–81 行](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/schema/cdisc-define-2.1/define-extension.xsd)。XSD 通过后仍须核查本章列出的 13 个省略引用目标。

### 3.3 `ItemDef`（涵盖 Collected、Derived 与挂 VLM 三类典型变量）

本例 AESEV 使用 MILD、MODERATE、SEVERE，最长 8 个 ASCII 字符，见 [IG 第 36 页](../../SDTMIG_v3.4.pdf#page=36)、[SDTM CT 2026-03-27 第 81 页](../../SDTMIG_v3.4_来源文件/SDTM_CT_2026-03-27.pdf#page=81)。本例假设 AESTDY 的允许整数宽度上限为 8，所以写 `Length="8"`。负数的负号占一位。若项目允许范围为 −365 到 999，最大宽度是 4。XPT 存储字节数不能直接填入数值型 Length。见 [Define 2.1 第 29 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=29)、[Define 2.1 第 81 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=81)。

```xml
<!-- 本例 AESEV 由研究者通过 CRF 采集，关联相应 aCRF 页。 -->
<ItemDef OID="IT.AE.AESEV"
         Name="AESEV"
         SASFieldName="AESEV"
         DataType="text"
         Length="8">
  <Description>
    <TranslatedText xml:lang="en">Severity/Intensity</TranslatedText>
  </Description>
  <CodeListRef CodeListOID="CL.AESEV"/>
  <def:Origin Type="Collected" Source="Investigator">
    <def:DocumentRef leafID="LF.ACRF">
      <def:PDFPageRef PageRefs="12" Type="PhysicalRef"/>
    </def:DocumentRef>
  </def:Origin>
</ItemDef>

<!-- 类型 2：派生变量（MethodOID 在 ItemRef 上声明，Origin 为 Derived） -->
<ItemDef OID="IT.AE.AESTDY"
         Name="AESTDY"
         SASFieldName="AESTDY"
         DataType="integer"
         Length="8">
  <Description>
    <TranslatedText xml:lang="en">Study Day of Start of Adverse Event</TranslatedText>
  </Description>
  <def:Origin Type="Derived" Source="Sponsor"/>
</ItemDef>

<!-- 本例所有 LBORRES 均由同一供应商采集，来源统一记录在父变量。 -->
<ItemDef OID="IT.LB.LBORRES"
         Name="LBORRES"
         SASFieldName="LBORRES"
         DataType="text"
         Length="40">
  <Description>
    <TranslatedText xml:lang="en">Result or Finding in Original Units</TranslatedText>
  </Description>
  <def:Origin Type="Collected" Source="Vendor"/>
  <def:ValueListRef ValueListOID="VL.LB.LBORRES"/>
</ItemDef>
```

### 3.4 `def:ValueListDef` 与 `def:WhereClauseDef`（双场景示例：Findings 与 SUPP--）

本例假设尿液葡萄糖只采集定性结果。`LBTESTCD=GLUC` 与 `LBSPEC=URINE` 两个条件应同时成立才使用 `CL.QUALRES`。血清、血浆的定量葡萄糖不进入此分支。若尿液也有定量检测，还须按研究实际记录的检测方法或类别进一步区分，并为其他分支另建值级定义。 本例的 HGB 和尿糖均来自同一供应商，故仅在父变量 `IT.LB.LBORRES` 声明 `Collected / Vendor`。若来源不同且能按检项区分，应在值级分别说明。若无法用值列表明确区分，可在变量层给出多个 Origin。所有值级均已声明来源时，父级不再重复声明。见 [Define 2.1 第 83 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83)。

```xml
<!-- 场景 A：用 LBTESTCD 识别检项，定性尿糖分支还须满足 LBSPEC=URINE。 -->
<def:ValueListDef OID="VL.LB.LBORRES">
  <ItemRef ItemOID="IT.LB.LBORRES.HGB" OrderNumber="1" Mandatory="No">
    <def:WhereClauseRef WhereClauseOID="WC.LB.LBTESTCD.HGB"/>
  </ItemRef>
  <ItemRef ItemOID="IT.LB.LBORRES.GLUC.URINE" OrderNumber="2" Mandatory="No">
    <def:WhereClauseRef WhereClauseOID="WC.LB.LBTESTCD.GLUC.URINE"/>
  </ItemRef>
</def:ValueListDef>

<!-- 场景 B：SUPPDM.QVAL 按 QNAM 区分含义、长度与来源 -->
<def:ValueListDef OID="VL.SUPPDM.QVAL">
  <ItemRef ItemOID="IT.SUPPDM.QVAL.RACEOTH" OrderNumber="1" Mandatory="No">
    <def:WhereClauseRef WhereClauseOID="WC.SUPPDM.QNAM.RACEOTH"/>
  </ItemRef>
</def:ValueListDef>

<!-- 对应的 WhereClauseDef 条件定义 -->
<def:WhereClauseDef OID="WC.LB.LBTESTCD.HGB">
  <RangeCheck SoftHard="Soft" def:ItemOID="IT.LB.LBTESTCD" Comparator="EQ">
    <CheckValue>HGB</CheckValue>
  </RangeCheck>
</def:WhereClauseDef>

<def:WhereClauseDef OID="WC.LB.LBTESTCD.GLUC.URINE">
  <RangeCheck SoftHard="Soft" def:ItemOID="IT.LB.LBTESTCD" Comparator="EQ">
    <CheckValue>GLUC</CheckValue>
  </RangeCheck>
  <RangeCheck SoftHard="Soft" def:ItemOID="IT.LB.LBSPEC" Comparator="EQ">
    <CheckValue>URINE</CheckValue>
  </RangeCheck>
</def:WhereClauseDef>

<def:WhereClauseDef OID="WC.SUPPDM.QNAM.RACEOTH">
  <RangeCheck SoftHard="Soft" def:ItemOID="IT.SUPPDM.QNAM" Comparator="EQ">
    <CheckValue>RACEOTH</CheckValue>
  </RangeCheck>
</def:WhereClauseDef>

<!-- 值级 ItemDef 分别描述定量血红蛋白与定性尿糖。 -->
<ItemDef OID="IT.LB.LBORRES.HGB" Name="HGB" DataType="float" Length="8" SignificantDigits="1">
  <Description>
    <TranslatedText xml:lang="en">Hemoglobin</TranslatedText>
  </Description>
</ItemDef>

<ItemDef OID="IT.LB.LBORRES.GLUC.URINE" Name="GLUC_URINE" DataType="text" Length="20">
  <Description>
    <TranslatedText xml:lang="en">Qualitative Urine Glucose</TranslatedText>
  </Description>
  <CodeListRef CodeListOID="CL.QUALRES"/>
</ItemDef>

<ItemDef OID="IT.SUPPDM.QVAL.RACEOTH" Name="RACEOTH" DataType="text" Length="100">
  <Description>
    <TranslatedText xml:lang="en">Race, Other Specify</TranslatedText>
  </Description>
  <def:Origin Type="Collected" Source="Investigator">
    <def:DocumentRef leafID="LF.ACRF">
      <def:PDFPageRef PageRefs="4" Type="PhysicalRef"/>
    </def:DocumentRef>
  </def:Origin>
</ItemDef>
```

### 3.5 `CodeList`（不可扩展标准表、可扩展含自定义值、外部词典）

```xml
<!-- 示例 1：不可扩展 CDISC 标准 CT（Extensible = No，严禁添加 def:ExtendedValue） -->
<CodeList OID="CL.SEX"
          Name="Sex"
          DataType="text"
          def:StandardOID="STD.CT.SDTM">
  <CodeListItem CodedValue="F">
    <Decode><TranslatedText xml:lang="en">Female</TranslatedText></Decode>
    <Alias Context="nci:ExtCodeID" Name="C16576"/>
  </CodeListItem>
  <CodeListItem CodedValue="M">
    <Decode><TranslatedText xml:lang="en">Male</TranslatedText></Decode>
    <Alias Context="nci:ExtCodeID" Name="C20197"/>
  </CodeListItem>
  <Alias Context="nci:ExtCodeID" Name="C66731"/>
</CodeList>

<!-- 示例 2：可扩展 CDISC CT（仅对确属标准 CT 未收录的自定义词条标记 def:ExtendedValue="Yes"；g/L 为 C42576，copies/mL 为 C100900 已收录） -->
<CodeList OID="CL.UNIT"
          Name="Unit"
          DataType="text"
          def:StandardOID="STD.CT.SDTM">
  <CodeListItem CodedValue="g/L">
    <Decode><TranslatedText xml:lang="en">gram per liter</TranslatedText></Decode>
    <Alias Context="nci:ExtCodeID" Name="C42576"/>
  </CodeListItem>
  <CodeListItem CodedValue="copies/mL">
    <Decode><TranslatedText xml:lang="en">copies per milliliter</TranslatedText></Decode>
    <Alias Context="nci:ExtCodeID" Name="C100900"/>
  </CodeListItem>
  <CodeListItem CodedValue="custom_unit" def:ExtendedValue="Yes">
    <Decode><TranslatedText xml:lang="en">sponsor-defined unit example</TranslatedText></Decode>
  </CodeListItem>
  <Alias Context="nci:ExtCodeID" Name="C71620"/>
</CodeList>

<!-- 示例 3：外部词典声明（如 AEDECOD 绑 MedDRA） -->
<CodeList OID="CL.MEDDRA" Name="MedDRA" DataType="text">
  <ExternalCodeList Dictionary="MedDRA" Version="26.0"/>
</CodeList>
```

### 3.6 `MethodDef`、`def:CommentDef` 与外部文档 `def:leaf`

```xml
<MethodDef OID="MT.AE.AESTDY" Name="Algorithm to derive AESTDY" Type="Computation">
  <Description>
    <TranslatedText xml:lang="en">
      Use the calendar date portions of AE.AESTDTC and DM.RFSTDTC. Ignore time of day.
      If either date lacks a year, month or day, leave AESTDY null.
      Otherwise subtract the reference date from the event start date in calendar days.
      Add one to a nonnegative difference. Keep a negative difference unchanged.
    </TranslatedText>
  </Description>
</MethodDef>

<MethodDef OID="MT.AE.AESEQ" Name="Algorithm to derive AESEQ" Type="Computation">
  <Description>
    <TranslatedText xml:lang="en">
      Sequential number uniquely identifying adverse event records within USUBJID,
      assigned starting at 1 after sorting by STUDYID, USUBJID, AEDECOD, AESTDTC, AEENDTC.
    </TranslatedText>
  </Description>
</MethodDef>

<def:CommentDef OID="COM.STD.CT">
  <Description>
    <TranslatedText xml:lang="en">
      CDISC SDTM Controlled Terminology release 2024-09-27 was used for these SDTM datasets.
    </TranslatedText>
  </Description>
</def:CommentDef>

<def:CommentDef OID="COM.AE.AEENDTC">
  <Description>
    <TranslatedText xml:lang="en">
      Expected variable retained in AE with no data recorded in this snapshot; see cSDRG Section 4.1.
    </TranslatedText>
  </Description>
</def:CommentDef>

<def:leaf ID="LF.ACRF" xlink:href="acrf.pdf">
  <def:title>Annotated Case Report Form</def:title>
</def:leaf>
<def:leaf ID="LF.CSDRG" xlink:href="csdrg.pdf">
  <def:title>Clinical Study Data Reviewer's Guide</def:title>
</def:leaf>
```

> [!note] XML 特殊字符转义提醒
> [XML 1.0 第 2.4 节](https://www.w3.org/TR/xml/#syntax) 规定，普通元素文本中的字面量 `<` 和 `&` 分别写作 `&lt;` 和 `&amp;`。普通 `>` 可以原样保留，也可写作 `&gt;`。若文本需要表示 `]]>`，其中的 `>` 必须转义，例如 `]]&gt;`。

### 3.7 数据集（`.xpt`）与 `define.xml` 必须 100% 一致的关键属性

| # | 属性维度 | 数据集侧（`.xpt`） | `define.xml` 侧 | 常见不一致报错 |
|---:|---|---|---|---|
| 1 | 数据集名/文件名 | `ae.xpt` / Dataset `AE` | `ItemGroupDef/@Name` & `def:leaf/@xlink:href` | 核查文件存在性与路径 |
| 2 | 变量名 | XPT Variable Name | `ItemDef/@Name` | 变量未定义 / 多余 |
| 3 | Variable Label | XPT V5 Label（≤40 字节） | `ItemDef/Description/TranslatedText` | `SD1324`（Define 与 XPT 标签不同），另与 IG 人工比对 |
| 4 | 数据类型 | Char / Num | `DataType`（`text`/`integer`/`float`） | **`SD0059`** |
| 5 | 长度 | 核对字符字段的实际编码与容量 | `ItemDef/@Length` | 字符型按预期最大长度及交付编码复核。integer 取最大允许整数宽度，含负号。float 按最大整数部分宽度加最大小数位数确定 Length，并用 SignificantDigits 记录小数位数。见 [Define 2.1 第 29 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=29)、[Define 2.1 第 81 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=81)。 |
| 6 | 列物理顺序 | 数据集列序 | `ItemRef/@OrderNumber` | `SD1079` 查域内变量顺序。另逐列核对 Define 与 XPT |
| 7 | 主键 / 排序键 | 物理排序键 | `ItemRef/@KeySequence` | Key 重复 / 未按 Key 排序 |
| 8 | 受控术语 | 实际取值（Submission Value） | `CodeListRef` + `CodeList` | **`CT2001` / `CT2002` / `DD0024`** |
| 9 | 数据来源 | 采集/派生/外部转移 | `def:Origin`（`@Type` + `@Source`） | 来源与 aCRF/方法矛盾 |
| 10 | 派生逻辑 | 实际派生规则 | `MethodDef` | 审阅不可复现 |

---

## 4. Pinnacle 21（SDTMIG 3.4）校验配置与高频规则核查表

**全库复验**　先把同一批 XPT 和 define.xml 一起做 SDTM 校验，另以 Define-XML 2.1 配置校验元数据。对使用 CRF 采集的字段，从 `def:Origin` 下的 `def:DocumentRef` 追到 `def:AnnotatedCRF` 引用的同一 leaf，再核对 `def:PDFPageRef` 的实际页码和目标变量。实验室直传结果不应为了消警伪造表单页。若使用外部术语，须区分 Define 中声明词典版本与验证器实际加载授权词典两件事。



### 从 XPT 复验 Define-XML 2.1

1. 先列出本批次实际提交的物理文件。每个文件对应一个 ItemGroupDef 和相对路径 leaf。拆分的 QS 各文件共用 DOMAIN，分别列出文件、Alias 和相同的变量属性。按实际 XPT 核对变量顺序、标签、存储类型与字符长度。
2. 用数据验证 KeySequence 的唯一性。TI 有多版时纳入 TIVERS，FT 有重复测量时纳入 FTREPNUM，并按实际量表区分 FTCAT。仅照搬域概览的键会触发 SD1152。试验设计与参考数据集在 IsReferenceData 为 Yes 时，Repeating 填 No。
3. SD1149 表示已提交的预期列在该批样本中全空。先检查遗漏的映射或计算。确实无数据时，保留适用的预期列，在 ItemRef 声明 `def:HasNoData="Yes"`，并由 ItemDef 的 `def:CommentOID` 说明原因。该注释不能代替真实数据。
4. 按变量允许值建立代码表子集。只允许 Y 的标志与允许 Y/N 的变量分开，开始和结束参照点的 STENRF 子集也分别核对。TSVAL 按 TSPARMCD、SUPP 的 QVAL 按 QNAM 提供值级定义。值级来源不同，避免再声明一个冲突的统一来源。
5. 先用目标版本 XSD 检查结构，再运行 P21 的 Define-XML 检查和同时指定 XPT、define.xml 的 SDTM 检查。核对 Validation Summary 确认读入指定文件。未提供真实 aCRF 或授权字典时，应明确披露缺口，不建立指向不存在文件的链接。

**判读范围**　SD1077 是目标监管配置对 EPOCH 的提示。先核对域是否允许该时间变量、记录是否属于研究期，以及 SE 的实际开始、结束和边界。能确认时写入并在 Define 中声明。对研究前记录或不能区分阶段的部分日期，不得给整域赋同一常量。仅测试部分域时，缺配套域的全局提示应与完整研究的漏交区分记录。

### 4.1 校验引擎配置要点（SDTMIG v3.4）

1. **Standard / IG**：选择 **SDTM-IG 3.4**（切勿误选 3.3）。
2. **Engine / Profile**：按申报机构选择 **FDA / PMDA / NMPA** 对应引擎版本（不同引擎严重级别可能存在 Error / Warning 差异）。
3. **CDISC CT 版本**　核对项目锁定日期、`define.xml` 中 CT 的 `Version`、cSDRG 和校验配置。TS 中仅核对确实存在且含义相同的参数。
4. **Define.xml**：传入 **Define-XML 2.1** 文件，同步开启 Define 一致性检查。
5. **外部词典**：在 P21 中挂载项目锁定的 **MedDRA / WHODrug / SNOMED / LOINC** 词典文件，否则词典校验会被跳过或报提示。
6. **v3.4 专属变化**：确认规则集支持 **`GF` / `CP` / `BE` / `BS` / `RELSPEC`** 新增域；**退役的 `MO`** 不再按现役域提交（参见 [[10_版本差异_v3.3与v3.4]]）。

### 4.2 高频规则核查对照表（真错必改 vs 已知 IG-CT 冲突可解释）

> [!note] 规则号版本提示
> 本表编号依据 Pinnacle 21 Community 的 FDA 2508.1 配置。规则号来自验证器。项目核查另列，具体级别与适用性以锁定配置及实际输出为准。

| 规则 ID | 典型级别 | 规则核心含义（English Summary） | 判定性质 | 排查与修法 / cSDRG 处理指引 |
|---|---|---|---|---|
| **`CT2001`** | Warning | `<Var> value not found in '<CL>' non-extensible codelist` | **多为真错必改**；极少数**已知 IG-CT 冲突可解释** | 查拼写、大小写、首尾空格、是否误存 Decode/中文，修正为官方 Submission Value。仅当确认属锁定版 CT 尚未收录 IG 3.4 新增术语或官方已知 IG-CT 同步冲突时，保留并在 cSDRG 引用官方依据解释 |
| **`CT2002`** | Warning | `<Var> value not found in '<CL>' extensible codelist` | **先修后判；合理扩展可解释** | 优先映射至官方 CT 标准词条。若确属研究特殊单位/方式/分类且 CT 无对应词，加入 Define `CodeList` 并标记 **`def:ExtendedValue="Yes"`**，在 cSDRG 列明清单与理由 |
| **`SD0059`** | Error / Warning | `Variable DataType in define.xml must match variable Type in dataset` | **真错必改** | 核对 SAS `Char/Num` 与 Define `text`/`integer`/`float` 是否一一对应；修改映射程序或重新生成 Define |
| `SD1324` | 依配置 | Define.xml/dataset variable label mismatch | 核对元数据 | 比较 Define 与 XPT 的变量标签，按批准的定义统一。两处一致后仍须另与 IG 标准标签核对。 |
| **`SD0065`** | Warning | `USUBJID/VISIT/VISITNUM values do not match SV domain data` | **多为真错必改；日志/非计划场景可解释** | 核对观测域与 `SV` 的 `VISITNUM`/`VISIT` 命名及编码是否错位、是否漏写已发生访视。对于非计划远程/补测/电话追踪或日志类记录未纳入 `SV` 的项目约定，须在 cSDRG 清晰解释原因 |
| **`SD0083`** | Error | `Duplicate USUBJID in Demographics (DM)` | **真错必改（红线）** | `DM` 严守受试者级 **1 行/人** 结构。立刻排查原始数据重复录入或 `merge` 笛卡尔积发散，绝不允许带此 Error 提交 |
| **`SD1079`** | Warning | `Variable is in wrong order within domain` | **真错必改** | 检查是否把 `EPOCH` 或 `Perm` 变量直接拼在了数据集末尾。三大通用观察类按 **Identifiers → Topic → Qualifier → Timing** 及角色内模型顺序排列，其他域查对应规范表。同步更新 Define（见 [[04_变量角色与Core属性]]） |
| **`SD1113`** | Error / Warning | `Missing Trial Elements (TE) dataset` | **真错必改** | 核对试验设计与接收方要求。应交而漏交时补建 `TE` 并与 `SE`/`TA` 核对 `ETCD`/`ELEMENT` |
| 项目核查 | 依接收方要求 | Applicability of INDIC | 查提交要求 | 依据 IG 第 418 页 TS 假设 2 和接收方规则判断是否须提交 `INDIC`。需要提交但不适用时核对 `TSVALNF` 的使用条件。 |
| **`DD0001`** | Error | `Define-XML schema/structure validation error` | **真错必改（红线）** | XML 非良构或违反 Define-XML 2.1 XSD（常见：普通文本中未转义的字面量 `<` 或 `&`、标签未闭合、属性拼错、混入未声明 `nciodm:` 前缀、`def:leaf` 放错层级）。用 XML 编辑器按 XSD 验证修复后重跑 |
| **`DD0024`** | Warning / Error | `Invalid Term in codelist '<Codelist Name>'` | **真错必改；偶见 IG-CT 限制冲突可解释** | 最常见：给 `DM.DTHFL`、`--BLFL`、`--PRESP` 等只允许 **`Y` 或空**的变量绑定了完整 `(NY)` 码表（含 `N`/`U`/`NA`）。应为该变量建立子集 Codelist（仅保留 `Y`）。若属 IG 与 P21 规则库对某枚举存在版本差，可在 cSDRG 说明 |
| 结构与引用检查（编号以目标规则库为准） | Error / Warning | `Define-XML consistency / element occurrence mismatch` | **真错必改** | Define 元素出现次数/必需属性/交叉引用不一致（如 `ItemRef` 指向不存在的 `ItemOID`、重复 `OrderNumber`、缺失必需属性）。定位具体报错行，回到 Spec 修正并**重新生成** Define |

> [!important] 区分“真错”与“可解释”的三步判定法
> 1. **是否有重复记录、元数据不符、结构错误或应交数据集缺失？** 分别核对 `SD0083`、`SD0059`、`DD0001`、`SD1113`，确认后修正。
> 2. **是否属于标准格式/顺序疏漏？**（如 `SD1079`、普通大小写/空格导致的 `CT2001`、给 `--BLFL` 绑全量 `(NY)` 导致的 `DD0024`）→ **应当修复**，不要图省事堆进 cSDRG。
> 3. **是否已穷尽标准映射，仍因业务现实、试验设计约定或官方 IG/CT/P21 已知滞后产生？**（如合理自定义词条 `CT2002`、已知 IG-CT 同步冲突、特殊日志访视 `SD0065`）→ **写入 cSDRG 并同步留痕 Define `CommentDef`**。

---

## 5. cSDRG 标准英文说明话术模板

在 PHUSE cSDRG 模板中，验证问题汇总通常位于 **Section 4.1（Summary of Data Conformance Issues）**，标准与词典版本位于 **Section 2 / 3（Study Data Standards and Dictionary Inventory）**。以下英文模板可直接按项目实际替换 `<...>` 占位符使用。

### 5.1 标准与词典版本声明（Section 2 / 3）

> 在 cSDRG 中说明 SDTMIG 3.4、SDTM 2.0、Define-XML 2.1、锁定 CT 与外部词典版本，分别核对 Define 中的 IG、CT 声明和 TS 中适用的参数。

```text
The SDTM datasets for Study <STUDYID> were prepared in accordance with CDISC SDTMIG v3.4
(based on SDTM Model v2.0) and documented using Define-XML v2.1. Controlled terminology
checks were performed against CDISC SDTM Controlled Terminology release <YYYY-MM-DD>.
External dictionaries used for coding include MedDRA version <XX.X> (for AE and MH terms)
and WHODrug Global version <YYYY MMM> (for CM terms). All datasets were validated using
Pinnacle 21 <Community/Enterprise> version <X.X.X> with the <FDA/PMDA/NMPA> validation
engine and SDTMIG 3.4 ruleset.
```

### 5.2 `CT2002`：可扩展 Codelist 的申办方自定义扩展词条

> 适用场景：确认无法映射到标准 CT，且已在 `define.xml` 中以 `def:ExtendedValue="Yes"` 显式声明。

```text
Rule CT2002 (<Dataset>.<Variable>):
The value(s) "<EXTENDED_VALUE(S)>" are not part of the standard extensible CDISC codelist
"<CODELIST_NAME>" (<NCI_C_CODE>, CT release <YYYY-MM-DD>). No exact equivalent term existed
in the locked Controlled Terminology release. Therefore, sponsor-defined extended term(s)
were retained to preserve the scientific accuracy of the collected data. These term(s) are
properly documented in define.xml with def:ExtendedValue="Yes". This finding has no impact
on data integrity or regulatory review.
```

### 5.3 `CT2001` / 已知 IG-CT 同步冲突或规则误报说明

> 适用场景：经核实确属 SDTMIG v3.4 与锁定 CT 发布日期之间存在已知差异/尚未同步，而非数据错误。

```text
Rule CT2001 (<Dataset>.<Variable>):
The value "<TERM>" triggered a non-extensible codelist finding against CDISC CT release
<YYYY-MM-DD> for codelist "<CODELIST_NAME>" (<NCI_C_CODE>). Per SDTMIG v3.4 (<Section/Table>)
and CDISC guidance, "<TERM>" is the intended standard representation; however, a known
alignment lag/conflict exists between SDTMIG v3.4 and the locked CT release (or validator
metadata table). No data modification was performed to avoid deviating from the IG
specification. This discrepancy does not affect interpretability or analysis results.
```

### 5.4 `SD0065`：非计划访视 / 日志类事件与 `SV` 不匹配说明

> 适用场景：部分补测、电话随访或非访视关联记录（如未产生正式临床访视）不在 `SV` 中。

```text
Rule SD0065 (<Dataset>):
Specific combinations of USUBJID, VISITNUM, and VISIT in <Dataset> do not have a matching
record in the SV domain because these records represent <unscheduled telephone contacts /
central laboratory re-tests / ongoing log-based assessments> for which no physical study
visit occurred. Scheduled visits are fully reconciled across SV and all observation domains.
This expected structural difference does not impact review or traceability.
```

### 5.5 `SD1324` 标签差异核查与 Exp 全空说明

> `SD1324` 提示 Define 与 XPT 的标签不一致。先修正并重新核对。与 IG 标签有差异时另查依据。下方第一段用于记录修复结果，第二段仅用于确未采集的 Exp 列。

```text
Rule SD1324 (<Dataset>.<Variable>)
The label in <Dataset> was "<XPT_LABEL>".
The corresponding label in define.xml was "<DEFINE_LABEL>".
Both now use the approved label "<FINAL_LABEL>".
The updated dataset and define.xml were checked together.

Expected Variable with No Data (<Dataset>.<Variable>):
Per SDTMIG v3.4, <Variable> is classified as an Expected variable and is therefore retained
as an empty column in <Dataset>. This data element was not collected per the study protocol
(or had no applicable observations in this study cohort). It is flagged with
def:HasNoData="Yes" in define.xml with an explanatory CommentDef.
```

---

## 6. `MethodDef` 派生方法书写范例与要求

高质量 `MethodDef` 需做到“人和程序读完都能复现”：

| 变量 | `MethodDef` 标准英文写法示范 |
|---|---|
| `AE.AESTDY` | Use the calendar dates of AE.AESTDTC and DM.RFSTDTC, ignoring time of day. If either date lacks a year, month or day, leave AESTDY null. Otherwise subtract the reference date from the event start date in calendar days. Add one to a nonnegative difference. Keep a negative difference unchanged. |
| `AE.EPOCH` | `Assigned by comparing AE.AESTDTC against subject element intervals in SE (SESTDTC/SEENDTC). Pre-study events prior to screening start have EPOCH left null. No date imputation is performed; ambiguous partial dates remain null.` |
| `DM.RFXSTDTC` | Identify actual exposures to any study treatment, including administered placebo with EXDOSE equal to zero. Exclude missed and unadministered doses. Use EX.EXSTDTC for the earliest actual exposure. Leave RFXSTDTC null if no study treatment was received. Investigate incomplete dates before determining the first exposure. |

**边界核对**　同日 08:00 发生事件、09:30 为研究参考起点，`AESTDY` 仍为 1。参考日只有年月时不推算研究日。第 1 日实际服用安慰剂、第 8 日首次服用活性药，`RFXSTDTC` 取第 1 日实际给药时间。不能靠剂量大于零筛选，也不依赖 EX 通常不用的 `--OCCUR`。参见 IG 第 41–42、63、105–107 页。

四条硬要求：
1. **写明源变量全称**：用 `域.变量`（如 `DM.RFSTDTC`、`EX.EXSTDTC`），不要只写含糊的“首剂日期”。
2. **写明边界与缺失处理**：部分日期、空值、跨期、等于边界（`>=` vs `>`）必须明确。
3. **XML 文本转义**　在普通元素文本中，`<=` 写成 `&lt;=`，字面量 `&` 写成 `&amp;`。`>=` 和 `&gt;=` 都可以表示大于或等于。
4. **与实际派生规则一致**：QC 比对不仅比对值，还要抽查 `MethodDef` 与实际算法是否一致。

---

## 7. 提交包最终 QC Checklist

### A. 数据集（`*.xpt`）层
- [ ] 所有 `Req` 变量存在且 **100% 非空**；所有 `Exp` 变量有列（全空已在 Define 标 `def:HasNoData="Yes"` + 注释）。
- [ ] `Perm` 变量严格遵守“收集了就建列（哪怕全空），没收集就不建列”（Section 4.1.5）。
- [ ] 三大通用观察类按 **Identifiers → Topic → Qualifier → Timing** 和角色内模型顺序排列。核查 `SD1079`，另确认各域实际列序与 Define 一致。
- [ ] 所有 CT 值均存 `Submission Value`，无首尾空格、无大小写混用。
- [ ] 日期时间均为合法 ISO 8601，部分日期未擅自补全；`--DY` 无 Day 0 且部分日期为空。
- [ ] `DM` 无重复 `USUBJID`（无 `SD0083`）；跨域 `USUBJID` 一致；`--SEQ` 唯一且按 Key 排序。
- [ ] `SUPP--` / `RELREC` / `POOLDEF` / `RELSPEC` 关联键有效且指向真实记录。
- [ ] 核对适用的试验设计域是否齐全。按接收方要求确认 `TS` 中 `SDTIGVER=3.4`、`SDTMVER=2.0`、`INDIC` 的适用性与取值（CT 与外部词典版本以 `define.xml` 与 `cSDRG` 为主声明位置）。
- [ ] 未误交已退役域 **`MO`**（v3.4 基准）。

### B. `define.xml`（2.1）与 `define.pdf` 层
- [ ] 通过 Define-XML 2.1 官方 XSD Schema 校验（**`DD0001` = 0**）。
- [ ] `def:Standards` 中声明所用 IG 和 CT，数据集及代码表按适用性引用 `def:StandardOID`。SDTM 2.0 基础模型另在描述中交代。
- [ ] 按 [Define 2.1 第 31 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=31)、[Define 2.1 第 83 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=83) 复核 SDTM 的来源类型和来源方。Predecessor 不填 Source，其他适用类型按要求填。Collected 且来源为 Investigator 或 Subject 时，用 DocumentRef 关联 aCRF，复核 leafID 和相应页码。
- [ ] 逐列检查 Findings 结果、`SUPP--.QVAL`、`TS.TSVAL` 等是否需要按条件区分类型、单位、术语、来源或方法。必要时用 `def:ValueListDef` 与 `def:WhereClauseDef` 描述。采集与派生值混在同一列时，按条件在值级说明来源。见 [Define 2.1 第 44 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/Define-XML_v2.1.pdf#page=44) 至第 45 页、[IG 3.4 第 26 页](../../SDTMIG_v3.4_来源文件/CDISC_登录下载/SDTMIG_v3.4-FINAL_2022-07-21.pdf#page=26)。
- [ ] `CodeList` 准确挂 `<Alias Context="nci:ExtCodeID"/>`；仅在可扩展码表的自定义词条上标 `def:ExtendedValue="Yes"`；标志类变量（如 `DTHFL`/`--BLFL`）使用仅含 `Y` 的子集码表（无 `DD0024`）。
- [ ] 核对 XPT 的变量名、标签、类型、容量和物理顺序。按实际自然键检查 `KeySequence`，核对 `OrderNumber` 与最终列序。
- [ ] `define.pdf` 由最终版 `define.xml` 导出，可正常打开且样式链接无断链。

### C. P21 校验与文档闭环层
- [ ] P21 选定 **SDTM-IG 3.4**、正确 CT 日期与目标监管引擎，并加载对应外部词典。
- [ ] 所有 **真错 Error / Warning 已清零**（重点：`SD0083`/`SD0059`/`DD0001`/`SD1113` = 0）。
- [ ] 所有遗留 Warning / 已知冲突 Notice 均在 **cSDRG** 中按“规则 ID + 受影响域/变量 + 原因 + 影响评估”逐条解释。
- [ ] `ts.xpt`、`define.xml`、`acrf.pdf`、`csdrg.pdf` 四处版本声明、文件命名与交叉引用 **100% 统一**。

---

## 8. 自测题（点击展开答案）

> [!question]- 题 1：Define-XML 2.1 中如何声明 `SDTMIG 3.4`、`SDTM 2.0` 和锁定版 CT？与 2.0 有什么本质区别？
> 2.0 在 `MetaDataVersion` 上声明标准。2.1 用 `def:Standards` 分别列出 `Name="SDTMIG" Version="3.4" Type="IG"` 和 `Name="CDISC/NCI" PublishingSet="SDTM" Type="CT"`，CT 的 Version 为锁定发布日期。基础模型 SDTM 2.0 在描述中交代。

> [!question]- 题 2：在 Define-XML 2.1 中，原 2.0 的 `Origin Type="CRF"` 和 `Origin Type="eDT"` 应该怎么改写？
> 2.1 将 `def:Origin` 拆分为 **`@Type`**（如何产生）和 **`@Source`**（谁/何系统提供）。原 `CRF` 改写为 `Type="Collected"` 搭配 `Source="Investigator"`（或患者自报 `Source="Subject"`）并挂 `def:DocumentRef` 指向 aCRF 页码；原 `eDT`（如中心实验室）改写为 `Type="Collected"` 搭配 `Source="Vendor"`。

> [!question]- 题 3：`def:ExtendedValue="Yes"` 什么时候才能用？能不能在 `SEX` 码表上用？
> 仅能用在 **`Extensible = Yes` 的 CDISC 可扩展码表**中标记申办方新增的自定义词条（同时建议在 cSDRG 解释 `CT2002`）。**绝对不能**用在 `SEX` 这类 `Extensible = No` 的不可扩展码表上。

> [!question]- 题 4：为什么正式提交的 Define-XML 2.1 中挂载 NCI C-Code 推荐使用 `<Alias Context="nci:ExtCodeID"/>` 而不是随手写未声明的 `nciodm:` 属性？
> 因为 `<Alias Context="nci:ExtCodeID" Name="Cxxxxx"/>` 是 CDISC Define-XML 2.1 官方 Schema 与 P21 校验引擎标准读取的结构；未声明命名空间或非标准位置混入 `nciodm:CodeListOID` 会直接引发 **`DD0001`** XML Schema 结构错误。

> [!question]- 题 5：某 `DM.DTHFL` 变量只允许填 `Y` 或空，但 P21 报了 `DD0024`（`Invalid Term in codelist`），最可能的原因和正确修法是什么？
> 最可能原因是在 Define-XML 中直接给 `DTHFL` 绑定了完整的 `(NY)` 码表（含 `N`/`U`/`NA`），违反了 IG 对该变量仅允许 `Y` 或空的子集约束。正确修法是为该变量建立**仅包含 `Y` 的子集 Codelist**（例如 `CL.NY.Y`），重新生成 Define 并复验。

> [!question]- 题 6：在 P21 报告中同时出现 `SD0083`、`SD1079` 和 `CT2002`，哪些是“真错必改”，哪个可能“可解释”？
> **`SD0083`**（`DM` 重复 `USUBJID`）与 **`SD1079`**（变量列序错误）属于**真错必改**；**`CT2002`**（可扩展 Codelist 出现标准外值）应先尝试映射回标准 CT，若确无对应标准词条且已合理添加 `def:ExtendedValue="Yes"`，则**可在 cSDRG 解释保留**。

> [!question]- 题 7：如果 `AE.AEENDTC`（Expected）在当前研究快照中全列为空，Define-XML 2.1 应做哪三项处理？
> ① 数据集中**必须保留该空列**；② 在 `ItemGroupDef/ItemRef` 上标记 **`def:HasNoData="Yes"`**；③ 在对应 **`ItemDef`** 上挂载 **`def:CommentOID`** 指向解释原因的 `def:CommentDef`（并在 cSDRG 同步呼应说明）。

> [!question]- 题 8：cSDRG 与 Define-XML 中的 `CommentDef` 是替代关系还是互补关系？写出一条好 `MethodDef` 的关键三要素是什么？
> 两者是**互补关系**：`define.xml`（`CommentDef`）服务于机器可读与单变量/单数据集精确锚定，`cSDRG` 面向监管审阅者提供整体合规摘要、版本清单与跨表差异说明。高质量 `MethodDef` 需写清三要素：**① 引用的源变量全称（`域.变量`）；② 精确计算/判定逻辑与边界条件；③ 缺失值与部分日期的处理规则。**

---

## 相关笔记

- [[00_SDTM教程总索引]]
- [[02_IG_Model_CT_DefineXML的关系]]
- [[04_变量角色与Core属性]]
- [[07_受控术语与编码]]
- [[08_关系结构总览_SUPP_RELREC_POOLDEF]]
- [[10_版本差异_v3.3与v3.4]]
