# Net Zero Cloud Quarterly KPI Architecture - UPDATED WITH DATA QUALITY & KPI MANAGEMENT
## Cross-Domain Integration with Enhanced Data Quality, Evidence Management, and Platform-Level KPIs

**Document Version:** 2.0 (Updated)  
**Date:** February 11, 2026  
**Purpose:** Architecture and data model customizations for quarterly KPI reporting with data quality validation and platform-level ESG KPIs

---

## Table of Contents
1. [Executive Summary](#executive-summary)
2. [New Requirements Integration](#new-requirements-integration)
3. [Updated Architecture Overview](#updated-architecture-overview)
4. [Enhanced Data Model Customizations](#enhanced-data-model-customizations)
5. [Data Quality & Validation Framework](#data-quality--validation-framework)
6. [ESG KPI Management Framework](#esg-kpi-management-framework)
7. [Platform vs Group-Level Reporting](#platform-vs-group-level-reporting)
8. [Updated Implementation Roadmap](#updated-implementation-roadmap)

---

## Executive Summary

### Updated Business Objectives
Enable comprehensive quarterly KPI reporting that bridges environmental, social, governance, and disclosure data **WITH**:
- ✅ **Data Quality Management**: Estimated vs. measured data tracking, evidence attachments
- ✅ **Automated Validation**: YoY fluctuation detection with configurable thresholds
- ✅ **Platform-Level KPIs**: ~60 ESG KPIs across platforms (investment, HR, finance, infosec)
- ✅ **Qualitative + Quantitative**: Both numeric and narrative KPI support
- ✅ **Multi-Level Reporting**: Platform-level entry with group-level consolidation
- ✅ **Evidence-Based Reporting**: Document attachments linked to data entries

### Key Enhancement Areas

**From Previous Architecture:**
- Cross-domain quarterly reporting
- Environmental, social, governance integration
- Materiality tracking

**NEW Additions (from Current State Data Analysis):**
- Data quality flags and validation
- Evidence management (file attachments)
- Fluctuation detection and explanation tracking
- 60+ ESG KPI definitions with quarterly entry workflow
- Platform-specific vs. group-level KPI distinction
- Qualitative KPI support via Document Clauses
- Intensity metrics (emissions per revenue, energy per employee)

---

## New Requirements Integration

### Requirements Mapping to NZC Objects

Based on your guidance:
- **"Platform" references** → Managed via `Account` object (platforms as child accounts) + `AnnualEmssnInventory`
- **Quantitative KPIs** → Custom fields on existing NZC objects
- **Qualitative KPIs** → `DocumentClause` records in Information Library

### User Stories Addressed

#### 2. Data Quality & Validation

| User Story | NZC Implementation |
|------------|-------------------|
| **US-014**: Flag Estimated vs. Measured | Custom field `Is_Estimated__c` on emissions objects |
| **US-015**: Centralize Evidence | Salesforce Files/ContentDocument linked to records |
| **US-016**: Document Fluctuations | Custom fields `Fluctuation_Explanation__c` + `Change_Category__c` |
| **US-080**: Detect YoY Fluctuations | Flow automation + custom object `Data_Fluctuation_Alert__c` |

#### 3. ESG KPI Management

| User Story | NZC Implementation |
|------------|-------------------|
| **US-018/US-081**: Enter KPIs Quarterly | Custom fields on `Quarterly_KPI_Summary__c` (quantitative) + DocumentClause (qualitative) |
| **US-082**: Platform-Specific KPIs | Account hierarchy + field `Reporting_Level__c` |
| **US-083**: Qualitative + Quantitative | Hybrid approach: Numbers in custom objects, narratives in DocumentClause |
| **US-092**: Group vs. Platform Level | Field `Reporting_Level__c` (Group/Platform/Both) |
| **US-098**: Group-Level External Reporting | Formula fields + filtered reports |
| **US-063**: Emissions Intensity per Revenue | Formula field on `Quarterly_KPI_Summary__c` |
| **US-065**: Energy per Employee | Formula field on `Quarterly_KPI_Summary__c` |

---

## Updated Architecture Overview

### Four-Layer Architecture (Enhanced)

```
┌────────────────────────────────────────────────────────────────────┐
│                 LAYER 4: REPORTING & DISCLOSURE                    │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐           │
│  │ Platform-    │  │ Group-Level  │  │ External     │           │
│  │ Level        │  │ Internal     │  │ Disclosure   │           │
│  │ Dashboards   │  │ Reports      │  │ Reports      │           │
│  └──────────────┘  └──────────────┘  └──────────────┘           │
└────────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌────────────────────────────────────────────────────────────────────┐
│           LAYER 3: DATA QUALITY & VALIDATION                       │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │  Data_Fluctuation_Alert__c (NEW)                           │  │
│  │  - Automated YoY variance detection                        │  │
│  │  - Threshold-based flagging (±20%)                         │  │
│  │  - Explanation tracking                                     │  │
│  └────────────────────────────────────────────────────────────┘  │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │  Evidence Management (ContentDocument Links)                │  │
│  │  - Attached to emission records                            │  │
│  │  - Searchable and filterable                               │  │
│  └────────────────────────────────────────────────────────────┘  │
└────────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌────────────────────────────────────────────────────────────────────┐
│          LAYER 2: QUARTERLY KPI AGGREGATION (Enhanced)             │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │       Quarterly_KPI_Summary__c (ENHANCED)                  │  │
│  │  - Environmental + Social + Governance metrics             │  │
│  │  - Platform-level and Group-level aggregation              │  │
│  │  - Data quality indicators                                 │  │
│  │  - Intensity metrics (per revenue, per employee)           │  │
│  │  - 60+ quantitative KPI fields                             │  │
│  └────────────────────────────────────────────────────────────┘  │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │       Quarterly_KPI_Qualitative__c (NEW)                   │  │
│  │  - Links to DocumentClause for narrative KPIs              │  │
│  │  - Platform-specific qualitative responses                 │  │
│  │  - Linked to Quarterly_Reporting_Period__c                 │  │
│  └────────────────────────────────────────────────────────────┘  │
└────────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌────────────────────────────────────────────────────────────────────┐
│           LAYER 1: CROSS-DOMAIN JUNCTION OBJECTS                   │
│  (Same as previous architecture)                                   │
│  - Environmental_Social_Link__c                                    │
│  - Materiality_Impact_Link__c                                      │
└────────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌────────────────────────────────────────────────────────────────────┐
│         BASE LAYER: NZC STANDARD OBJECTS (Enhanced Fields)         │
│                                                                     │
│  Environmental (with data quality fields)                          │
│  ├─ StnryAssetCrbnFtprnt + Is_Estimated__c                        │
│  ├─ AnnualEmssnInventory + Fluctuation_Explanation__c             │
│  └─ EmissionsAllocation                                            │
│                                                                     │
│  Social/Governance (with data quality fields)                      │
│  ├─ EmployeeDevelopmentSum + Is_Estimated__c                      │
│  └─ OrgIncidentSummary + Evidence_Attached__c                     │
│                                                                     │
│  Disclosure (leveraged for qualitative KPIs)                       │
│  ├─ DocumentClause (qualitative KPI responses)                    │
│  └─ MaterialityTopic                                               │
│                                                                     │
│  Platform Management                                                │
│  ├─ Account (platform hierarchy)                                  │
│  └─ DisclsReportingPeriod                                          │
└────────────────────────────────────────────────────────────────────┘
```

---

## Enhanced Data Model Customizations

### NEW Custom Object 1: Data_Fluctuation_Alert__c

**Purpose:** Track and manage year-over-year data fluctuations (US-080)

```apex
Object: Data_Fluctuation_Alert__c
Label: Data Fluctuation Alert
Plural Label: Data Fluctuation Alerts

Fields:
- Name (Auto-number: DFA-{00000})

// Link to source record
- Related_Carbon_Footprint__c (Lookup: StnryAssetCrbnFtprnt)
- Related_AEI__c (Lookup: AnnualEmssnInventory)
- Related_Employee_Dev__c (Lookup: EmployeeDevelopmentSum)
- Related_Incident__c (Lookup: OrgIncidentSummary)

// Fluctuation details
- Current_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Prior_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Current_Value__c (Number: 18,2)
- Prior_Value__c (Number: 18,2)
- Variance_Percent__c (Percent: Formula = (Current - Prior) / Prior * 100)
- Variance_Absolute__c (Number: Formula = Current - Prior)

// Categorization
- Scope__c (Picklist: Scope 1, Scope 2, Scope 3, Energy, Social, Governance)
- Platform__c (Lookup: Account)
- Country__c (Text: 100)
- Emission_Source_Type__c (Text: 100)

// Threshold and flagging
- Threshold_Percent__c (Percent: Default 20%)
- Is_Flagged__c (Checkbox: Formula = ABS(Variance_Percent__c) >= Threshold_Percent__c)
- Flag_Reason__c (Formula: if variance > 0: "Significant Increase", else "Significant Decrease")

// Investigation and explanation
- Investigation_Status__c (Picklist: New, Under Investigation, Explained, Escalated, Closed)
  Default: New
- Explanation__c (Long Text Area: 32000)
- Change_Category__c (Picklist: Structural Change, Methodology Change, Data Quality Issue, Business Growth, Other)
- Explanation_Provided_By__c (Lookup: User)
- Explanation_Date__c (Date)
- Reviewed_By__c (Lookup: User)
- Review_Date__c (Date)

// Audit trail
- Auto_Flagged_Date__c (Date/Time)
- Acknowledged__c (Checkbox)
- Visible_In_Disclosure__c (Checkbox: determines if explanation appears in external reports)

Validation Rules:
- At least one Related_* field must be populated
- If Investigation_Status__c = "Explained", then Explanation__c is required
- If Investigation_Status__c = "Closed", then Reviewed_By__c is required

Workflow:
- Auto-create when variance exceeds threshold (Flow)
- Send email alert to ESG Analyst when created
- Prevent period close if any flagged alerts are not "Explained" or "Closed"
```

### NEW Custom Object 2: Quarterly_KPI_Qualitative__c

**Purpose:** Link DocumentClause (qualitative KPI responses) to quarterly periods and platforms

```apex
Object: Quarterly_KPI_Qualitative__c
Label: Quarterly KPI Qualitative Response
Plural Label: Quarterly KPI Qualitative Responses

Fields:
- Name (Auto-number: QKPIQ-{00000})

// Links
- Quarterly_Reporting_Period__c (Master-Detail: Quarterly_Reporting_Period__c) *Required*
- Document_Clause__c (Lookup: DocumentClause) *Required*
  Description: Links to the narrative response stored as a Document Clause
- KPI_Definition__c (Lookup: KPI_Definition__c)
  Description: Links to the KPI metadata (which KPI this answers)

// Platform and reporting level
- Platform__c (Lookup: Account)
  Description: Which platform this response is for (null = group level)
- Reporting_Level__c (Picklist: Group, Platform)
  Description: Is this a group-level or platform-specific response

// Submission tracking
- Submitted_By__c (Lookup: User)
- Submission_Date__c (Date/Time)
- Last_Modified_By_User__c (Lookup: User)
- Last_Modified_Date_User__c (Date/Time)

// Status
- Submission_Status__c (Picklist: Draft, Submitted, Under Review, Approved, Rejected)
  Default: Draft
- Reviewer__c (Lookup: User)
- Review_Date__c (Date)
- Review_Comments__c (Long Text Area)

// For external disclosure
- Include_In_External_Report__c (Checkbox)
  Description: Should this qualitative response be included in external disclosures

Unique Index: Quarterly_Reporting_Period__c + KPI_Definition__c + Platform__c

Validation Rules:
- If Reporting_Level__c = "Platform", then Platform__c is required
- If Submission_Status__c = "Submitted", cannot edit Document_Clause__c (must reject and resubmit)
- Cannot change Quarterly_Reporting_Period__c after submission
```

### ENHANCED Object: Quarterly_KPI_Summary__c

**New fields added for US-018, US-063, US-065, US-092:**

```apex
// Previous fields remain (Total_Scope1_Emissions__c, Total_Employee_Count__c, etc.)

// NEW: Platform and Reporting Level Management
- Platform__c (Lookup: Account)
  Description: Which platform this summary represents (null = group consolidated)
  
- Reporting_Level__c (Picklist: Platform, Group, Consolidated)
  Description: Is this platform-level data or group-level aggregation
  
- Parent_Group_Summary__c (Lookup: Quarterly_KPI_Summary__c)
  Description: For platform summaries, link to the group consolidated summary
  
- Is_External_Disclosure_View__c (Checkbox)
  Description: Is this the version used for external reporting (only group-level)

// NEW: Data Quality Indicators
- Estimated_Data_Percentage__c (Percent)
  Formula: Count of estimated records / Total records * 100
  
- Has_Missing_Evidence__c (Checkbox)
  Formula: TRUE if any linked records lack evidence attachments
  
- Unresolved_Fluctuations_Count__c (Number: Roll-up Summary)
  Counts Data_Fluctuation_Alert__c where Investigation_Status__c != "Closed"
  
- Data_Quality_Score__c (Number: 0-100)
  Formula: Weighted score based on:
    - Estimated % (lower is better)
    - Evidence completeness
    - Fluctuations explained

// NEW: Intensity Metrics (US-063, US-065)
- Revenue_Amount__c (Currency)
  Description: Revenue for the period (sourced from Finance)
  
- Revenue_Source__c (Text: 255)
  Description: Where revenue figure came from (for audit trail)
  
- Revenue_Last_Updated__c (Date)
  Description: When revenue was last updated
  
- Emissions_Intensity_Per_Revenue__c (Number: 10,4)
  Formula: (Total_Scope1_Emissions_tCO2e__c + Total_Scope2_Emissions_tCO2e__c + Total_Scope3_Emissions_tCO2e__c) / (Revenue_Amount__c / 1000000)
  Label: Emissions Intensity (tCO2e per £m Revenue)
  
- Energy_Intensity_Per_Employee__c (Number: 10,2)
  Formula: Total_Energy_Consumption_kWh__c / Total_Employee_Count__c
  Label: Energy Intensity (kWh per Employee)
  
// NEW: 60 ESG KPI Fields (Quantitative)
// Investment KPIs
- KPI_Inv_01_Portfolio_SDG_Exposure_Pct__c (Percent)
  Label: % of portfolio exposed to solutions addressing SDGs
  
- KPI_Inv_02_ESG_Exclusions_Count__c (Number)
  Label: Number of investments excluded on ESG grounds
  
- KPI_Inv_03_PRI_Training_Completion_Pct__c (Percent)
  Label: PRI training completion %

// HR KPIs  
- KPI_HR_01_Total_Headcount__c (Number)
  Label: Total number of employees (physical headcount)
  
- KPI_HR_02_Total_FTE__c (Number)
  Label: Total FTE
  
- KPI_HR_03_Net_FTE_Change_MA__c (Number)
  Label: Net change in FTEs due to Mergers & Acquisitions
  
- KPI_HR_04_Absenteeism_Days__c (Number)
  Label: Absenteeism rate (no of days)
  
- KPI_HR_05_Absenteeism_Pct__c (Percent)
  Label: Absenteeism % of days vs headcount
  
- KPI_HR_06_Onboarded_Via_Acquisition__c (Number)
  Label: Number of employees onboarded via new acquisition
  
- KPI_HR_07_JAE_Beneficiaries__c (Number)
  Label: Total beneficiaries of JAE programme
  
- KPI_HR_08_Arrow_Volunteers_JAE__c (Number)
  Label: Number of Arrow volunteers (JAE)
  
- KPI_HR_09_Total_Volunteers__c (Number)
  Label: Total number of Arrow volunteers
  
- KPI_HR_10_Revenue_Donated_Amount__c (Currency)
  Label: Amount of revenue donated
  
- KPI_HR_11_Revenue_Donated_Pct__c (Percent)
  Label: % of revenue donated

// Finance KPIs
- KPI_Fin_01_Tax_Paid_GBP__c (Currency)
  Label: Tax paid £000

// InfoSec/Platform KPIs
- KPI_IS_01_Total_Customers__c (Number)
  Label: Total number of customers
  
- KPI_IS_02_Customer_NPS__c (Number: -100 to 100)
  Label: Customer Net Promoter Score
  
- KPI_IS_03_NPS_CSAT_Requested__c (Number)
  Label: NPS / CSAT requested
  
- KPI_IS_04_NPS_CSAT_Response_Rate__c (Percent)
  Label: NPS / CSAT response rate
  
- KPI_IS_05_Total_Calls__c (Number)
  Label: Total calls
  
- KPI_IS_06_Reportable_Data_Breaches__c (Number)
  Label: Reportable data breaches
  
- KPI_IS_07_Policies_Out_Of_Date__c (Number)
  Label: Number of security / data protection policies out of date
  
- KPI_IS_08_Phishing_Test_Fail_Pct__c (Percent)
  Label: % of users that failed last phishing test
  
- KPI_IS_09_Cyber_Security_Incidents__c (Number)
  Label: Reportable cyber security incidents

// Governance KPIs (in addition to existing incident fields)
- KPI_Gov_01_Excom_Succession_Plans__c (Checkbox)
  Label: Development & Succession Plans in place for all Excom
  
- KPI_Gov_02_Health_Safety_Policy_Date__c (Date)
  Label: Health & Safety Policy - date of last update

// Note: Additional KPIs can be added as custom fields following naming pattern KPI_[Category]_[Number]_[ShortDescription]__c
// Total target: 60 quantitative KPI fields

Validation Rules:
- If Reporting_Level__c = "Group", then Platform__c must be null
- If Is_External_Disclosure_View__c = true, then Reporting_Level__c must be "Group"
- Revenue_Amount__c is required if Emissions_Intensity_Per_Revenue__c is accessed
```

### ENHANCED Standard NZC Objects - New Fields

#### On StnryAssetCrbnFtprnt

```apex
// Data Quality Fields (US-014, US-015)
- Is_Estimated__c (Checkbox)
  Label: Is Estimated Data
  Help Text: Check if this carbon footprint is based on estimated rather than measured data
  Default: false
  
- Estimation_Method__c (Long Text Area: 1000)
  Label: Estimation Method
  Help Text: Describe the method used for estimation
  
- Evidence_Attached_Count__c (Number: Roll-up Summary)
  Label: Number of Evidence Documents
  Counts ContentDocumentLink records
  
- Has_Evidence__c (Formula: Checkbox)
  Formula: Evidence_Attached_Count__c > 0
  
// Fluctuation Management (US-016, US-080)
- Fluctuation_Explanation__c (Long Text Area: 32000)
  Label: Explanation for Emission Changes
  Help Text: Explain significant changes from prior period (e.g., office merger, new lease)
  
- Fluctuation_Change_Category__c (Picklist)
  Values: Structural Change, Methodology Change, Data Quality Issue, Business Growth, Facility Expansion, Facility Closure, Other
  
- Has_Flagged_Fluctuations__c (Formula: Checkbox)
  Formula: VLOOKUP to Data_Fluctuation_Alert__c where Related_Carbon_Footprint__c = this record AND Is_Flagged__c = true
  
// Quarterly Period (from previous architecture)
- Quarterly_Reporting_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Quarterly_KPI_Summary__c (Lookup: Quarterly_KPI_Summary__c)

Page Layout Changes:
- Add new "Data Quality" section with estimated/evidence fields
- Add new "Fluctuation Analysis" section with explanation fields
- Add related list for Data_Fluctuation_Alert__c
- Add related list for ContentDocuments (Evidence Files)
```

#### On AnnualEmssnInventory

```apex
// Platform Management (US-082, US-092)
- Platform__c (Lookup: Account)
  Label: Platform
  Help Text: Specific platform/business unit this inventory belongs to
  Filter: RecordType = "Platform" OR RecordType = "Business Unit"
  
- Reporting_Level__c (Picklist)
  Values: Group, Platform, Both
  Default: Group
  Label: Reporting Level
  
- Is_Platform_Specific_Methodology__c (Checkbox)
  Label: Platform-Specific Methodology
  Help Text: Indicates this platform uses a different methodology than group standard

// Data Quality
- Is_Estimated__c (Checkbox)
- Estimation_Methodology__c (Long Text Area: 1000)
- Evidence_Attached_Count__c (Number: Roll-up Summary)

// Fluctuation Management
- Fluctuation_Explanation__c (Long Text Area: 32000)
- Fluctuation_Change_Category__c (Picklist)
- Prior_Year_Reference__c (Lookup: AnnualEmssnInventory)
  Label: Prior Year Inventory
  Help Text: Link to last year's inventory for comparison
  
- YoY_Total_Emissions_Variance_Pct__c (Formula: Percent)
  Formula: IF(NOT(ISBLANK(Prior_Year_Reference__c)),
    (TotalEmissions - Prior_Year_Reference__r.TotalEmissions) / Prior_Year_Reference__r.TotalEmissions,
    NULL)
```

#### On EmployeeDevelopmentSum

```apex
// Data Quality
- Is_Estimated__c (Checkbox)
  Label: Is Estimated Headcount
  
- Headcount_Source__c (Text: 255)
  Label: Headcount Data Source
  Help Text: Where employee count came from (HRIS, manual count, etc.)

// Platform Management
- Platform__c (Lookup: Account)
  Filter: RecordType = "Platform"
```

#### On OrgIncidentSummary

```apex
// Evidence Management
- Evidence_Attached_Count__c (Number: Roll-up Summary)
- Evidence_Complete__c (Formula: Checkbox)
  Formula: Evidence_Attached_Count__c > 0
  Label: Evidence Attached
  
- Investigation_Report_Link__c (URL)
  Label: Investigation Report Link

// Platform Management
- Platform__c (Lookup: Account)
```

### ENHANCED Object: KPI_Definition__c

**Purpose:** Metadata for all 60+ ESG KPIs (US-018, US-081, US-092)

```apex
Object: KPI_Definition__c
Label: KPI Definition
Plural Label: KPI Definitions

Fields:
- Name (Text: KPI title)
- KPI_Code__c (Unique External ID: "KPI_HR_01", "KPI_Inv_02", etc.)

// KPI Metadata
- Category__c (Picklist: Investment, HR, Finance, InfoSec, Platform, Governance, Environmental, Social)
- Sub_Category__c (Text: 100)
- Description__c (Long Text Area: 5000)
  Description: Full definition of what this KPI measures
  
- Calculation_Method__c (Long Text Area: 5000)
  Description: How to calculate this KPI
  
- Unit_of_Measure__c (Text: 50)
  Examples: "Count", "%", "£000", "tCO2e", "kWh"

// Data Type and Storage
- Data_Type__c (Picklist: Quantitative, Qualitative)
  *Required*
  
- Quantitative_Field_API_Name__c (Text: 255)
  Description: If quantitative, which field on Quarterly_KPI_Summary__c stores the value
  Example: "KPI_HR_01_Total_Headcount__c"
  
- Uses_Document_Clause__c (Checkbox)
  Description: If qualitative, stores response as DocumentClause
  Default: FALSE (auto-checked if Data_Type = Qualitative)

// Reporting Level (US-092)
- Reporting_Level__c (Picklist: Group, Platform, Both) *Required*
  Description: Who reports this KPI
  
- Allow_Platform_Specific_Methodology__c (Checkbox)
  Description: Different platforms can use different methods (e.g., NPS calculation)
  
- Auto_Aggregate_To_Group__c (Checkbox)
  Description: Should platform values automatically roll up to group total
  Default: TRUE (FALSE for KPIs like NPS which don't aggregate)

// Submission Rules
- Is_Mandatory__c (Checkbox)
  Description: Must be completed before quarterly submission
  
- Quarterly_Submission_Required__c (Checkbox)
  Default: TRUE
  
- Assigned_Platforms__c (Multi-select Picklist or Long Text)
  Description: Which platforms must report this (can be "All" or specific list)
  
// External Reporting
- Include_In_TDR__c (Checkbox)
  Label: Include in Taskforce on Diversity Report
  
- Include_In_ESG_Committee__c (Checkbox)
  Label: Include in ESG Committee Reports
  
- Include_In_External_Disclosure__c (Checkbox)
  Label: Include in External Sustainability Reports
  
- Disclosure_Standards__c (Multi-select Picklist)
  Values: GRI, SASB, TCFD, CDP, CSRD, SECR, Other
  
// Links
- Related_Materiality_Topic__c (Lookup: MaterialityTopic)
- Related_NZC_Object__c (Picklist: StnryAssetCrbnFtprnt, AnnualEmssnInventory, EmployeeDevelopmentSum, OrgIncidentSummary, Other)

// Versioning and Audit
- Version__c (Number: 2,0)
  Description: Definition version (increments when methodology changes)
- Effective_Date__c (Date)
- Last_Reviewed_Date__c (Date)
- Reviewed_By__c (Lookup: User)
- Active__c (Checkbox)
  Default: TRUE

Page Layouts:
- "KPI Definition Detail" with all fields
- "Quick Entry View" for Business Owners showing only: Name, Description, Unit, Data Type
```

---

## Data Quality & Validation Framework

### Automated Fluctuation Detection (US-080)

**Flow Name:** `Detect_YoY_Fluctuations`  
**Trigger:** Scheduled (weekly) + Record-Triggered (when quarterly period is closed)

```
Flow Logic:

1. Get Records: Recently closed Quarterly_Reporting_Period__c
   Filter: Period_Status__c = "Closed"
   AND End_Date__c within last 7 days

2. Loop: For each closed period
   
   3. Get Prior Period:
      - Query Quarterly_Reporting_Period__c where:
        - Fiscal_Year__c = Current - 1 (if Q1-Q4)
        - Quarter__c = Same quarter
   
   4. Query Current Period Data:
      - StnryAssetCrbnFtprnt
      - AnnualEmssnInventory
      - EmployeeDevelopmentSum
      - OrgIncidentSummary
   
   5. Query Prior Period Data (same objects)
   
   6. Loop: Compare each current record to prior year equivalent
      
      7. Calculate Variance:
         - Variance_Pct = (Current - Prior) / Prior * 100
      
      8. Decision: Is ABS(Variance_Pct) >= 20%?
         
         YES:
           9a. Get Existing Alert:
              - Query Data_Fluctuation_Alert__c
              - Filter: Same record + same periods
           
           9b. Decision: Alert exists?
              - NO: Create new Data_Fluctuation_Alert__c
                - Set Is_Flagged__c = TRUE
                - Set Investigation_Status__c = "New"
                - Set all variance fields
              - YES: Update existing
                - Recalculate variance
                - Set Is_Flagged__c = TRUE if still above threshold
         
         NO:
           9c. Check if alert exists and mark as "Closed" (no longer flagged)

10. Send Email Alert:
    - To: ESG Analysts
    - Subject: "New Data Fluctuations Detected - Q[X] [Year]"
    - Body: List of all newly flagged records
    - Include link to Data_Fluctuation_Alert__c list view

11. Create Task:
    - Assigned to: ESG Analyst
    - Subject: "Review and explain [X] data fluctuations"
    - Priority: High
    - Due Date: 7 days from creation
```

### Evidence Management Integration (US-015)

**Implementation:** Leverage Salesforce Files (ContentDocument)

**Custom Component:** Lightning Web Component "Evidence Uploader"

```javascript
// evidence-uploader.js
import { LightningElement, api } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class EvidenceUploader extends LightningElement {
    @api recordId;  // The emission record (StnryAssetCrbnFtprnt, etc.)
    @api objectApiName;
    
    acceptedFormats = ['.pdf', '.png', '.jpg', '.jpeg', '.xlsx', '.csv', '.doc', '.docx'];
    
    handleUploadFinished(event) {
        const uploadedFiles = event.detail.files;
        const fileNames = uploadedFiles.map(file => file.name).join(', ');
        
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Evidence Uploaded',
                message: `${uploadedFiles.length} file(s) uploaded: ${fileNames}`,
                variant: 'success'
            })
        );
        
        // Refresh the page to update Evidence_Attached_Count__c
        eval("$A.get('e.force:refreshView').fire();");
    }
}
```

**Page Layout Configuration:**
- Add "Files" related list to all emission objects
- Add custom "Evidence Uploader" LWC to page layouts
- Add "Evidence Complete" indicator (green checkmark if Has_Evidence__c = TRUE)

### Data Quality Dashboard

**Dashboard Name:** "Data Quality & Validation Dashboard"

**Components:**
1. **Metric:** Total Flagged Fluctuations (count where Investigation_Status__c != "Closed")
2. **Gauge:** Data Quality Score (average across all Quarterly_KPI_Summary__c)
3. **Table:** Top 10 Unresolved Fluctuations (sorted by Variance_Percent__c)
4. **Donut Chart:** Fluctuations by Change Category
5. **Bar Chart:** Estimated vs. Measured Data (% estimated by object type)
6. **Table:** Records Missing Evidence (where Has_Evidence__c = FALSE)
7. **Line Chart:** Data Quality Score Trend (by quarter)

---

## ESG KPI Management Framework

### Quarterly KPI Entry Workflow (US-081)

**User Experience:** Business Owners enter KPIs via custom Lightning Page

**Custom Lightning Page:** "Quarterly KPI Submission"

**Access Control:**
- Permission Set: "Platform KPI Submitter"
- Visibility: Business Owners see only their platform's KPIs
- Implemented via: Sharing rules on Account + filter on KPI_Definition__c

**Page Sections:**

```
1. Header: "Q[X] [Year] KPI Submission - [Platform Name]"
   - Shows submission deadline
   - Shows submission status (Not Started / In Progress / Submitted)

2. Quantitative KPIs Section:
   - Dynamic form generated from KPI_Definition__c
   - For each quantitative KPI assigned to this platform:
     * KPI Name and Description
     * Unit of measure
     * Input field (number/percent/currency based on unit)
     * "Mark as Estimated" checkbox
     * "Attach Evidence" button
   - Save Draft / Submit buttons

3. Qualitative KPIs Section:
   - For each qualitative KPI assigned to this platform:
     * KPI Name and Description
     * Rich text editor (links to DocumentClause creation)
     * Character count
     * "Attach Evidence" button
   - Save Draft / Submit buttons

4. Summary Section:
   - Progress bar: X of Y KPIs completed
   - List of incomplete mandatory KPIs
   - Submit All button (disabled if incomplete)

5. Audit Trail Section:
   - Last saved by: [User] on [Date]
   - Submission history (if previously submitted)
```

**Flow:** `KPI_Submission_Workflow`

```
Trigger: When "Submit All" is clicked

1. Validation:
   - Check all mandatory KPIs are filled
   - Check at least one evidence document per KPI (if required)
   
2. Decision: All validations passed?
   
   YES:
     3a. Update Quarterly_KPI_Summary__c:
         - Copy all KPI field values
         - Set Submission_Status__c = "Submitted"
         - Set Submitted_By__c = Current User
         - Set Submission_Date__c = NOW()
     
     3b. Create Quarterly_KPI_Qualitative__c records:
         - For each qualitative KPI
         - Link to DocumentClause
         - Set Submission_Status__c = "Submitted"
     
     3c. Send Email:
         - To: Business Owner (confirmation)
         - CC: ESG Team
         - Subject: "KPI Submission Received - Q[X] [Year] - [Platform]"
     
     3d. Create Task:
         - Assigned to: ESG Team Member
         - Subject: "Review KPI submission from [Platform]"
         - Related to: Quarterly_KPI_Summary__c
   
   NO:
     3e. Show Error:
         - List missing mandatory fields
         - Highlight incomplete KPIs in red
```

### Platform vs. Group-Level Aggregation (US-092, US-098)

**Account Hierarchy Setup:**

```
Arrow Global Group (RecordType: Group)
├── Platform: Investment (RecordType: Platform)
│   ├── ACO (RecordType: Business Unit)
│   ├── ALO (RecordType: Business Unit)
│   └── RE (RecordType: Business Unit)
├── Platform: HR (RecordType: Platform)
├── Platform: Finance (RecordType: Platform)
└── Platform: InfoSec (RecordType: Platform)
```

**Aggregation Flow:** `Aggregate_Platform_KPIs_to_Group`

```
Trigger: Scheduled (runs after submission deadline each quarter)

1. Get Records: All Platform-level Quarterly_KPI_Summary__c
   Filter: 
   - Quarterly_Reporting_Period__c = Current quarter
   - Reporting_Level__c = "Platform"
   - Submission_Status__c = "Submitted"

2. Group by: KPI_Definition__c

3. Loop: For each KPI

   4. Get KPI Definition:
      - Query KPI_Definition__c
      - Check Auto_Aggregate_To_Group__c
   
   5. Decision: Should auto-aggregate?
      
      YES (for KPIs like headcount, emissions):
        6a. Sum/Average platform values (based on KPI type)
        6b. Create or Update Group-level Quarterly_KPI_Summary__c:
            - Reporting_Level__c = "Group"
            - Platform__c = NULL
            - Set aggregated values
            - Is_External_Disclosure_View__c = TRUE
      
      NO (for KPIs like NPS which don't aggregate):
        6c. Store each platform value separately
        6d. Do NOT create group-level summary for this KPI
        6e. Mark KPI as "Platform-Reported Only"

7. Calculate Group-Level Intensity Metrics:
   - Emissions_Intensity_Per_Revenue__c (sum emissions / sum revenue)
   - Energy_Intensity_Per_Employee__c (sum energy / sum employees)

8. Set Is_External_Disclosure_View__c = TRUE
   - For the group-level summary
   - This view is used for external reports

9. Send Email:
   - To: ESG Team
   - Subject: "Group-Level KPI Aggregation Complete - Q[X] [Year]"
   - Attachment: PDF summary
```

### Qualitative KPI Management via DocumentClause (US-083)

**Implementation Strategy:**

Qualitative KPIs (narrative responses) are stored as `DocumentClause` records and linked via `Quarterly_KPI_Qualitative__c`.

**DocumentClause Structure:**

```
DocumentClause (Standard NZC Object)
Fields used:
- Name: Auto-generated (e.g., "KPI Response - HR - Health & Safety Policy")
- ClauseText: The actual qualitative response (rich text, up to 32K chars)
- ClauseType: "KPI Qualitative Response" (new picklist value)
- Version: Version number for tracking changes

Custom Fields to Add:
- KPI_Code__c (Text: 20)
  Example: "KPI_Gov_02"
  Links back to KPI_Definition__c
  
- Platform__c (Lookup: Account)
  Which platform this response is from
  
- Reporting_Period__c (Lookup: Quarterly_Reporting_Period__c)
  Which quarter this response is for
  
- Response_Status__c (Picklist: Draft, Submitted, Approved)
  
- Word_Count__c (Number: Formula)
  Formula: LEN(ClauseText) / 5 (approximate word count)
```

**Example Qualitative KPIs:**

1. **Health & Safety Policy Status** (KPI_Gov_02)
   - Question: "Describe updates to Health & Safety Policy this quarter"
   - Storage: DocumentClause.ClauseText
   - Entry: Rich text editor with 500-word limit

2. **Development & Succession Plans for Excom** (KPI_Gov_01)
   - Question: "Confirm Development & Succession Plans status and describe any updates"
   - Storage: DocumentClause.ClauseText
   - Entry: Yes/No checkbox + text explanation

3. **Whistleblowing Cases Summary** (from original Arrow HR data)
   - Question: "Summarize whistleblowing cases and resolutions this quarter"
   - Storage: DocumentClause.ClauseText
   - Entry: Rich text with table support

**Flow:** `Create_Qualitative_KPI_Response`

```
Trigger: When Business Owner clicks "Add Qualitative Response"

1. Get KPI Definition:
   - Query KPI_Definition__c
   - Get question text, character limits, etc.

2. Create DocumentClause:
   - Name = "KPI Response - " + KPI_Code + " - " + Quarter
   - ClauseType = "KPI Qualitative Response"
   - KPI_Code__c = from KPI_Definition__c
   - Platform__c = Current User's Platform
   - Reporting_Period__c = Current Quarter
   - Response_Status__c = "Draft"

3. Show Rich Text Editor:
   - Pre-populate with question
   - Show character/word count
   - Allow formatting (bold, italic, bullets, tables)

4. On Save:
   - Save DocumentClause.ClauseText
   - Create Quarterly_KPI_Qualitative__c:
     - Link to DocumentClause
     - Link to KPI_Definition__c
     - Link to Quarterly_Reporting_Period__c
     - Set Submitted_By__c

5. Allow Evidence Attachment:
   - Link Files to DocumentClause record
```

---

## Platform vs Group-Level Reporting

### Reporting Views (US-098)

**Two Separate Views:**

1. **Internal View (Platform Breakdown)**
   - Shows all platforms individually
   - Displays subsidiary-level detail
   - Used for: Internal management, TDR, ESG Committee
   - Filter: Is_External_Disclosure_View__c = FALSE

2. **External View (Group Consolidated)**
   - Shows only Arrow Global Group totals
   - No platform/subsidiary breakdown (except specific exceptions)
   - Used for: External sustainability reports, regulatory filings
   - Filter: Is_External_Disclosure_View__c = TRUE
   - Reporting_Level__c = "Group"

**Exception Handling:**

Some platform-specific metrics ARE disclosed externally (e.g., UK energy consumption for SECR):

```
Custom Object: External_Disclosure_Exception__c

Fields:
- KPI_Definition__c (Lookup)
- Platform__c (Lookup: Account)
- Include_In_External_Report__c (Checkbox)
- Disclosure_Reason__c (Text: e.g., "SECR Compliance")
- Reporting_Standard__c (Picklist: SECR, TCFD, GRI, etc.)
```

**Report Type:** "Quarterly KPIs - External Disclosure View"

```yaml
Primary Object: Quarterly_KPI_Summary__c
Filter Scope: 
  - Is_External_Disclosure_View__c = TRUE
  - OR External_Disclosure_Exception__c exists

Grouped By: Reporting Standard (SECR, TCFD, GRI, etc.)

Includes:
- All group-level KPIs
- Specific platform-level exceptions (flagged in External_Disclosure_Exception__c)
- Intensity metrics
- YoY comparisons

Excludes:
- All other platform breakdowns
- Internal-only KPIs
- Draft or unsubmitted data
```

### Intensity Metrics Calculation (US-063, US-065)

**Emissions Intensity per Revenue (tCO2e per £m revenue):**

```apex
// On Quarterly_KPI_Summary__c
Field: Emissions_Intensity_Per_Revenue__c (Formula Number 10,4)

Formula:
IF(
  Revenue_Amount__c > 0,
  (Total_Scope1_Emissions_tCO2e__c + Total_Scope2_Emissions_tCO2e__c + Total_Scope3_Emissions_tCO2e__c) / 
  (Revenue_Amount__c / 1000000),
  NULL
)

Applies to: Total emissions (all scopes)
Denominator: Revenue in £ millions
Source: Revenue_Amount__c (manually entered from Finance, with audit trail)
```

**Energy Intensity per Employee (kWh per employee):**

```apex
// On Quarterly_KPI_Summary__c
Field: Energy_Intensity_Per_Employee__c (Formula Number 10,2)

Formula:
IF(
  Total_Employee_Count__c > 0,
  Total_Energy_Consumption_kWh__c / Total_Employee_Count__c,
  NULL
)

Denominator: Average employee count for the reporting period
Source: Total_Employee_Count__c (aggregated from EmployeeDevelopmentSum)
Consistency: Same employee count used across all intensity metrics
```

**YoY Variance Display:**

```apex
// On Quarterly_KPI_Summary__c
Field: Intensity_Per_Revenue_YoY_Change__c (Formula Percent)

Formula:
IF(
  NOT(ISBLANK(Prior_Year_KPI_Summary__c)) && 
  Prior_Year_KPI_Summary__r.Emissions_Intensity_Per_Revenue__c > 0,
  (Emissions_Intensity_Per_Revenue__c - Prior_Year_KPI_Summary__r.Emissions_Intensity_Per_Revenue__c) /
  Prior_Year_KPI_Summary__r.Emissions_Intensity_Per_Revenue__c,
  NULL
)
```

**Dashboard Component:**

```
Component: "Intensity Metrics Card"
Type: Metric with comparison

Display:
┌─────────────────────────────────────┐
│ Emissions Intensity                 │
│ ───────────────────────────────────│
│ CRY: 12.5 tCO2e/£m                 │
│ LRY: 14.2 tCO2e/£m                 │
│ Change: -12.0% ↓ (Improvement)      │
│                                     │
│ Energy Intensity                    │
│ ───────────────────────────────────│
│ CRY: 3,450 kWh/employee            │
│ LRY: 3,680 kWh/employee            │
│ Change: -6.3% ↓ (Improvement)       │
└─────────────────────────────────────┘
```

---

## Updated Implementation Roadmap

### Phase 1: Foundation + Data Quality (Sprints 1-4)

**Sprint 1:**
- Create `Quarterly_Reporting_Period__c` object
- Create Q1-Q4 2026 periods
- Add lookup fields to existing NZC objects

**Sprint 2:**
- Create `Data_Fluctuation_Alert__c` object
- Add data quality fields to emissions objects:
  - `Is_Estimated__c`
  - `Fluctuation_Explanation__c`
  - `Evidence_Attached_Count__c`

**Sprint 3:**
- Build Flow: `Detect_YoY_Fluctuations`
- Create "Evidence Uploader" LWC
- Configure ContentDocument related lists
- Build Data Quality Dashboard

**Sprint 4:**
- Testing data quality features
- User training on evidence management
- Set up validation rules for estimated data

**Phase 1 Deliverables:**
- ✅ Quarterly period framework
- ✅ Data quality tracking
- ✅ Automated fluctuation detection
- ✅ Evidence management
- ✅ Data Quality Dashboard

---

### Phase 2: ESG KPI Framework (Sprints 5-8)

**Sprint 5:**
- Create `KPI_Definition__c` object
- Populate 60 KPI definitions from spreadsheet
- Add 60 quantitative KPI fields to `Quarterly_KPI_Summary__c`
- Set up Account hierarchy for platforms

**Sprint 6:**
- Create `Quarterly_KPI_Qualitative__c` object
- Enhance `DocumentClause` with KPI fields
- Build custom Lightning Page: "Quarterly KPI Submission"
- Configure permission sets for Business Owners

**Sprint 7:**
- Build Flow: `KPI_Submission_Workflow`
- Build Flow: `Aggregate_Platform_KPIs_to_Group`
- Build Flow: `Create_Qualitative_KPI_Response`
- Set up sharing rules for platform-level access

**Sprint 8:**
- Create report types for KPI reporting
- Build internal vs. external report views
- Configure intensity metric formulas
- Testing and UAT

**Phase 2 Deliverables:**
- ✅ 60 KPI definitions configured
- ✅ Quantitative KPI entry form
- ✅ Qualitative KPI via DocumentClause
- ✅ Platform-level submission workflow
- ✅ Group-level aggregation
- ✅ Internal and external report views

---

### Phase 3: Cross-Domain Integration (Sprints 9-11)

**Sprint 9:**
- Create `Environmental_Social_Link__c` junction
- Create `Materiality_Impact_Link__c` junction
- Build auto-linking flows

**Sprint 10:**
- Enhance `Quarterly_KPI_Summary__c` with cross-domain KPIs
- Calculate emissions per employee
- Calculate incident rates
- Link to prior periods for variance

**Sprint 11:**
- Build comprehensive KPI calculation service (Apex)
- Set up scheduled jobs for quarterly close
- Create executive dashboards

**Phase 3 Deliverables:**
- ✅ Cross-domain linking
- ✅ Combined environmental + social + governance KPIs
- ✅ Automated calculations
- ✅ Executive dashboards

---

### Phase 4: Reporting & Disclosure (Sprints 12-14)

**Sprint 12:**
- Create `External_Disclosure_Exception__c` object
- Build external disclosure report types
- Configure SECR-specific views

**Sprint 13:**
- Build materiality performance tracking
- Link KPI_Definition__c to MaterialityTopic
- Create materiality dashboard

**Sprint 14:**
- Final testing and UAT
- User training (ESG Team + Business Owners)
- Documentation
- Go-live preparation

**Phase 4 Deliverables:**
- ✅ External disclosure reports (group-level only)
- ✅ Platform-specific exception handling
- ✅ Materiality performance tracking
- ✅ Complete user documentation
- ✅ Trained users
- ✅ Production-ready system

---

## Summary of Enhancements

### Original Architecture (v1.0)
- Quarterly period framework
- Cross-domain linking (environmental + social + governance)
- Basic KPI calculations
- Materiality tracking

### Enhanced Architecture (v2.0) - ADDITIONS

**Data Quality & Validation:**
- ✅ Estimated vs. measured data flagging
- ✅ Evidence management (file attachments)
- ✅ Automated YoY fluctuation detection (±20% threshold)
- ✅ Explanation tracking with categorization
- ✅ Data quality scoring

**ESG KPI Management:**
- ✅ 60 quantitative KPI fields on `Quarterly_KPI_Summary__c`
- ✅ Qualitative KPI storage via `DocumentClause`
- ✅ Platform-specific vs. group-level KPI distinction
- ✅ Quarterly submission workflow for Business Owners
- ✅ Automated platform-to-group aggregation
- ✅ KPI metadata framework (`KPI_Definition__c`)

**Platform Management:**
- ✅ Account hierarchy for platforms
- ✅ Platform-level data entry
- ✅ Platform-specific methodologies
- ✅ Selective aggregation (some KPIs don't roll up)

**Reporting Views:**
- ✅ Internal view (platform breakdown)
- ✅ External view (group consolidated only)
- ✅ Exception handling for required platform disclosures (e.g., SECR)
- ✅ Intensity metrics (per revenue, per employee)
- ✅ YoY comparison views

### New Custom Objects Summary

| Object | Purpose | Records/Quarter |
|--------|---------|----------------|
| `Data_Fluctuation_Alert__c` | Track YoY variances needing explanation | 50-200 |
| `Quarterly_KPI_Qualitative__c` | Link DocumentClause to KPI framework | 20-40 |
| `External_Disclosure_Exception__c` | Platform-specific external disclosures | 5-10 |

### New Fields on Standard Objects

| Object | New Fields Added | Purpose |
|--------|-----------------|---------|
| `StnryAssetCrbnFtprnt` | 6 fields | Data quality + fluctuation tracking |
| `AnnualEmssnInventory` | 7 fields | Platform management + data quality |
| `EmployeeDevelopmentSum` | 3 fields | Data quality + platform |
| `OrgIncidentSummary` | 3 fields | Evidence + platform |
| `DocumentClause` | 4 fields | KPI qualitative responses |
| `Quarterly_KPI_Summary__c` | 65+ fields | 60 KPI fields + intensity metrics + data quality |

### Updated Cost Estimate (Option 2)

**Original Estimate:** $56-80K

**Updated Estimate with New Requirements:**

| Component | Original | Updated | Increase |
|-----------|----------|---------|----------|
| Configuration | $25-35K | $30-40K | +$5K |
| Custom Development | $15-20K | $25-35K | +$10-15K |
| Integration | $5-8K | $8-12K | +$3-4K |
| Training | $5-7K | $8-12K | +$3-5K |
| Documentation | $3-5K | $5-8K | +$2-3K |
| Testing & QA | $3-5K | $6-10K | +$3-5K |
| **TOTAL** | **$56-80K** | **$82-117K** | **+$26-37K** |

**Annual Maintenance:**
- Original: $23-35K/year
- Updated: $30-45K/year (+$7-10K)

**Updated Timeline:**
- Original: 12 sprints (6 months)
- Updated: 14 sprints (7 months) (+2 sprints)

**Updated ROI:**
- Time saved: 600 hours/quarter = 2,400 hours/year
- At $100/hour = $240,000/year saved
- Improved compliance value: $50,000/year
- Better decision-making: $50,000/year
- **Total value: $340,000/year**
- **Payback period: 3.5-4.5 months** (even better ROI!)

---

## Implementation Priority Matrix

### Must Have (Phase 1-2, Critical)
1. ✅ Data quality flags (estimated vs. measured)
2. ✅ Automated fluctuation detection
3. ✅ Evidence management
4. ✅ Quarterly KPI entry (60 quantitative fields)
5. ✅ Platform vs. group-level distinction
6. ✅ Qualitative KPI via DocumentClause

### Should Have (Phase 2-3, High Priority)
7. ✅ Automated platform-to-group aggregation
8. ✅ Intensity metrics (per revenue, per employee)
9. ✅ External vs. internal reporting views
10. ✅ Cross-domain linking (environmental + social + governance)

### Nice to Have (Phase 4, Medium Priority)
11. ✅ Materiality performance tracking
12. ✅ Data quality scoring algorithm
13. ✅ Advanced dashboards with drill-down
14. ✅ External disclosure exception handling

---

## Conclusion

This updated architecture extends the original quarterly KPI framework with comprehensive data quality management, platform-level ESG KPI tracking, and automated validation. The solution now supports:

- **Data Quality**: Estimated data tracking, evidence attachments, automated fluctuation detection
- **60 ESG KPIs**: Quantitative (custom fields) + Qualitative (DocumentClause)
- **Platform Management**: Multi-level entry and aggregation
- **Regulatory Compliance**: SECR, TCFD, GRI reporting views
- **Intensity Metrics**: Emissions per revenue, energy per employee
- **Audit-Ready**: Full evidence trail and explanation tracking

**Next Steps:**
1. Review updated architecture with stakeholders
2. Prioritize must-have features for Phase 1
3. Validate 60 KPI definitions with business owners
4. Set up Account hierarchy for platforms
5. Begin Phase 1 implementation

---

## Document Updates

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | 2026-02-11 | Initial architecture |
| 2.0 | 2026-02-11 | Added data quality, 60 ESG KPIs, platform management, qualitative KPIs |

---

**Questions or clarifications?** Review the companion documents:
- `NZC_Quarterly_KPI_Implementation_Guide.md` for technical code
- `NZC_Quarterly_KPI_ERD.md` for updated diagrams
- `NZC_Quarterly_KPI_Solution_Comparison.md` for cost/benefit analysis
