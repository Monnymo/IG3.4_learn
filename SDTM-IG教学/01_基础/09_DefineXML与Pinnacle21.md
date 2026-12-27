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

> [!summary] 一句话与手册定位（Define-XML 2.1 × SDTMIG v3.4 × SDTM v2.0）
> - **数据集是事实，Define-XML 是事实的机器可读说明书，Pinnacle 21（P21）核验“事实、标准、说明书”三方一致性，cSDRG 解释无法清零的合理差异。**
> - 本篇为**「编写 Spec → 生成 Define-XML 2.1 → P21 校验（SDTMIG 3.4）→ 撰写 cSDRG」完整闭环实战手册**，涵盖 Define-XML 2.1 相比 2.0 的关键升级、完整合法 XML 示例片段、P21 高频规则核查对照表、英文 cSDRG 标准说明话术模板、提交包最终 QC Checklist 及 8 道自测题。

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
> 2. **Define 必须由工具从 Spec 自动生成，严禁纯手改**：手改极易遗漏 `OrderNumber`、`Length`、`KeySequence` 或 `WhereClauseDef` 引用，引发连环 `DD` 校验错误。
> 3. **P21 要“逐域增量跑”，不要等到锁库前一天**：每完成一批域就跑一次 P21，早期发现 `SD0059`、`SD1079`、`CT2001` 的修复成本最低。

### 1.2 提交包元数据交付件矩阵

| 文件 | 作用 | 核心对齐对象 | 责任方 |
|---|---|---|---|
| `*.xpt` | 遵循 SAS Transport v5（XPT）的 SDTM 数据集 | IG 3.4 / Model 2.0 / 锁定 CT | 编程 / 独立 QC |
| `define.xml` | 机器可读元数据说明书（Define-XML 2.1） | `*.xpt` 物理结构、aCRF、CT、TS | 编程 / 标准团队 |
| `define.pdf`（推荐） | `define.xml` 的可读 PDF 样式渲染版 | 与 `define.xml` 完全同源导出 | 工具自动生成 |
| `acrf.pdf` | 注释版 CRF（标注每个采集字段去向及域/变量） | `Origin/@Type="Collected"` 的页码引用 | 数据管理 / 编程 |
| `csdrg.pdf` | 临床研究数据审阅者指南（Clinical Study Data Reviewer's Guide） | P21 遗留差异、CT/词典版本、特殊约定 | 统计 / 编程 |
| `ts.xpt` | 试验摘要数据集（含 `SDTIGVER`、`SDTMVER`、CT 版本、`INDIC`） | 与 `define.xml` `<def:Standards>` 及 cSDRG 一致 | 统计 / 编程 |

> 监管审阅者通常先读 **cSDRG + `define.xml`**，再下钻查验 `*.xpt`。说明书与实物不符，或版本声明互相打架，是最先被退回或发问的问题。

---

## 2. Define-XML 2.1 相比 2.0 的关键升级

SDTMIG v3.4（对应 SDTM v2.0）项目推荐且默认配套 **Define-XML 2.1**（命名空间 `xmlns:def="http://www.cdisc.org/ns/def/v2.1"`）。相比 Define-XML 2.0，2.1 带来了结构级与语义级升级：

| 升级维度 | Define-XML 2.0（旧） | Define-XML 2.1（当前基准） | 实战影响与注意点 |
|---|---|---|---|
| **标准声明（`def:Standards`）** | 仅在 `MetaDataVersion` 上写 `@def:StandardName` 与 `@def:StandardVersion`，整个文件只能声明一套标准 | 新增 **`<def:Standards>`** 容器与多个 **`<def:Standard>`** 子元素（区分 `Type="IG"` 与 `Type="CT"`，CT 可带 `PublishingSet="SDTM"`）；在 `ItemGroupDef` / `CodeList` 上用 **`def:StandardOID`** 精确关联 | SDTMIG 3.4 项目可同时精确声明 **`SDTMIG 3.4`**、**`SDTM 2.0`** 与**具体发布日期的 CDISC CT**，支持混合标准（如多域或定制域） |
| **来源拆分（`def:Origin`）** | 仅用单一 `@Type`（如 `CRF`、`eDT`、`Derived`、`Assigned`、`Protocol`、`Predecessor`） | 拆分为 **`@Type`**（如何产生）+ **`@Source`**（谁/何系统提供）；2.0 的 `CRF`/`eDT` 统一升级为 **`Type="Collected"`** 搭配 `@Source` | 按 Define-XML v2.1 §4.3.2.1，SDTM 中 `Collected`/`Derived`/`Assigned`/`Protocol` 的 **`Source` 均为必填**（唯独 `Predecessor` 不填 `Source`）；混合来源仍须在 **VLM** 中拆分（见 [[04_变量角色与Core属性]]） |
| **无数据与非标准标记** | 空数据集或预期但无数据的变量无原生布尔标记，仅靠文字注释 | 新增 **`def:HasNoData="Yes"`**（可用在 `ItemGroupDef` 与 `ItemRef`）和 **`def:IsNonStandard="Yes"`**（标注自定义域/非标准变量） | 对收集了但全空的 `Exp`/`Perm` 变量或空表，配合 `def:CommentOID` 显式告知审阅者 |
| **注释系统（`def:CommentDef`）** | 已有 `def:CommentDef` / `def:CommentOID` | 扩展挂载范围，可直接挂载到 `def:Standard`、`def:WhereClauseDef`、`ItemGroupDef`、`ItemRef`、`ItemDef`、`CodeList` | 解释 `Exp` 空列原因、CT 扩展/冲突背景、特殊衍生规则 |
| **值级元数据（VLM）** | `def:ValueListDef` + `def:WhereClauseDef` | 延续并强化支持 `def:HasNoData`、`def:Origin` 的 `Type`/`Source` 细粒度声明；`WhereClauseDef` 支持 `EQ`、`IN`、`NE`、`LT`/`GT` 等比较器 | Findings 域（`--ORRES`/`--STRESC`/`--STRESN`/`--STRESU`）、`SUPP--.QVAL`、`TS.TSVAL` 及混合 Origin 变量必写 |
| **派生方法（`MethodDef`）** | `MethodDef` + `Description` + `FormalExpression` | 与 2.0 结构一致，继续在 `ItemRef/@MethodOID` 引用；推荐写清 `Type="Computation"` 及精确逻辑与缺失值规则 | 须与 SAS 实际算法 100% 一致 |
| **代码表（`CodeList`）** | 使用 `<Alias Context="nci:ExtCodeID" Name="..."/>`、`def:ExtendedValue="Yes"` | 新增 **`CodeList/@def:StandardOID`** 绑定具体 CT 标准版本；继续用 **`<Alias Context="nci:ExtCodeID"/>`** 关联 NCI C-Code、用 **`def:ExtendedValue="Yes"`** 标记可扩展词表中的申办方新增词条 | 不可扩展（`Extensible=No`）码表**严禁**出现 `def:ExtendedValue="Yes"`；见下文 2.2 的 `nciodm:CodeListOID` 兼容说明 |
| **文件位置（`def:leaf`）** | `def:leaf` + `def:title` | 维持 `def:leaf`（`ID="LF.AE"`，`xlink:href="ae.xpt"`）与 `ItemGroupDef/@def:ArchiveLocationID` 关联 | 文件名须全小写且与实际 `.xpt` 大小写一致 |

### 2.1 `def:Origin` 在 Define-XML 2.1 中的 `Type` × `Source` 组合速查

| `def:Origin/@Type` | `def:Origin/@Source` 要求（§4.3.2.1） | 典型 SDTM 场景 | 是否挂 aCRF `DocumentRef`？ |
|---|---|---|---|
| **`Collected`** | **必填**：`Subject` / `Investigator` / `Vendor` | `AETERM`（`Investigator`）、ePRO `QSORRES`（`Subject`）、中心实验室 `LBORRES`（`Vendor`） | 仅源自 CRF/ePRO 表单页时必挂 `def:DocumentRef` + `def:PDFPageRef`；`Vendor` 电子传输**不一律要求** aCRF 页码 |
| **`Derived`** | **必填**：`Sponsor` 或 `Vendor` | `AESTDY`、`AGE`、`LBSTRESN`、`DM.RFXSTDTC`、`--LOBXFL` | 否（改在 `ItemRef/@MethodOID` 挂 `MethodDef`） |
| **`Assigned`** | **必填**：`Sponsor` 或 `Vendor` | `DOMAIN`、`LBTESTCD`、`SUPP--.QNAM`、受控映射常量 | 否（必要时挂 `MethodDef` 或 `CommentDef`） |
| **`Protocol`** | **必填**：`Sponsor` | `TA.ARM`、`TI.IETEST`、`TS` 方案参数 | 否 |
| **`Predecessor`** | **不填 `@Source`**（唯一例外） | ADaM 直接从 SDTM 继承的变量（SDTM 极少用） | 否 |

> [!note] 关于 `Not Available` 与 XSD 语法层差异
> - 按 Define-XML v2.1 §4.3.2.1 SDTM 组合规则，**`Not Available` 不适用于标准 SDTM 数据集**；研究未收集但需保留的 `Exp` 空列（或已收集但全空的 `Perm` 列）应在 `ItemRef` 标记 `def:HasNoData="Yes"`，并在对应 `ItemDef` 挂 `def:CommentOID` 指向 `CommentDef` 说明原因。
> - 在 XML Schema（XSD）语法层，`@Source` 属性本身为 optional；切勿把“违反 §4.3.2.1 组合规则”等同于“缺 `@Source` 必然报 XML 语法错（`DD0001`）”。

> [!warning] `def:Origin` 必须对齐全列语义
> 如果某列同时包含采集值与派生值（例如 `QS.QSSTRESN` 中单题为 `Collected`、总分为 `Derived`），**严禁**只在数据集级笼统写一个 `Derived`，必须在 **`def:ValueListDef`** 中按 `WhereClauseDef` 拆分声明各自 `def:Origin`。

### 2.2 关于 `<Alias Context="nci:ExtCodeID">` 与 `nciodm:CodeListOID`

- **Define-XML 2.1 官方标准写法**：通过 `<Alias Context="nci:ExtCodeID" Name="C66769"/>` 在 `<CodeList>` 和 `<CodeListItem>` 上挂载 NCI EVS Concept Code（P21 官方验证引擎默认读取此字段）。
- **与 `nciodm:CodeListOID` 的区别与兼容说明**：部分外部术语导入工具或基于 NCI EVS ODM 扩展（命名空间 `xmlns:nciodm="http://ncicb.nci.nih.gov/xml/odm/EVS/CDISC"`）的系统会使用 `nciodm:CodeListOID` 或 `nciodm:ExtCodeID` 标识 NCI 代码表 ID。**正式提交给 FDA / PMDA / NMPA 的 `define.xml` 应严格遵循 CDISC Define-XML 2.1 Schema**（使用 `def:` 命名空间 + `<Alias Context="nci:ExtCodeID"/>` + `def:ExtendedValue="Yes"`），切勿在无 Schema 声明的情况下混写自定义 `nciodm:` 属性，否则会触发 `DD0001` Schema 校验错误。

---

## 3. Define-XML 2.1 完整可参考 XML 示例片段

> 以下片段遵循 Define-XML 2.1 官方命名空间与结构，可直接对照检查工具生成的 `define.xml`。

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
        <def:Standard OID="STD.SDTM.2.0"
                      Name="SDTM"
                      Type="IG"
                      Status="Final"
                      Version="2.0"
                      def:CommentOID="COM.STD.SDTM20"/>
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

> **提示**：`<def:Standard>` 中的 `CT Version` 应填写项目**实际锁定**的发布日期（如 `YYYY-MM-DD`），并与 `cSDRG` 及 P21 校验配置完全一致（CDISC `C66738` 无 9 字符 `SDTMCTVER`，若内部 SOP 要求写入 `ts.xpt` 须采用 ≤8 字符合规扩展代码）。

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
  <def:Class Name="EVENTS"/>
  <ItemRef ItemOID="IT.AE.STUDYID" OrderNumber="1" Mandatory="Yes" KeySequence="1"/>
  <ItemRef ItemOID="IT.AE.DOMAIN"  OrderNumber="2" Mandatory="Yes"/>
  <ItemRef ItemOID="IT.AE.USUBJID" OrderNumber="3" Mandatory="Yes" KeySequence="2"/>
  <ItemRef ItemOID="IT.AE.AESEQ"   OrderNumber="4" Mandatory="Yes" KeySequence="3"
           MethodOID="MT.AE.AESEQ"/>
  <ItemRef ItemOID="IT.AE.AETERM"  OrderNumber="5" Mandatory="Yes"/>
  <ItemRef ItemOID="IT.AE.AEDECOD" OrderNumber="6" Mandatory="Yes"/>
  <ItemRef ItemOID="IT.AE.AESEV"   OrderNumber="7" Mandatory="No"/>
  <ItemRef ItemOID="IT.AE.AEENDTC" OrderNumber="8" Mandatory="No"
           def:HasNoData="Yes"/>
  <ItemRef ItemOID="IT.AE.AESTDY"  OrderNumber="9" Mandatory="No"
           MethodOID="MT.AE.AESTDY"/>
  <!-- 物理文件映射：<def:leaf> 可位于 <ItemGroupDef> 内，也可作为 <MetaDataVersion> 子元素 -->
  <def:leaf ID="LF.AE" xlink:href="ae.xpt">
    <def:title>ae.xpt</def:title>
  </def:leaf>
</ItemGroupDef>
<!-- 注：对应变量 AEENDTC 的 def:CommentOID="COM.AE.AEENDTC" 应放在其 <ItemDef> 上，指向已有 <def:CommentDef> -->
```

> **提示**：`<def:Class Name="EVENTS"/>` 在 Define-XML 2.1 中应作为 `<ItemGroupDef>` 的**子元素**（替代 2.0 的属性写法）。数据集文件的 `<def:leaf>` 在 2.1 扩展模式与官方示例中可放在 `<ItemGroupDef>` 内部（也可与文档 `<def:leaf>` 同级放在 `<MetaDataVersion>` 下），通过 `ID` 与 `def:ArchiveLocationID="LF.AE"` 关联。

### 3.3 `ItemDef`（涵盖 Collected、Derived 与挂 VLM 三类典型变量）

```xml
<!-- 类型 1：原始采集变量（Define 2.1 必须拆分 Type 与 Source，并挂 aCRF 页码） -->
<ItemDef OID="IT.AE.AESEV"
         Name="AESEV"
         SASFieldName="AESEV"
         DataType="text"
         Length="20">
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

<!-- 类型 3：需要值级元数据（VLM）的竖表结果变量 -->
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

```xml
<!-- 场景 A：LB.LBORRES 按 LBTESTCD 区分数值检验与定性检验（避免用感染宿主抗体 HIV 演示 LB 边界） -->
<def:ValueListDef OID="VL.LB.LBORRES">
  <ItemRef ItemOID="IT.LB.LBORRES.HGB" OrderNumber="1" Mandatory="No">
    <def:WhereClauseRef WhereClauseOID="WC.LB.LBTESTCD.HGB"/>
  </ItemRef>
  <ItemRef ItemOID="IT.LB.LBORRES.GLUC" OrderNumber="2" Mandatory="No">
    <def:WhereClauseRef WhereClauseOID="WC.LB.LBTESTCD.GLUC"/>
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

<def:WhereClauseDef OID="WC.LB.LBTESTCD.GLUC">
  <RangeCheck SoftHard="Soft" def:ItemOID="IT.LB.LBTESTCD" Comparator="EQ">
    <CheckValue>GLUC</CheckValue>
  </RangeCheck>
</def:WhereClauseDef>

<def:WhereClauseDef OID="WC.SUPPDM.QNAM.RACEOTH">
  <RangeCheck SoftHard="Soft" def:ItemOID="IT.SUPPDM.QNAM" Comparator="EQ">
    <CheckValue>RACEOTH</CheckValue>
  </RangeCheck>
</def:WhereClauseDef>

<!-- 值级 ItemDef（展示 SignificantDigits、CodeListRef 与独立 Origin；注：感染宿主抗体归 IS、Ag/Ab 联检归 MB） -->
<ItemDef OID="IT.LB.LBORRES.HGB" Name="HGB" DataType="float" Length="8" SignificantDigits="1">
  <Description>
    <TranslatedText xml:lang="en">Hemoglobin</TranslatedText>
  </Description>
  <def:Origin Type="Collected" Source="Vendor"/>
</ItemDef>

<ItemDef OID="IT.LB.LBORRES.GLUC" Name="GLUC" DataType="text" Length="20">
  <Description>
    <TranslatedText xml:lang="en">Urine Glucose</TranslatedText>
  </Description>
  <CodeListRef CodeListOID="CL.QUALRES"/>
  <def:Origin Type="Collected" Source="Vendor"/>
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
      Study day relative to DM.RFSTDTC:
      If AESTDTC &gt;= DM.RFSTDTC, then AESTDY = (AESTDTC - DM.RFSTDTC) + 1;
      else AESTDY = AESTDTC - DM.RFSTDTC.
      Set to null if AESTDTC is partial/missing or DM.RFSTDTC is missing.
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
      CDISC SDTM Controlled Terminology release 2024-09-27 was used consistently across all SDTM domains and matches TS.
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
> 在 `<TranslatedText>` 中写逻辑符号时，`>` / `<` / `&` **必须**转义为 `&gt;` / `&lt;` / `&amp;`，否则直接导致 `DD0001` 解析失败！

### 3.7 数据集（`.xpt`）与 `define.xml` 必须 100% 一致的关键属性

| # | 属性维度 | 数据集侧（`.xpt`） | `define.xml` 侧 | 常见不一致报错 |
|---:|---|---|---|---|
| 1 | 数据集名/文件名 | `ae.xpt` / Dataset `AE` | `ItemGroupDef/@Name` & `def:leaf/@xlink:href` | 核查文件存在性与路径 |
| 2 | 变量名 | XPT Variable Name | `ItemDef/@Name` | 变量未定义 / 多余 |
| 3 | Variable Label | XPT Label（≤40 字符） | `ItemDef/Description/TranslatedText` | `SD0063` / 元数据差异 |
| 4 | 数据类型 | Char / Num | `DataType`（`text`/`integer`/`float`） | **`SD0059`** |
| 5 | 物理长度 | XPT Length（字节） | `ItemDef/@Length` | 长度不匹配 / 截断风险 |
| 6 | 列物理顺序 | 数据集列序 | `ItemRef/@OrderNumber` | **`SD1079`** |
| 7 | 主键 / 排序键 | 物理排序键 | `ItemRef/@KeySequence` | Key 重复 / 未按 Key 排序 |
| 8 | 受控术语 | 实际取值（Submission Value） | `CodeListRef` + `CodeList` | **`CT2001` / `CT2002` / `DD0024`** |
| 9 | 数据来源 | 采集/派生/外部转移 | `def:Origin`（`@Type` + `@Source`） | 来源与 aCRF/方法矛盾 |
| 10 | 派生逻辑 | SAS 实现代码 | `MethodDef` | 审阅不可复现 |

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
3. **CDISC CT 版本**：精确匹配 `ts.xpt` 与 `define.xml` `<def:Standard Type="CT">` 声明的发布日期。
4. **Define.xml**：传入 **Define-XML 2.1** 文件，同步开启 Define 一致性检查。
5. **外部词典**：在 P21 中挂载项目锁定的 **MedDRA / WHODrug / SNOMED / LOINC** 词典文件，否则词典校验会被跳过或报提示。
6. **v3.4 专属变化**：确认规则集支持 **`GF` / `CP` / `BE` / `BS` / `RELSPEC`** 新增域；**退役的 `MO`** 不再按现役域提交（参见 [[10_版本差异_v3.3与v3.4]]）。

### 4.2 高频规则核查对照表（真错必改 vs 已知 IG-CT 冲突可解释）

> [!note] 规则号版本提示
> 以下规则 ID、名称与典型级别仅供参考；不同 P21 引擎版本（FDA / PMDA / NMPA）与规则库更新可能调整规则号或严重级别，请以项目锁定的验证引擎输出为准。

| 规则 ID | 典型级别 | 规则核心含义（English Summary） | 判定性质 | 排查与修法 / cSDRG 处理指引 |
|---|---|---|---|---|
| **`CT2001`** | Error | `<Var> value not found in '<CL>' non-extensible codelist` | **多为真错必改**；极少数**已知 IG-CT 冲突可解释** | 查拼写、大小写、首尾空格、是否误存 Decode/中文，修正为官方 Submission Value。仅当确认属锁定版 CT 尚未收录 IG 3.4 新增术语或官方已知 IG-CT 同步冲突时，保留并在 cSDRG 引用官方依据解释 |
| **`CT2002`** | Warning | `<Var> value not found in '<CL>' extensible codelist` | **先修后判；合理扩展可解释** | 优先映射至官方 CT 标准词条。若确属研究特殊单位/方式/分类且 CT 无对应词，加入 Define `CodeList` 并标记 **`def:ExtendedValue="Yes"`**，在 cSDRG 列明清单与理由 |
| **`SD0059`** | Error / Warning | `Variable DataType in define.xml must match variable Type in dataset` | **真错必改** | 核对 SAS `Char/Num` 与 Define `text`/`integer`/`float` 是否一一对应；修改映射程序或重新生成 Define |
| **`SD0063`** | Warning | `Variable Label in dataset should match variable label described in SDTMIG` | **真错必改；定制/40字符限制可解释** | 官方标准变量务必恢复为 IG 3.4 精确 Label（含大小写与斜杠）。若因 40 字符限制、多语言历史约定或明确业务定制保留修改，需在 cSDRG 逐条说明（注：部分新引擎版本已调整严格度） |
| **`SD0065`** | Warning | `USUBJID/VISIT/VISITNUM values do not match SV domain data` | **多为真错必改；日志/非计划场景可解释** | 核对观测域与 `SV` 的 `VISITNUM`/`VISIT` 命名及编码是否错位、是否漏写已发生访视。对于非计划远程/补测/电话追踪或日志类记录未纳入 `SV` 的项目约定，须在 cSDRG 清晰解释原因 |
| **`SD0083`** | Error | `Duplicate USUBJID in Demographics (DM)` | **真错必改（红线）** | `DM` 严守受试者级 **1 行/人** 结构。立刻排查原始数据重复录入或 `merge` 笛卡尔积发散，绝不允许带此 Error 提交 |
| **`SD1079`** | Warning | `Variable is in wrong order within domain` | **真错必改** | 检查是否把 `EPOCH` 或 `Perm` 变量直接拼在了数据集末尾。用 SAS `retain` 按 **Identifiers → Topic → Qualifier → Timing** 严格重排并重生成 Define（见 [[04_变量角色与Core属性]]） |
| **`SD1113`** | Error / Warning | `Missing Trial Elements (TE) dataset` | **真错必改** | 除豁免情况外，正式提交必须包含完整的试验设计域（`TA`/`TE`/`TV`/`TI`/`TS`）。补建 `TE` 并与 `SE`/`TA` 核对 `ETCD`/`ELEMENT` |
| **`SD1226`** | Error / Warning | `Missing INDIC Trial Summary Parameter` | **真错必改** | 在 `ts.xpt` 中补齐 `TSPARMCD = "INDIC"`、`TSPARM = "Indication"`、`TSVAL = "<适应症>"`（如适用可配 `TSVALCD` / `TSVALNF`） |
| **`DD0001`** | Error | `Define-XML schema/structure validation error` | **真错必改（红线）** | XML 非良构或违反 Define-XML 2.1 XSD（常见：未转义 `<`/`>`/`&`、标签未闭合、属性拼错、混入未声明 `nciodm:` 前缀、`def:leaf` 放错层级）。用 XML 编辑器按 XSD 验证修复后重跑 |
| **`DD0024`** | Warning / Error | `Invalid Term in codelist '<Codelist Name>'` | **真错必改；偶见 IG-CT 限制冲突可解释** | 最常见：给 `DM.DTHFL`、`--BLFL`、`--PRESP` 等只允许 **`Y` 或空**的变量绑定了完整 `(NY)` 码表（含 `N`/`U`/`NA`）。应为该变量建立子集 Codelist（仅保留 `Y`）。若属 IG 与 P21 规则库对某枚举存在版本差，可在 cSDRG 说明 |
| 结构与引用检查（编号以目标规则库为准） | Error / Warning | `Define-XML consistency / element occurrence mismatch` | **真错必改** | Define 元素出现次数/必需属性/交叉引用不一致（如 `ItemRef` 指向不存在的 `ItemOID`、重复 `OrderNumber`、缺失必需属性）。定位具体报错行，回到 Spec 修正并**重新生成** Define |

> [!important] 区分“真错”与“可解释”的三步判定法
> 1. **是否违反数据真实性或主键唯一性？**（如 `SD0083`、`SD0059`、`DD0001`、`SD1226`、`SD1113`）→ **100% 真错必改**。
> 2. **是否属于标准格式/顺序疏漏？**（如 `SD1079`、普通大小写/空格导致的 `CT2001`、给 `--BLFL` 绑全量 `(NY)` 导致的 `DD0024`）→ **应当修复**，不要图省事堆进 cSDRG。
> 3. **是否已穷尽标准映射，仍因业务现实、试验设计约定或官方 IG/CT/P21 已知滞后产生？**（如合理自定义词条 `CT2002`、已知 IG-CT 同步冲突、特殊日志访视 `SD0065`）→ **写入 cSDRG 并同步留痕 Define `CommentDef`**。

---

## 5. cSDRG 标准英文说明话术模板

在 PHUSE cSDRG 模板中，验证问题汇总通常位于 **Section 4.1（Summary of Data Conformance Issues）**，标准与词典版本位于 **Section 2 / 3（Study Data Standards and Dictionary Inventory）**。以下英文模板可直接按项目实际替换 `<...>` 占位符使用。

### 5.1 标准与词典版本声明（Section 2 / 3）

> 适用场景：声明 SDTMIG 3.4、SDTM 2.0、Define-XML 2.1、CT 与外部词典锁定版本，与 `ts.xpt` 和 `define.xml` `<def:Standards>` 呼应。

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

### 5.5 `SD0063`（Label 差异）与 `Exp` 变量全空/未收集说明

> 适用场景：变量保留标准列但未收集/全空（配合 `def:HasNoData="Yes"`），或变量 Label 经项目审慎定制。

```text
Rule SD0063 (<Dataset>.<Variable>):
The variable label in <Dataset> ("<ACTUAL_LABEL>") differs slightly from the SDTMIG v3.4
standard label ("<IG_LABEL>") due to <SAS 40-character limit / study-specific clarification
for reviewer usability>. The variable definition and derivation logic remain fully aligned
with SDTMIG v3.4 and are documented in define.xml.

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
| `AE.AESTDY` | `Study day relative to DM.RFSTDTC: if AESTDTC >= DM.RFSTDTC then AESTDY = (AESTDTC - DM.RFSTDTC) + 1; else AESTDY = AESTDTC - DM.RFSTDTC. Set to null if AESTDTC is partial/missing or DM.RFSTDTC is missing.` |
| `AE.EPOCH` | `Assigned by comparing AE.AESTDTC against subject element intervals in SE (SESTDTC/SEENDTC). Pre-study events prior to screening start have EPOCH left null. No date imputation is performed; ambiguous partial dates remain null.` |
| `DM.RFXSTDTC` | `Earliest non-null exposure start date/time (EX.EXSTDTC) where EX.EXDOSE > 0 or EX.EXOCCUR = 'Y'. Null if subject received no study treatment.` |

四条硬要求：
1. **写明源变量全称**：用 `域.变量`（如 `DM.RFSTDTC`、`EX.EXSTDTC`），不要只写含糊的“首剂日期”。
2. **写明边界与缺失处理**：部分日期、空值、跨期、等于边界（`>=` vs `>`）必须明确。
3. **XML 内合法转义**：`>=`、`<=`、`&` 分别写成 `&gt;=`、`&lt;=`、`&amp;`。
4. **与 SAS 实际代码一致**：QC 比对不仅比对值，还要抽查 `MethodDef` 与代码逻辑是否脱节。

---

## 7. 提交包最终 QC Checklist

### A. 数据集（`*.xpt`）层
- [ ] 所有 `Req` 变量存在且 **100% 非空**；所有 `Exp` 变量有列（全空已在 Define 标 `def:HasNoData="Yes"` + 注释）。
- [ ] `Perm` 变量严格遵守“收集了就建列（哪怕全空），没收集就不建列”（Section 4.1.5）。
- [ ] 变量物理列序遵循 **Identifiers → Topic → Qualifier → Timing**，无 `SD1079`。
- [ ] 所有 CT 值均存 `Submission Value`，无首尾空格、无大小写混用。
- [ ] 日期时间均为合法 ISO 8601，部分日期未擅自补全；`--DY` 无 Day 0 且部分日期为空。
- [ ] `DM` 无重复 `USUBJID`（无 `SD0083`）；跨域 `USUBJID` 一致；`--SEQ` 唯一且按 Key 排序。
- [ ] `SUPP--` / `RELREC` / `POOLDEF` / `RELSPEC` 关联键有效且指向真实记录。
- [ ] 试验设计域（`TA`/`TE`/`TV`/`TI`/`TS`）完整；`TS` 含 `SDTIGVER=3.4`、`SDTMVER=2.0`、`INDIC`（CT 与外部词典版本以 `define.xml` 与 `cSDRG` 为主声明位置）。
- [ ] 未误交已退役域 **`MO`**（v3.4 基准）。

### B. `define.xml`（2.1）与 `define.pdf` 层
- [ ] 通过 Define-XML 2.1 官方 XSD Schema 校验（**`DD0001` = 0**）。
- [ ] `<def:Standards>` 准确声明 `SDTMIG 3.4`、`SDTM 2.0` 与锁定 CT 发布日期，数据集/码表通过 `def:StandardOID` 关联。
- [ ] 所有变量 `def:Origin` 按 Define-XML 2.1 §4.3.2.1 正确拆分 `@Type` 与 `@Source`（除 `Predecessor` 外 `@Source` 必填）；源自 CRF/ePRO 表单页的 `Collected` 标注 aCRF 页码（`Vendor` 电子传输不一律要求 aCRF 页码）。
- [ ] Findings 结果列、`SUPP--.QVAL`、`TS.TSVAL` 及混合 Origin 变量均已建立完整 `def:ValueListDef` + `def:WhereClauseDef`。
- [ ] `CodeList` 准确挂 `<Alias Context="nci:ExtCodeID"/>`；仅在可扩展码表的自定义词条上标 `def:ExtendedValue="Yes"`；标志类变量（如 `DTHFL`/`--BLFL`）使用仅含 `Y` 的子集码表（无 `DD0024`）。
- [ ] 与 `*.xpt` 的变量名、Label、DataType、Length、`OrderNumber`、`KeySequence` 100% 一致。
- [ ] `define.pdf` 由最终版 `define.xml` 导出，可正常打开且样式链接无断链。

### C. P21 校验与文档闭环层
- [ ] P21 选定 **SDTM-IG 3.4**、正确 CT 日期与目标监管引擎，并加载对应外部词典。
- [ ] 所有 **真错 Error / Warning 已清零**（重点：`SD0083`/`SD0059`/`DD0001`/`SD1113`/`SD1226` = 0）。
- [ ] 所有遗留 Warning / 已知冲突 Notice 均在 **cSDRG** 中按“规则 ID + 受影响域/变量 + 原因 + 影响评估”逐条解释。
- [ ] `ts.xpt`、`define.xml`、`acrf.pdf`、`csdrg.pdf` 四处版本声明、文件命名与交叉引用 **100% 统一**。

---

## 8. 自测题（点击展开答案）

> [!question]- 题 1：Define-XML 2.1 中如何声明 `SDTMIG 3.4`、`SDTM 2.0` 和锁定版 CT？与 2.0 有什么本质区别？
> Define-XML 2.0 仅在 `MetaDataVersion` 上写单一的 `@def:StandardName` / `@def:StandardVersion`；而 **Define-XML 2.1** 在 `<MetaDataVersion>` 下新增 **`<def:Standards>`** 容器，可并列声明多个 **`<def:Standard>`**（分别设置 `Name="SDTMIG" Version="3.4" Type="IG"`、`Name="SDTM" Version="2.0" Type="IG"` 以及带 `PublishingSet="SDTM"` 的 `Type="CT"` 条目），再由 `ItemGroupDef` 和 `CodeList` 通过 **`def:StandardOID`** 精确引用。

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
