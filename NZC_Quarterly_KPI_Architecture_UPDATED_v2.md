# Net Zero Cloud Quarterly KPI Architecture - SIMPLIFIED VERSION
## Leveraging Standard NZC Objects for Data Quality and Platform Management

**Document Version:** 2.1 (Simplified)  
**Date:** February 11, 2026  
**Purpose:** Simplified architecture using standard NZC capabilities

---

## Table of Contents
1. [Executive Summary](#executive-summary)
2. [Simplification Approach](#simplification-approach)
3. [Updated Architecture Overview](#updated-architecture-overview)
4. [Simplified Data Model](#simplified-data-model)
5. [DocumentClause-Based Fluctuation Management](#documentclause-based-fluctuation-management)
6. [Account-Based Platform Management](#account-based-platform-management)
7. [Updated Implementation Roadmap](#updated-implementation-roadmap)

---

## Executive Summary

### Architecture Simplification

Based on deeper analysis of Net Zero Cloud's standard capabilities, we've **significantly simplified** the architecture:

**REMOVED Custom Objects:**
- ❌ `Data_Fluctuation_Alert__c` → Use DocumentClause instead
- ❌ `External_Disclosure_Exception__c` → Manage via Account hierarchy

**REMOVED Custom Fields:**
- ❌ `Platform__c` lookups → Use existing Account relationship
- ❌ `Reporting_Level__c` → Use Account hierarchy and RecordTypes
- ❌ `Fluctuation_Explanation__c` → Use DocumentClause
- ❌ `Fluctuation_Change_Category__c` → Use DocumentClause metadata

**RETAINED:**
- ✅ `Quarterly_Reporting_Period__c` (essential for quarterly tracking)
- ✅ `Quarterly_KPI_Summary__c` (central aggregation point)
- ✅ `Quarterly_KPI_Qualitative__c` (links DocumentClause to KPIs)
- ✅ `KPI_Definition__c` (metadata for 60 KPIs)
- ✅ Data quality fields (`Is_Estimated__c`, evidence management)

### Key Design Decisions

**1. Fluctuation Management via DocumentClause (US-016, US-080)**

Instead of creating a custom `Data_Fluctuation_Alert__c` object, we use DocumentClause:

```
DocumentClause (Standard NZC Object)
├── ClauseType = "Fluctuation Explanation"
├── ClauseText = Analyst's explanation
├── Related to: AnnualEmssnInventory (via standard lookup)
├── Related to: StnryAssetCrbnFtprnt (via ContentDocumentLink)
└── Metadata fields:
    ├── Variance_Percent__c (custom field)
    ├── Change_Category__c (custom field)
    └── Investigation_Status__c (custom field)
```

**Benefits:**
- No new object to maintain
- Leverages Information Library search
- Version control built-in
- Already integrated with NZC objects

---

**2. Platform Management via Account Hierarchy (US-082, US-092)**

Instead of adding `Platform__c` lookup fields everywhere, we use existing relationships:

```
Account Hierarchy:
Arrow Global Group
├── Platform: Investment (AccountId)
├── Platform: HR (AccountId)
└── Platform: Finance (AccountId)

AnnualEmssnInventory already has:
├── AccountNameId → Account (STANDARD FIELD)
└── This provides platform association

EmployeeDevelopmentSum already has:
├── SubsidiaryAccountId → Account (STANDARD FIELD)
└── This provides platform association

OrgIncidentSummary already has:
├── SubsidiaryAccountId → Account (STANDARD FIELD)
└── This provides platform association
```

**Benefits:**
- Zero custom fields needed
- Uses standard NZC relationships
- Account RecordTypes distinguish Group vs Platform
- Rollup summary fields work automatically

---

## Simplification Approach

### What Changed from v2.0

| Component | v2.0 (Complex) | v2.1 (Simplified) | Savings |
|-----------|----------------|-------------------|---------|
| **Custom Objects** | 5 new objects | 3 new objects | -2 objects |
| **Custom Fields on Standard Objects** | 30 fields | 8 fields | -22 fields |
| **Apex Classes** | 5 classes | 2 classes | -3 classes |
| **Flows** | 6 flows | 3 flows | -3 flows |
| **Validation Rules** | 12 rules | 5 rules | -7 rules |
| **Development Effort** | 14 sprints | 10 sprints | -4 sprints |
| **Cost** | $82-117K | $55-75K | -$25-42K |

---

## Updated Architecture Overview

### Three-Layer Architecture (Simplified)

```
┌────────────────────────────────────────────────────────────────────┐
│                 LAYER 3: REPORTING & DISCLOSURE                    │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │
│  │ Platform     │  │ Group-Level  │  │ External     │           │
│  │ Dashboards   │  │ Reports      │  │ Disclosure   │           │
│  └──────────────┘  └──────────────┘  └──────────────┘           │
└────────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌────────────────────────────────────────────────────────────────────┐
│          LAYER 2: QUARTERLY KPI AGGREGATION (Simplified)           │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │       Quarterly_KPI_Summary__c                             │  │
│  │  - Environmental + Social + Governance metrics             │  │
│  │  - AccountId links to platform or group                    │  │
│  │  - 60+ quantitative KPI fields                             │  │
│  │  - Data quality indicators                                 │  │
│  └────────────────────────────────────────────────────────────┘  │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │       Quarterly_KPI_Qualitative__c                         │  │
│  │  - Links DocumentClause for narrative KPIs                 │  │
│  │  - AccountId for platform association                      │  │
│  └────────────────────────────────────────────────────────────┘  │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │       DocumentClause (Standard NZC) - ENHANCED             │  │
│  │  - ClauseType = "Fluctuation Explanation"                  │  │
│  │  - ClauseType = "KPI Qualitative Response"                 │  │
│  │  - Variance tracking fields                                │  │
│  │  - Investigation status                                     │  │
│  └────────────────────────────────────────────────────────────┘  │
└────────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌────────────────────────────────────────────────────────────────────┐
│           LAYER 1: CROSS-DOMAIN JUNCTION (from v1.0)               │
│  - Environmental_Social_Link__c                                    │
│  - Materiality_Impact_Link__c                                      │
└────────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌────────────────────────────────────────────────────────────────────┐
│         BASE LAYER: NZC STANDARD OBJECTS (Minimal Changes)         │
│                                                                     │
│  Environmental (STANDARD FIELDS ONLY)                              │
│  ├─ StnryAssetCrbnFtprnt                                          │
│  │   └─ NEW: Is_Estimated__c (checkbox)                           │
│  ├─ AnnualEmssnInventory                                           │
│  │   ├─ AccountNameId (STANDARD - links to platform)             │
│  │   └─ NEW: Is_Estimated__c (checkbox)                           │
│  └─ EmissionsAllocation (no changes)                              │
│                                                                     │
│  Social/Governance (STANDARD FIELDS ONLY)                          │
│  ├─ EmployeeDevelopmentSum                                         │
│  │   ├─ SubsidiaryAccountId (STANDARD - links to platform)       │
│  │   └─ DisclsReportingPeriodId (STANDARD)                       │
│  └─ OrgIncidentSummary                                             │
│      ├─ SubsidiaryAccountId (STANDARD - links to platform)        │
│      └─ DisclsReportingPeriodId (STANDARD)                        │
│                                                                     │
│  Disclosure (ENHANCED with minimal fields)                         │
│  ├─ DocumentClause (STANDARD)                                      │
│  │   └─ NEW: 4-5 fields for fluctuation tracking                 │
│  ├─ MaterialityTopic (no changes)                                 │
│  └─ DisclsReportingPeriod (no changes)                           │
│                                                                     │
│  Account Management (STANDARD)                                      │
│  └─ Account (with RecordTypes: Group, Platform, Business Unit)    │
└────────────────────────────────────────────────────────────────────┘
```

---

## Simplified Data Model

### Custom Objects (3 Total - Down from 5)

#### 1. Quarterly_Reporting_Period__c (UNCHANGED)

Essential for quarterly tracking - this cannot be simplified away.

```apex
Fields:
- Quarter__c (Picklist: Q1-Q4)
- Fiscal_Year__c (Number)
- Start_Date__c / End_Date__c (Date)
- Period_Status__c (Picklist)
- Period_Key__c (Formula: unique identifier)
- Account__c (Lookup: Account) - Links to Group or Platform
- Previous_Period__c (Self-lookup for YoY comparison)
```

---

#### 2. Quarterly_KPI_Summary__c (SIMPLIFIED)

**REMOVED Fields:**
- ❌ `Platform__c` → Use Account__c instead
- ❌ `Reporting_Level__c` → Use Account.RecordType
- ❌ `Parent_Group_Summary__c` → Use Account.ParentId
- ❌ `Fluctuation_*` fields → Use DocumentClause

**SIMPLIFIED Structure:**

```apex
Object: Quarterly_KPI_Summary__c

Core Linkages:
- Quarterly_Reporting_Period__c (Master-Detail) *Required*
- Account__c (Lookup: Account) *Required*
  Description: Links to Platform Account or Group Account
  Filter: RecordType IN ('Group', 'Platform', 'Business Unit')

Summary Type:
- Summary_Type__c (Picklist: Environmental, Social, Governance, Combined)

Environmental KPIs (UNCHANGED):
- Total_Scope1_Emissions_tCO2e__c
- Total_Scope2_Emissions_tCO2e__c
- Total_Scope3_Emissions_tCO2e__c
- Total_Energy_Consumption_kWh__c
- Renewable_Energy_Percentage__c

Social KPIs (UNCHANGED):
- Total_Employee_Count__c
- Average_Training_Hours__c
- Gender_Diversity_Ratio__c

Governance KPIs (UNCHANGED):
- Total_Incidents__c
- Work_Related_Incidents__c
- Total_Fines_Amount__c

60 ESG KPI Fields (UNCHANGED):
- KPI_HR_01_Total_Headcount__c
- KPI_IS_02_Customer_NPS__c
- KPI_Inv_01_Portfolio_SDG_Exposure_Pct__c
- ... (all 60 fields as before)

Intensity Metrics (UNCHANGED):
- Revenue_Amount__c
- Emissions_Intensity_Per_Revenue__c (Formula)
- Energy_Intensity_Per_Employee__c (Formula)

Data Quality (SIMPLIFIED):
- Estimated_Data_Percentage__c (Percent)
- Has_Unresolved_Fluctuations__c (Formula: Checkbox)
  Formula: Checks if DocumentClause with Investigation_Status__c != 'Closed' exists
  
External Disclosure:
- Is_External_Disclosure_View__c (Checkbox)
  Description: TRUE for group-level summaries used in external reports

Formula Fields for Platform Detection:
- Is_Platform_Level__c (Formula: Checkbox)
  Formula: Account__r.RecordType.DeveloperName = 'Platform'
  
- Is_Group_Level__c (Formula: Checkbox)
  Formula: Account__r.RecordType.DeveloperName = 'Group'
  
- Platform_Name__c (Formula: Text)
  Formula: Account__r.Name

Validation Rules:
- If Is_External_Disclosure_View__c = TRUE, then Account__r.RecordType = 'Group'
```

**Key Insight:** By using `Account__c` with RecordTypes, we get platform/group distinction automatically!

---

#### 3. Quarterly_KPI_Qualitative__c (SIMPLIFIED)

**REMOVED Fields:**
- ❌ `Platform__c` → Use Account__c instead
- ❌ `Reporting_Level__c` → Use Account__r.RecordType

```apex
Object: Quarterly_KPI_Qualitative__c

Fields:
- Quarterly_Reporting_Period__c (Master-Detail)
- Document_Clause__c (Lookup: DocumentClause) *Required*
- KPI_Definition__c (Lookup: KPI_Definition__c)
- Account__c (Lookup: Account) *Required*
  Description: Which Account (Platform or Group) this response is for
  
- Submitted_By__c (Lookup: User)
- Submission_Date__c (Date/Time)
- Submission_Status__c (Picklist: Draft, Submitted, Approved, Rejected)

Formula Fields:
- Is_Platform_Response__c (Formula: Checkbox)
  Formula: Account__r.RecordType.DeveloperName = 'Platform'
  
- Platform_Name__c (Formula: Text)
  Formula: Account__r.Name
```

---

#### 4. KPI_Definition__c (SIMPLIFIED)

**REMOVED Fields:**
- ❌ `Reporting_Level__c` → Use Assigned_Accounts__c instead

```apex
Object: KPI_Definition__c

Fields (SIMPLIFIED):
- Name (Text: KPI title)
- KPI_Code__c (Unique External ID)
- Category__c (Picklist)
- Description__c (Long Text)
- Data_Type__c (Picklist: Quantitative, Qualitative)
- Quantitative_Field_API_Name__c (Text)
- Unit_of_Measure__c (Text)
- Is_Mandatory__c (Checkbox)
- Active__c (Checkbox)

Platform Assignment (SIMPLIFIED):
- Assigned_Accounts__c (Long Text Area - comma-separated Account Names or "All")
  Description: Which Accounts must report this KPI
  Examples: "All", "Investment, HR, Finance", "Arrow Global Group"
  
- Auto_Aggregate_To_Group__c (Checkbox)
  Description: Should platform values roll up to group? FALSE for NPS-type metrics
  Default: TRUE

External Reporting:
- Include_In_External_Disclosure__c (Checkbox)

Formula Helper:
- Applies_To_All_Platforms__c (Formula: Checkbox)
  Formula: CONTAINS(Assigned_Accounts__c, "All")
```

---

### Enhanced Standard Object: DocumentClause

**Purpose:** Store fluctuation explanations and qualitative KPI responses

**NEW Fields to Add (5 total):**

```apex
// For Fluctuation Explanations (US-016, US-080)
<fields>
    <fullName>Variance_Percent__c</fullName>
    <label>Variance Percent</label>
    <type>Percent</type>
    <precision>5</precision>
    <scale>2</scale>
    <inlineHelpText>YoY variance percentage that triggered this explanation</inlineHelpText>
</fields>

<fields>
    <fullName>Change_Category__c</fullName>
    <label>Change Category</label>
    <type>Picklist</type>
    <valueSet>
        <restricted>true</restricted>
        <valueSetDefinition>
            <value><fullName>Structural Change</fullName></value>
            <value><fullName>Methodology Change</fullName></value>
            <value><fullName>Data Quality Issue</fullName></value>
            <value><fullName>Business Growth</fullName></value>
            <value><fullName>Facility Expansion</fullName></value>
            <value><fullName>Facility Closure</fullName></value>
            <value><fullName>Other</fullName></value>
        </valueSetDefinition>
    </valueSet>
</fields>

<fields>
    <fullName>Investigation_Status__c</fullName>
    <label>Investigation Status</label>
    <type>Picklist</type>
    <valueSet>
        <restricted>true</restricted>
        <valueSetDefinition>
            <value><fullName>New</fullName><default>true</default></value>
            <value><fullName>Under Investigation</fullName></value>
            <value><fullName>Explained</fullName></value>
            <value><fullName>Closed</fullName></value>
        </valueSetDefinition>
    </valueSet>
</fields>

<fields>
    <fullName>Related_Emission_Record_Id__c</fullName>
    <label>Related Emission Record ID</label>
    <type>Text</type>
    <length>18</length>
    <inlineHelpText>ID of the AnnualEmssnInventory or StnryAssetCrbnFtprnt record this explains</inlineHelpText>
</fields>

<fields>
    <fullName>Auto_Flagged_Date__c</fullName>
    <label>Auto Flagged Date</label>
    <type>DateTime</type>
    <inlineHelpText>When this fluctuation was automatically detected</inlineHelpText>
</fields>

// ClauseType Picklist - ADD NEW VALUES:
ClauseType:
- Existing values...
- NEW: "Fluctuation Explanation"
- NEW: "KPI Qualitative Response"
```

**How It Works:**

```
Example Fluctuation Explanation DocumentClause:
┌─────────────────────────────────────────────────────────────┐
│ Name: Emissions Increase Q4 2026 - Investment Platform     │
│ ClauseType: "Fluctuation Explanation"                      │
│ ClauseText: "30% increase in Scope 1 emissions due to      │
│             office expansion in London. Added 50,000 sqft  │
│             to support new portfolio companies."           │
│ Variance_Percent__c: 30%                                   │
│ Change_Category__c: "Facility Expansion"                   │
│ Investigation_Status__c: "Explained"                       │
│ Related_Emission_Record_Id__c: [AEI Record ID]            │
│ Auto_Flagged_Date__c: 2026-01-15 14:32:00                 │
│                                                             │
│ Linked via:                                                 │
│ - Standard related list on AnnualEmssnInventory            │
│ - OR ContentDocumentLink for StnryAssetCrbnFtprnt         │
└─────────────────────────────────────────────────────────────┘
```

---

### Minimal Changes to Standard NZC Objects

#### StnryAssetCrbnFtprnt (1 field only!)

```apex
<fields>
    <fullName>Is_Estimated__c</fullName>
    <label>Is Estimated Data</label>
    <type>Checkbox</type>
    <defaultValue>false</defaultValue>
</fields>

// That's it! No Platform__c, no Fluctuation_Explanation__c
// - Platform comes from relationship to StnryAssetEnvrSrc → Account
// - Fluctuations explained via linked DocumentClause
```

---

#### AnnualEmssnInventory (2 fields only!)

```apex
<fields>
    <fullName>Is_Estimated__c</fullName>
    <label>Contains Estimated Data</label>
    <type>Checkbox</type>
    <defaultValue>false</defaultValue>
</fields>

<fields>
    <fullName>Prior_Year_Reference__c</fullName>
    <label>Prior Year Inventory</label>
    <type>Lookup</type>
    <referenceTo>AnnualEmssnInventory</referenceTo>
    <relationshipName>Next_Year_Inventories</relationshipName>
</fields>

// Platform comes from AccountNameId (STANDARD FIELD)
// Fluctuations explained via related DocumentClause records
```

---

#### EmployeeDevelopmentSum (1 field only!)

```apex
<fields>
    <fullName>Is_Estimated__c</fullName>
    <label>Is Estimated Headcount</label>
    <type>Checkbox</type>
    <defaultValue>false</defaultValue>
</fields>

// Platform comes from SubsidiaryAccountId (STANDARD FIELD)
```

---

#### OrgIncidentSummary (1 field only!)

```apex
<fields>
    <fullName>Evidence_Complete__c</fullName>
    <label>Evidence Attached</label>
    <type>Checkbox</type>
    <formula>
        CASE(
            VLOOKUP("ContentDocumentLink", "LinkedEntityId", Id, "ContentDocumentId"),
            NULL, FALSE,
            TRUE
        )
    </formula>
</fields>

// Platform comes from SubsidiaryAccountId (STANDARD FIELD)
```

---

## DocumentClause-Based Fluctuation Management

### US-016 & US-080 Implementation

**Approach:** Use DocumentClause as a journal for fluctuation explanations

### Flow: Detect_Fluctuations_Create_DocumentClause

**Trigger:** Scheduled (weekly) or after period close

```yaml
Flow Logic (Simplified):

1. Get Recently Closed Periods
   Object: Quarterly_Reporting_Period__c
   Filter: Period_Status__c = 'Closed'
   AND End_Date__c >= LAST_N_DAYS:7

2. For Each Period:
   
   3. Get Current Period Emissions:
      Object: AnnualEmssnInventory
      Filter: Year = Current Year
      Store: CurrentEmissions
   
   4. Get Prior Year Emissions:
      Object: AnnualEmssnInventory
      Filter: Prior_Year_Reference__c is populated
      Store: PriorEmissions
   
   5. For Each Current Emission:
      
      6. Get Prior Value from Prior_Year_Reference__c
      
      7. Calculate Variance:
         Variance = (Current - Prior) / Prior * 100
      
      8. IF ABS(Variance) >= 20%:
         
         9. Check if DocumentClause exists:
            Query DocumentClause
            WHERE ClauseType = 'Fluctuation Explanation'
            AND Related_Emission_Record_Id__c = Current.Id
         
         10. IF NOT EXISTS:
             
             11. Create DocumentClause:
                 - Name = "Fluctuation Alert - " + Current.Name
                 - ClauseType = "Fluctuation Explanation"
                 - ClauseText = "[PENDING ANALYST INPUT]"
                 - Variance_Percent__c = Variance
                 - Investigation_Status__c = "New"
                 - Related_Emission_Record_Id__c = Current.Id
                 - Auto_Flagged_Date__c = NOW()
             
             12. Link DocumentClause to AnnualEmssnInventory:
                 (This happens automatically via Related_Emission_Record_Id__c)
             
             13. Send Email to ESG Analyst:
                 Subject: "New Fluctuation Requires Explanation"
                 Body: "Variance: {Variance}% for {Current.Name}"
                 Link: [DocumentClause URL]

14. Report Summary:
    Count of new fluctuations detected
    List of records needing attention
```

### How Analysts Explain Fluctuations

**User Experience:**

1. **Analyst receives email alert**
2. **Opens DocumentClause record from email link**
3. **Updates record:**
   - ClauseText: Full narrative explanation
   - Change_Category__c: Select from picklist
   - Investigation_Status__c: Change to "Explained"
4. **Save** - Explanation captured and linked to emission record

**Viewing Fluctuations:**

```
Report: "Unresolved Fluctuations"
Object: DocumentClause
Filter: 
  - ClauseType = 'Fluctuation Explanation'
  - Investigation_Status__c != 'Closed'
Columns:
  - Name
  - Variance_Percent__c
  - Change_Category__c
  - Related_Emission_Record_Id__c (clickable link)
  - Auto_Flagged_Date__c
  - Investigation_Status__c
```

---

## Account-Based Platform Management

### US-082 & US-092 Implementation

**Key Insight:** NZC objects already have Account relationships!

### Account Hierarchy Structure

```
Account: Arrow Global Group
├── RecordType: Group
├── ParentId: NULL
└── Children:
    ├── Account: Investment Platform
    │   ├── RecordType: Platform
    │   ├── ParentId: Arrow Global Group
    │   └── Children:
    │       ├── Account: ACO
    │       │   ├── RecordType: Business Unit
    │       │   └── ParentId: Investment Platform
    │       ├── Account: ALO
    │       └── Account: RE
    ├── Account: HR Platform
    ├── Account: Finance Platform
    └── Account: InfoSec Platform
```

### Leveraging Standard Relationships

#### For AnnualEmssnInventory:

```sql
-- Platform association comes from STANDARD field
SELECT Id, AccountNameId, TotalEmissions
FROM AnnualEmssnInventory
WHERE AccountNameId = [Platform Account Id]

-- Group aggregation via Account hierarchy
SELECT AccountName.ParentId, SUM(TotalEmissions)
FROM AnnualEmssnInventory
WHERE AccountName.ParentId = [Group Account Id]
GROUP BY AccountName.ParentId
```

#### For EmployeeDevelopmentSum:

```sql
-- Platform association from STANDARD field
SELECT Id, SubsidiaryAccountId, EmployeeCount
FROM EmployeeDevelopmentSum
WHERE SubsidiaryAccountId = [Platform Account Id]

-- Group aggregation via Account hierarchy
SELECT SubsidiaryAccount.ParentId, SUM(EmployeeCount)
FROM EmployeeDevelopmentSum
WHERE SubsidiaryAccount.ParentId = [Group Account Id]
GROUP BY SubsidiaryAccount.ParentId
```

#### For OrgIncidentSummary:

```sql
-- Same pattern - uses STANDARD SubsidiaryAccountId
SELECT Id, SubsidiaryAccountId, IncidentCount
FROM OrgIncidentSummary
WHERE SubsidiaryAccountId = [Platform Account Id]
```

### Platform-Specific KPI Submission

**User Experience (Simplified):**

1. **Business Owner logs in**
2. **System identifies their Account via User → Contact → Account**
3. **Custom Lightning Page filters to show:**
   - Quarterly_KPI_Summary__c WHERE Account__c = User's Account
   - KPI_Definition__c WHERE CONTAINS(Assigned_Accounts__c, User's Account.Name) OR Assigned_Accounts__c = "All"
4. **Business Owner enters KPIs**
5. **On Submit:**
   - Flow validates mandatory KPIs
   - Creates/Updates Quarterly_KPI_Summary__c with Account__c = User's Account

**No custom Platform__c field needed!**

### Group-Level Aggregation

**Flow: Aggregate_Platform_to_Group (Simplified)**

```yaml
Trigger: After all platforms submit (scheduled or manual)

Logic:
1. Get Platform Summaries:
   Query Quarterly_KPI_Summary__c
   WHERE Quarterly_Reporting_Period__c = Current Quarter
   AND Account__r.RecordType.DeveloperName = 'Platform'
   AND Account__r.ParentId = [Group Account Id]

2. For Each KPI Field:
   
   3. Check KPI_Definition__c.Auto_Aggregate_To_Group__c
   
   4. IF TRUE:
      Sum all platform values
   
   5. IF FALSE (like NPS):
      Keep separate - don't aggregate

6. Create/Update Group Summary:
   - Account__c = Group Account Id
   - Set all aggregated values
   - Is_External_Disclosure_View__c = TRUE

7. Done!
```

**Formula fields on Quarterly_KPI_Summary__c automatically identify:**
- Is_Platform_Level__c = TRUE if Account__r.RecordType = 'Platform'
- Is_Group_Level__c = TRUE if Account__r.RecordType = 'Group'
- Platform_Name__c = Account__r.Name

---

## Updated Implementation Roadmap

### SIMPLIFIED Timeline: 10 Sprints (5 Months)

**Savings:** 4 sprints (1 month) compared to complex version

---

### Phase 1: Foundation + Data Quality (Sprints 1-3)

**Sprint 1:**
- Create `Quarterly_Reporting_Period__c` object
- Set up Account hierarchy with RecordTypes (Group, Platform, Business Unit)
- Create Q1-Q4 2026 periods
- Link periods to Group Account

**Sprint 2:**
- Add data quality fields:
  - `Is_Estimated__c` on emission objects (4 fields total)
  - `Prior_Year_Reference__c` on AnnualEmssnInventory
  - `Evidence_Complete__c` on OrgIncidentSummary
- Enhance DocumentClause with 5 new fields
- Add new ClauseType picklist values

**Sprint 3:**
- Build Flow: `Detect_Fluctuations_Create_DocumentClause`
- Configure email alerts for ESG Analysts
- Create report: "Unresolved Fluctuations"
- Test fluctuation detection and explanation workflow

**Deliverables:**
- ✅ Quarterly period framework
- ✅ Data quality tracking (simplified)
- ✅ DocumentClause-based fluctuation management
- ✅ Account hierarchy for platforms

---

### Phase 2: ESG KPI Framework (Sprints 4-6)

**Sprint 4:**
- Create `KPI_Definition__c` object (simplified - no Reporting_Level__c)
- Populate 60 KPI definitions
- Configure Assigned_Accounts__c field values

**Sprint 5:**
- Add 60 quantitative KPI fields to `Quarterly_KPI_Summary__c`
- Add Account__c lookup (replaces Platform__c)
- Add formula fields (Is_Platform_Level__c, Is_Group_Level__c, Platform_Name__c)
- Create `Quarterly_KPI_Qualitative__c` object (simplified)

**Sprint 6:**
- Build custom Lightning Page: "Quarterly KPI Submission"
- Filter KPIs by Account (no complex Reporting_Level logic)
- Build Flow: `KPI_Submission_Validation`
- Configure permission sets and sharing rules

**Deliverables:**
- ✅ 60 KPI definitions
- ✅ Quantitative KPI entry (60 fields)
- ✅ Qualitative KPI via DocumentClause
- ✅ Account-based platform distinction
- ✅ KPI submission workflow

---

### Phase 3: Cross-Domain Integration (Sprints 7-8)

**Sprint 7:**
- Create `Environmental_Social_Link__c` junction
- Create `Materiality_Impact_Link__c` junction
- Build auto-linking flows

**Sprint 8:**
- Build Flow: `Aggregate_Platform_to_Group` (simplified using Account hierarchy)
- Calculate cross-domain KPIs (emissions per employee, etc.)
- Test aggregation logic

**Deliverables:**
- ✅ Cross-domain linking
- ✅ Automated platform-to-group aggregation
- ✅ Combined KPIs

---

### Phase 4: Reporting & Disclosure (Sprints 9-10)

**Sprint 9:**
- Create report types filtering by Account.RecordType
- Build internal reports (platform breakdown)
- Build external reports (group-level only)
- Configure intensity metrics

**Sprint 10:**
- Build executive dashboards
- Link KPI_Definition__c to MaterialityTopic
- Final UAT and user training
- Go-live preparation

**Deliverables:**
- ✅ Internal and external report views
- ✅ Executive dashboards
- ✅ Materiality tracking
- ✅ Production-ready system

---

## Updated Cost Estimate

### Simplified Architecture Cost

| Component | v2.0 Complex | v2.1 Simplified | Savings |
|-----------|--------------|-----------------|---------|
| Configuration | $30-40K | $22-30K | -$8-10K |
| Custom Development | $25-35K | $18-25K | -$7-10K |
| Integration | $8-12K | $5-8K | -$3-4K |
| Training | $8-12K | $6-9K | -$2-3K |
| Documentation | $5-8K | $3-5K | -$2-3K |
| Testing & QA | $6-10K | $4-6K | -$2-4K |
| **TOTAL** | **$82-117K** | **$58-83K** | **-$24-34K** |

**Timeline:**
- v2.0 Complex: 14 sprints (7 months)
- v2.1 Simplified: 10 sprints (5 months)
- **Savings: 4 sprints (2 months)**

**Annual Maintenance:**
- v2.0 Complex: $30-45K/year
- v2.1 Simplified: $20-30K/year
- **Savings: $10-15K/year**

---

## Updated Technical Specifications

### Objects Summary

| Object | Purpose | Status |
|--------|---------|--------|
| `Quarterly_Reporting_Period__c` | Quarterly time periods | ✅ Custom (essential) |
| `Quarterly_KPI_Summary__c` | KPI aggregation | ✅ Custom (simplified) |
| `Quarterly_KPI_Qualitative__c` | DocumentClause links | ✅ Custom (simplified) |
| `KPI_Definition__c` | KPI metadata | ✅ Custom (simplified) |
| `Environmental_Social_Link__c` | Cross-domain junction | ✅ Custom (from v1.0) |
| `Materiality_Impact_Link__c` | Materiality tracking | ✅ Custom (from v1.0) |
| ~~`Data_Fluctuation_Alert__c`~~ | Fluctuation tracking | ❌ Removed - use DocumentClause |
| ~~`External_Disclosure_Exception__c`~~ | Exception handling | ❌ Removed - use Account hierarchy |

**Total Custom Objects: 6 (down from 8)**

---

### Fields Summary

| Object | Custom Fields | Purpose |
|--------|---------------|---------|
| StnryAssetCrbnFtprnt | 1 field | Is_Estimated__c only |
| AnnualEmssnInventory | 2 fields | Is_Estimated__c, Prior_Year_Reference__c |
| EmployeeDevelopmentSum | 1 field | Is_Estimated__c only |
| OrgIncidentSummary | 1 field | Evidence_Complete__c formula |
| DocumentClause | 5 fields | Fluctuation tracking metadata |
| Quarterly_KPI_Summary__c | 68 fields | 60 KPIs + core fields + formulas |
| Quarterly_KPI_Qualitative__c | 8 fields | Core linking fields |
| KPI_Definition__c | 12 fields | Metadata fields |

**Total Custom Fields: ~98 (down from 120+)**

---

### Flows Summary

| Flow | Purpose | Status |
|------|---------|--------|
| `Auto_Create_Quarterly_Periods` | Generate periods | ✅ Retained |
| `Detect_Fluctuations_Create_DocumentClause` | Fluctuation detection | ✅ Simplified |
| `KPI_Submission_Validation` | Validate submissions | ✅ Retained |
| `Aggregate_Platform_to_Group` | Roll up to group | ✅ Simplified (uses Account) |
| `Calculate_Quarterly_KPIs` | KPI calculations | ✅ Retained |
| ~~`Link_Employee_Dev_to_Carbon_Footprint`~~ | Auto-linking | ❌ Optional (Phase 3) |

**Total Flows: 5 core flows**

---

## Benefits of Simplified Approach

### Technical Benefits

✅ **Fewer Objects to Maintain**
- 6 custom objects vs 8
- Reduced governance overhead
- Simpler org architecture

✅ **Leverage Standard Functionality**
- Account hierarchy (built-in)
- DocumentClause (already in NZC)
- Standard relationships (no custom lookups)

✅ **Better Performance**
- Fewer custom fields = faster queries
- Standard indexes on Account relationships
- Less formula field complexity

✅ **Easier Upgrades**
- Fewer customizations to check during releases
- Less breaking change risk
- Standard features get automatic enhancements

---

### Business Benefits

✅ **Lower Cost**
- $58-83K vs $82-117K (30% savings)
- 5 months vs 7 months (28% faster)
- Lower annual maintenance

✅ **Easier to Understand**
- Analysts work with familiar DocumentClause
- Account hierarchy is intuitive
- Less training needed

✅ **More Flexible**
- Easy to add new platforms (just add Account)
- Easy to reorganize (change Account.ParentId)
- DocumentClause supports rich formatting

✅ **Better Audit Trail**
- DocumentClause has built-in versioning
- All fluctuation explanations in one place
- Information Library search finds everything

---

## Migration from v2.0 to v2.1 (If Needed)

If you've already started implementing v2.0, here's how to simplify:

### Step 1: Migrate Fluctuation Data

```sql
-- Create DocumentClause for each Data_Fluctuation_Alert__c
FOR EACH alert IN Data_Fluctuation_Alert__c:
  CREATE DocumentClause:
    - Name = alert.Name
    - ClauseType = "Fluctuation Explanation"
    - ClauseText = alert.Explanation__c
    - Variance_Percent__c = alert.Variance_Percent__c
    - Change_Category__c = alert.Change_Category__c
    - Investigation_Status__c = alert.Investigation_Status__c
    - Related_Emission_Record_Id__c = alert.Related_AEI__c OR alert.Related_Carbon_Footprint__c
    - Auto_Flagged_Date__c = alert.Auto_Flagged_Date__c

-- Delete Data_Fluctuation_Alert__c object
```

### Step 2: Remove Custom Platform Fields

```sql
-- Update Quarterly_KPI_Summary__c records
UPDATE Quarterly_KPI_Summary__c
SET Account__c = Platform__c
WHERE Platform__c IS NOT NULL

-- Remove field: Platform__c
-- Remove field: Reporting_Level__c
-- Remove field: Parent_Group_Summary__c
```

### Step 3: Update Formulas

```apex
-- Replace Platform__c references with Account__c
-- Replace Reporting_Level__c checks with Account__r.RecordType
-- Update any reports and dashboards
```

**Estimated Migration Effort:** 1-2 sprints

---

## Conclusion

By leveraging Net Zero Cloud's **existing standard capabilities**, we've achieved:

✅ **30% cost reduction** ($58-83K vs $82-117K)  
✅ **28% faster implementation** (5 months vs 7 months)  
✅ **Simpler architecture** (6 objects vs 8, 98 fields vs 120+)  
✅ **Easier maintenance** ($10-15K/year savings)  
✅ **Better use of platform** (DocumentClause, Account hierarchy)

**The simplified solution delivers the same functionality with:**
- Fewer custom objects
- Fewer custom fields
- Less code to maintain
- More leverage of standard NZC features
- Better long-term maintainability

**Next Steps:**
1. Review simplified architecture with stakeholders
2. Validate Account hierarchy approach
3. Test DocumentClause for fluctuation explanations
4. Begin Phase 1 implementation

---

## Document Updates

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | 2026-02-11 | Initial architecture |
| 2.0 | 2026-02-11 | Added data quality, 60 ESG KPIs |
| 2.1 | 2026-02-11 | **Simplified: DocumentClause for fluctuations, Account for platforms** |

---

*This simplified approach is **recommended** over v2.0 for most implementations.*
