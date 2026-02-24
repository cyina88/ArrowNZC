# Net Zero Cloud Quarterly KPI Reporting Architecture
## Cross-Domain Integration: Environmental, Social, Governance & Disclosure

**Document Version:** 1.0  
**Date:** February 11, 2026  
**Purpose:** Architecture and data model customizations for quarterly KPI reporting across NZC objects

---

## Table of Contents
1. [Executive Summary](#executive-summary)
2. [Current State Analysis](#current-state-analysis)
3. [Architecture Overview](#architecture-overview)
4. [Data Model Customizations](#data-model-customizations)
5. [Integration Patterns](#integration-patterns)
6. [Quarterly KPI Framework](#quarterly-kpi-framework)
7. [Implementation Roadmap](#implementation-roadmap)

---

## Executive Summary

### Business Objective
Enable comprehensive quarterly KPI reporting that bridges:
- **Environmental Data**: Stationary Asset Carbon Footprint, Annual Emissions Inventory, Emissions Allocations
- **Social & Governance Data**: Employee Development Summary, Organization Incident Summary
- **Disclosure Data**: Materiality Topic, Document Clause Sets

### Key Challenge
Net Zero Cloud objects are currently siloed by domain. Quarterly reporting requires cross-domain correlation, time-based aggregation, and KPI calculation capabilities.

### Recommended Approach
A three-layer architecture:
1. **Custom Junction Objects** - Link related records across domains
2. **Quarterly Reporting Period Framework** - Standardize time-based aggregation
3. **KPI Calculation Engine** - Formula fields, Roll-up summaries, and Flow-based calculations

---

## Current State Analysis

### Object Relationships - As-Is

#### Environmental Objects
```
StnryAssetCrbnFtprnt (130 fields)
├── StnryAssetEnvrSrcId → StnryAssetEnvrSrc
├── BuildingEnergyIntensityId → BldgEnrgyIntensity
├── PrevYrAnnlCarbonFootprintId → StnryAssetCrbnFtprnt (self-reference)
└── Key Fields:
    ├── TotScope1EmissionsInTco2e (double)
    ├── TotScope2LocBasedEmissions (double)
    ├── TotScope2MktBasedEmissions (double)
    ├── TotalScp3DnstrmEmissions (double)
    ├── TotalScp3UpstrmEmissions (double)
    ├── ReportingYear (picklist)
    ├── ReportingDate (date)
    ├── StartDate / EndDate (date)
    └── FootprintStage (picklist)

AnnualEmssnInventory (145+ fields)
├── AccountNameId → Account
├── Scope1/2/3 Emissions by Category (double fields)
├── AllocScope1/2/3EmissionsInTco2e (double)
├── FinalScope1/2/3EmssnInTco2e (double)
└── Key Fields:
    ├── Year (picklist)
    ├── TotalEmissions (double)
    ├── IsRecordLocked (boolean)
    └── EmissionsAllocToInvestCatg (double)

EmissionsAllocation (18 fields)
├── AllocatedFromAccountId → Account
├── AllocatedToAccountId → Account
├── AllocatedFromScope (picklist)
├── AllocatedToScope (picklist)
└── Percentage (percent)
```

#### Social & Governance Objects
```
EmployeeDevelopmentSum (24 fields)
├── DisclsReportingPeriodId → DisclsReportingPeriod ⭐
├── SubsidiaryAccountId → Account
└── Key Fields:
    ├── EmployeeCount (double)
    ├── AverageTrainingTime (double)
    ├── EmployeePercentage (percent)
    ├── Gender (picklist)
    ├── EmployeeType (picklist)
    ├── ManagementLevel (picklist)
    ├── BusinessFunction (picklist)
    └── IsBusinessFunctionAtRisk (boolean)

OrgIncidentSummary (28 fields)
├── DisclsReportingPeriodId → DisclsReportingPeriod ⭐
├── SubsidiaryAccountId → Account
└── Key Fields:
    ├── IncidentCount (double)
    ├── IncidentType (picklist)
    ├── HazardType (picklist)
    ├── IsWorkRelated (boolean)
    ├── FineAmount (currency)
    ├── MonetaryLoss (currency)
    ├── HoursWorked (double)
    ├── LostHours (int)
    └── Category (picklist)
```

#### Disclosure Objects
```
MaterialityTopic (16 fields)
├── ParentTopicId → MaterialityTopic (hierarchical)
├── Category (picklist)
├── IsMaterial (boolean)
└── SortOrder (int)

MaterialityTopicDocClauseSet (13 fields)
├── MaterialityTopicId → MaterialityTopic
└── DocumentClauseSetId → DocumentClauseSet

DisclsReportingPeriod (16 fields) ⭐ KEY LINKING OBJECT
├── AffiliateAccountId → Account
├── StartDate (date)
├── EndDate (date)
└── Identifier (string)
```

### Key Findings

✅ **Strengths:**
1. `DisclsReportingPeriod` already links social/governance objects
2. Annual Emissions Inventory has comprehensive allocation fields
3. Stationary Asset Carbon Footprint has year-over-year comparison capability

⚠️ **Gaps:**
1. **No direct relationship** between Environmental and Social/Governance objects
2. **No quarterly period support** - only annual reporting periods exist
3. **No KPI definition framework** - calculations are ad-hoc
4. **Limited cross-domain reporting** - MaterialityTopic not linked to emissions data
5. **No employee metrics in carbon footprint** - can't correlate emissions per employee

---

## Architecture Overview

### Three-Layer Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    LAYER 3: KPI DASHBOARD                       │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐        │
│  │ Environmental│  │   Social &   │  │  Disclosure  │        │
│  │     KPIs     │  │ Governance   │  │     KPIs     │        │
│  │              │  │     KPIs     │  │              │        │
│  └──────────────┘  └──────────────┘  └──────────────┘        │
└─────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌─────────────────────────────────────────────────────────────────┐
│          LAYER 2: QUARTERLY REPORTING AGGREGATION               │
│  ┌───────────────────────────────────────────────────────────┐ │
│  │       Quarterly_KPI_Summary__c (Custom Object)            │ │
│  │  - Links to: Quarterly_Reporting_Period__c               │ │
│  │  - Aggregated environmental, social, governance metrics  │ │
│  │  - Calculated KPIs and variance analysis                 │ │
│  └───────────────────────────────────────────────────────────┘ │
│  ┌───────────────────────────────────────────────────────────┐ │
│  │    Quarterly_Reporting_Period__c (Custom Object)          │ │
│  │  - Quarter__c (Q1, Q2, Q3, Q4)                           │ │
│  │  - Fiscal_Year__c                                         │ │
│  │  - Start_Date__c / End_Date__c                           │ │
│  └───────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌─────────────────────────────────────────────────────────────────┐
│           LAYER 1: CROSS-DOMAIN JUNCTION OBJECTS                │
│  ┌────────────────────┐  ┌────────────────────┐               │
│  │ Environmental_     │  │  Materiality_      │               │
│  │ Social_Link__c     │  │  Impact_Link__c    │               │
│  │                    │  │                    │               │
│  │ - Footprint        │  │ - MaterialityTopic │               │
│  │ - Employee Dev     │  │ - AEI/Footprint    │               │
│  │ - Org Incident     │  │ - KPI Definition   │               │
│  └────────────────────┘  └────────────────────┘               │
└─────────────────────────────────────────────────────────────────┘
                            ▲
                            │
┌─────────────────────────────────────────────────────────────────┐
│              BASE LAYER: NZC STANDARD OBJECTS                   │
│                                                                  │
│  Environmental           Social/Governance      Disclosure      │
│  ├─ StnryAssetCrbnFtprnt ├─ EmployeeDevelopment ├─ MaterialityTopic│
│  ├─ AnnualEmssnInventory ├─ OrgIncidentSummary  └─ DisclsReportingPeriod│
│  └─ EmissionsAllocation                                         │
└─────────────────────────────────────────────────────────────────┘
```

---

## Data Model Customizations

### Option 1: Minimal Customization (Quick Win)
**Timeline:** 2-3 sprints  
**Complexity:** Low  
**Best For:** Immediate reporting needs with limited IT resources

#### Custom Fields on Existing Objects

**1. Add Quarterly Period Fields**
```
On: StnryAssetCrbnFtprnt
New Fields:
- Reporting_Quarter__c (Picklist: Q1, Q2, Q3, Q4)
- Fiscal_Year__c (Number: 2026, 2027, etc.)
- Quarter_Period_Key__c (Formula: TEXT(Fiscal_Year__c) & "-" & Reporting_Quarter__c)

On: AnnualEmssnInventory
New Fields:
- Quarterly_Breakout_Available__c (Checkbox)
- Q1_Emissions_tCO2e__c (Number)
- Q2_Emissions_tCO2e__c (Number)
- Q3_Emissions_tCO2e__c (Number)
- Q4_Emissions_tCO2e__c (Number)

On: EmployeeDevelopmentSum
New Fields:
- Reporting_Quarter__c (Picklist: Q1, Q2, Q3, Q4)
- Fiscal_Year__c (Number)
- Quarter_Period_Key__c (Formula)

On: OrgIncidentSummary
New Fields:
- Reporting_Quarter__c (Picklist)
- Fiscal_Year__c (Number)
- Quarter_Period_Key__c (Formula)
```

**2. Add Cross-Reference Fields**
```
On: EmployeeDevelopmentSum
New Fields:
- Related_Carbon_Footprint__c (Lookup: StnryAssetCrbnFtprnt)
- Emissions_Per_Employee__c (Formula: Related_Carbon_Footprint__r.TotalEmissions / EmployeeCount)

On: OrgIncidentSummary
New Fields:
- Related_Carbon_Footprint__c (Lookup: StnryAssetCrbnFtprnt)
- Safety_Intensity_Per_tCO2e__c (Formula: IncidentCount / Related_Carbon_Footprint__r.TotalEmissions)

On: StnryAssetCrbnFtprnt
New Fields:
- Related_Materiality_Topics__c (Long Text Area - semicolon separated IDs)
- ESG_Risk_Level__c (Picklist: Low, Medium, High, Critical)
```

**Pros:**
- Quick implementation
- No new objects to maintain
- Familiar to users
- Easy rollback

**Cons:**
- Limited flexibility
- Manual data entry for cross-references
- Hard to maintain many-to-many relationships
- Reports become complex

---

### Option 2: Moderate Customization (Recommended)
**Timeline:** 4-6 sprints  
**Complexity:** Medium  
**Best For:** Scalable solution with proper data architecture

#### New Custom Objects

**1. Quarterly_Reporting_Period__c**
```apex
Object: Quarterly_Reporting_Period__c
Fields:
- Name (Auto-number: QRP-{0000})
- Quarter__c (Picklist: Q1, Q2, Q3, Q4) *Required*
- Fiscal_Year__c (Number) *Required*
- Calendar_Year__c (Number)
- Start_Date__c (Date) *Required*
- End_Date__c (Date) *Required*
- Period_Status__c (Picklist: Draft, Active, Closed, Locked)
- Account__c (Lookup: Account)
- Period_Key__c (Unique Text: Formula = TEXT(Fiscal_Year__c) & "-" & Quarter__c)
- Days_In_Period__c (Formula: End_Date__c - Start_Date__c + 1)
- Previous_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Is_Current_Period__c (Checkbox)
- Related_Annual_Period__c (Lookup: DisclsReportingPeriod)

Relationships:
- Roll-up Summary to count related records
- Hierarchy with Previous_Period__c for YoY/QoQ comparisons
```

**2. Quarterly_KPI_Summary__c**
```apex
Object: Quarterly_KPI_Summary__c
Purpose: Central aggregation point for all quarterly KPIs

Fields:
- Name (Auto-number: QKPI-{00000})
- Quarterly_Reporting_Period__c (Master-Detail: Quarterly_Reporting_Period__c) *Required*
- Account__c (Lookup: Account)
- Summary_Type__c (Picklist: Environmental, Social, Governance, Combined)

// Environmental KPIs
- Total_Scope1_Emissions_tCO2e__c (Number)
- Total_Scope2_Emissions_tCO2e__c (Number)
- Total_Scope3_Emissions_tCO2e__c (Number)
- Total_Energy_Consumption_kWh__c (Number)
- Renewable_Energy_Percentage__c (Percent)
- Carbon_Intensity__c (Formula: Total Emissions / Revenue or per Employee)

// Social KPIs
- Total_Employee_Count__c (Number)
- Average_Training_Hours__c (Number)
- Employee_Turnover_Rate__c (Percent)
- Gender_Diversity_Ratio__c (Percent)

// Governance KPIs
- Total_Incidents__c (Number)
- Work_Related_Incidents__c (Number)
- Lost_Time_Injury_Frequency__c (Number)
- Total_Fines_Amount__c (Currency)
- Incidents_Per_Employee__c (Formula)

// Cross-Domain KPIs
- Emissions_Per_Employee__c (Formula)
- Incident_Rate_Per_Million_kWh__c (Formula)
- ESG_Score__c (Number - calculated)

// Variance Analysis
- QoQ_Emissions_Variance_Percent__c (Formula)
- YoY_Emissions_Variance_Percent__c (Formula)
- QoQ_Employee_Variance_Percent__c (Formula)
- QoQ_Incident_Variance_Percent__c (Formula)

Relationships:
- Related_Carbon_Footprints__c (# of related records via junction)
- Related_Employee_Summaries__c (# of related records via junction)
- Related_Incident_Summaries__c (# of related records via junction)
```

**3. Environmental_Social_Link__c (Junction Object)**
```apex
Object: Environmental_Social_Link__c
Purpose: Link environmental data to social/governance data

Fields:
- Name (Auto-number: ESL-{00000})
- Carbon_Footprint__c (Lookup: StnryAssetCrbnFtprnt)
- Annual_Emissions_Inventory__c (Lookup: AnnualEmssnInventory)
- Employee_Development_Summary__c (Lookup: EmployeeDevelopmentSum)
- Org_Incident_Summary__c (Lookup: OrgIncidentSummary)
- Quarterly_Reporting_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Quarterly_KPI_Summary__c (Lookup: Quarterly_KPI_Summary__c)
- Link_Type__c (Picklist: Carbon-Employee, Carbon-Incident, Allocation)
- Relationship_Strength__c (Picklist: Direct, Indirect, Allocated)
- Allocation_Percentage__c (Percent)
- Notes__c (Long Text Area)

Unique Index: Carbon_Footprint__c + Employee_Development_Summary__c + Quarterly_Reporting_Period__c
```

**4. Materiality_Impact_Link__c (Junction Object)**
```apex
Object: Materiality_Impact_Link__c
Purpose: Link materiality topics to actual performance data

Fields:
- Name (Auto-number: MIL-{00000})
- Materiality_Topic__c (Lookup: MaterialityTopic) *Required*
- Carbon_Footprint__c (Lookup: StnryAssetCrbnFtprnt)
- Annual_Emissions_Inventory__c (Lookup: AnnualEmssnInventory)
- Employee_Development_Summary__c (Lookup: EmployeeDevelopmentSum)
- Org_Incident_Summary__c (Lookup: OrgIncidentSummary)
- Quarterly_KPI_Summary__c (Lookup: Quarterly_KPI_Summary__c)
- Impact_Level__c (Picklist: High, Medium, Low)
- Disclosure_Required__c (Checkbox)
- Target_Value__c (Number)
- Actual_Value__c (Number)
- Variance_Percent__c (Formula: (Actual - Target) / Target * 100)
- Status__c (Picklist: On Track, At Risk, Off Track)
- Notes__c (Long Text Area)

Validation Rules:
- At least one data object must be populated
- If Disclosure_Required__c = true, then Target_Value__c is required
```

**5. KPI_Definition__c (Metadata Object)**
```apex
Object: KPI_Definition__c
Purpose: Define KPIs with calculation logic

Fields:
- Name (Text: "Emissions Per Employee")
- KPI_Code__c (Unique Text: "ENV-001")
- Category__c (Picklist: Environmental, Social, Governance, Combined)
- Sub_Category__c (Picklist: Emissions, Energy, Safety, Diversity, etc.)
- Calculation_Formula__c (Long Text Area: "Total_Emissions__c / Employee_Count__c")
- Unit_of_Measure__c (Text: "tCO2e per employee")
- Target_Direction__c (Picklist: Maximize, Minimize, Target Range)
- Data_Sources__c (Long Text Area: List of objects/fields)
- Reporting_Frequency__c (Picklist: Monthly, Quarterly, Annual)
- Is_Material__c (Checkbox)
- Related_Materiality_Topics__c (Lookup: MaterialityTopic)
- Related_Disclosure_Standards__c (Long Text Area: "GRI 305-4, SASB, TCFD")
- Active__c (Checkbox)
```

#### Enhanced Standard Object Fields

**On: StnryAssetCrbnFtprnt**
```
New Fields:
- Quarterly_Reporting_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Quarterly_KPI_Summary__c (Lookup: Quarterly_KPI_Summary__c)
- Include_In_Quarterly_Report__c (Checkbox)
```

**On: AnnualEmssnInventory**
```
New Fields:
- Primary_Quarterly_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Quarterly_Allocation_Method__c (Picklist: Equal Distribution, Weighted, Manual)
```

**On: EmployeeDevelopmentSum**
```
New Fields:
- Quarterly_Reporting_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Quarterly_KPI_Summary__c (Lookup: Quarterly_KPI_Summary__c)
```

**On: OrgIncidentSummary**
```
New Fields:
- Quarterly_Reporting_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Quarterly_KPI_Summary__c (Lookup: Quarterly_KPI_Summary__c)
```

**On: MaterialityTopic**
```
New Fields:
- Associated_KPI_Definitions__c (Junction via Materiality_Impact_Link__c)
- Quarterly_Tracking_Required__c (Checkbox)
- Performance_Trend__c (Picklist: Improving, Stable, Declining)
```

**Pros:**
- Scalable architecture
- Proper many-to-many relationships
- Flexible for future requirements
- Clear separation of concerns
- Better reporting capabilities

**Cons:**
- More complex to implement
- Requires training
- More objects to maintain
- Higher governance overhead

---

### Option 3: Advanced Customization (Enterprise)
**Timeline:** 8-12 sprints  
**Complexity:** High  
**Best For:** Large enterprises with complex multi-entity reporting

Includes everything from Option 2, plus:

**Additional Objects:**

**6. Sustainability_Target__c**
```apex
Object: Sustainability_Target__c
Fields:
- KPI_Definition__c (Lookup: KPI_Definition__c)
- Target_Year__c (Number)
- Target_Quarter__c (Picklist)
- Target_Value__c (Number)
- Baseline_Value__c (Number)
- Baseline_Period__c (Lookup: Quarterly_Reporting_Period__c)
- Target_Type__c (Picklist: Absolute, Intensity, Percentage Reduction)
- Status__c (Formula: based on actual vs target)
```

**7. ESG_Initiative__c**
```apex
Object: ESG_Initiative__c
Fields:
- Initiative_Name__c (Text)
- Category__c (Picklist: Environmental, Social, Governance)
- Expected_Impact_KPIs__c (Multi-select: list of KPI codes)
- Start_Date__c / End_Date__c (Date)
- Investment_Amount__c (Currency)
- Impact_Tracking__c (Lookup: Quarterly_KPI_Summary__c)
```

**8. Cross_Entity_Allocation__c**
```apex
Object: Cross_Entity_Allocation__c
Purpose: Advanced allocation across business units/subsidiaries
Fields:
- Parent_Account__c (Lookup: Account)
- Child_Account__c (Lookup: Account)
- Allocation_Method__c (Picklist: Revenue, Headcount, Square Footage, Custom)
- Allocation_Percentage__c (Percent)
- Applies_To_Period__c (Lookup: Quarterly_Reporting_Period__c)
```

**Integration Features:**
- Real-time KPI calculation via Apex triggers
- Scheduled batch jobs for quarterly rollups
- Platform Events for data sync
- External data integration APIs
- Advanced analytics with Einstein Discovery

**Pros:**
- Enterprise-grade solution
- Full automation
- Advanced analytics
- Comprehensive audit trail
- Multi-entity consolidation

**Cons:**
- Significant development effort
- High maintenance
- Requires dedicated team
- License costs for advanced features

---

## Integration Patterns

### Pattern 1: Time-Based Aggregation

**Use Case:** Roll up monthly carbon footprint data to quarterly summaries

```
Flow: Aggregate_Monthly_to_Quarterly_Emissions
Trigger: Record-Triggered Flow on StnryAssetCrbnFtprnt (After Create/Update)

Steps:
1. Get Records: Find Quarterly_Reporting_Period__c where
   Start_Date__c <= StnryAssetCrbnFtprnt.ReportingDate
   AND End_Date__c >= StnryAssetCrbnFtprnt.ReportingDate

2. Decision: Is there a related Quarterly_KPI_Summary__c?
   - Yes: Update existing summary
   - No: Create new summary

3. Assignment: Calculate aggregated values
   - Sum TotScope1EmissionsInTco2e
   - Sum TotScope2LocBasedEmissions
   - Sum TotScope3DnstrmEmissions + TotScope3UpstrmEmissions
   - Sum TotEnergyConsumptionInKwh

4. Update: Quarterly_KPI_Summary__c record

5. Create: Environmental_Social_Link__c if employee data exists
```

### Pattern 2: Cross-Domain Correlation

**Use Case:** Link employee development data to carbon footprint by location

```
Flow: Link_Employee_Development_to_Carbon_Footprint
Trigger: Record-Triggered Flow on EmployeeDevelopmentSum (After Create/Update)

Steps:
1. Get Records: Find StnryAssetCrbnFtprnt where
   - Same SubsidiaryAccountId
   - Same Quarterly_Reporting_Period__c

2. Loop: Through each matching carbon footprint
   3a. Create/Update Environmental_Social_Link__c
       - Link_Type__c = "Carbon-Employee"
       - Relationship_Strength__c = "Direct"
   
   3b. Calculate KPI: Emissions Per Employee
       - Total Emissions / Employee Count
       - Store in junction object or KPI Summary

3. Update: Quarterly_KPI_Summary__c with aggregated metrics
```

### Pattern 3: Materiality Assessment Integration

**Use Case:** Track KPI performance against material topics

```
Flow: Update_Materiality_Impact_Tracking
Trigger: Scheduled Flow (Weekly)

Steps:
1. Get Records: All MaterialityTopic where IsMaterial = true

2. Loop: Through each material topic
   3a. Get Related KPI_Definition__c records
   
   3b. For each KPI Definition:
       - Query actual performance from Quarterly_KPI_Summary__c
       - Query target from Sustainability_Target__c
       - Calculate variance
   
   3c. Create/Update Materiality_Impact_Link__c
       - Actual_Value__c = performance value
       - Target_Value__c = target value
       - Status__c = formula (On Track / At Risk / Off Track)

4. Send Alerts: If any material topic is "Off Track"
```

### Pattern 4: Emissions Allocation to Social Impact

**Use Case:** Allocate emissions to business functions for better ESG analysis

```
Apex Batch Job: AllocateEmissionsToBusinessFunctions
Schedule: Monthly (after month-end close)

Logic:
1. Query all EmployeeDevelopmentSum records for the quarter
   - Group by BusinessFunction

2. Query all StnryAssetCrbnFtprnt records for the quarter
   - Aggregate total emissions

3. For each BusinessFunction:
   - Calculate headcount percentage
   - Allocate emissions proportionally
   - Create EmissionsAllocation records
   - Create Environmental_Social_Link__c records

4. Update Quarterly_KPI_Summary__c
   - Set Business_Function_Emissions_Map__c (JSON field)
   - Calculate highest impact function
```

---

## Quarterly KPI Framework

### Core KPIs by Category

#### Environmental KPIs

| KPI Code | KPI Name | Calculation | Source Objects | Unit |
|----------|----------|-------------|----------------|------|
| ENV-001 | Total Scope 1+2 Emissions | Scope1 + Scope2 (Market-Based) | StnryAssetCrbnFtprnt, AnnualEmssnInventory | tCO2e |
| ENV-002 | Scope 3 Emissions | Scope3 Upstream + Downstream | StnryAssetCrbnFtprnt, AnnualEmssnInventory | tCO2e |
| ENV-003 | Total Energy Consumption | Sum of all energy use | StnryAssetCrbnFtprnt | kWh |
| ENV-004 | Renewable Energy % | Renewable kWh / Total kWh * 100 | StnryAssetCrbnFtprnt | % |
| ENV-005 | Energy Intensity | Total Energy / Revenue or sqft | StnryAssetCrbnFtprnt | kWh/unit |
| ENV-006 | Carbon Intensity (Revenue) | Total Emissions / Revenue | AnnualEmssnInventory + Financial Data | tCO2e/$ |
| ENV-007 | Carbon Intensity (Employee) | Total Emissions / Headcount | AnnualEmssnInventory + EmployeeDevelopmentSum | tCO2e/FTE |
| ENV-008 | YoY Emissions Change | (Current - Prior Year) / Prior * 100 | AnnualEmssnInventory | % |
| ENV-009 | QoQ Emissions Change | (Current - Prior Quarter) / Prior * 100 | Quarterly_KPI_Summary__c | % |

#### Social KPIs

| KPI Code | KPI Name | Calculation | Source Objects | Unit |
|----------|----------|-------------|----------------|------|
| SOC-001 | Total Headcount | Sum of EmployeeCount | EmployeeDevelopmentSum | # |
| SOC-002 | Gender Diversity Ratio | Female Count / Total Count * 100 | EmployeeDevelopmentSum | % |
| SOC-003 | Avg Training Hours per Employee | Sum(Avg Training Time * Employee Count) / Total Employees | EmployeeDevelopmentSum | hours |
| SOC-004 | Training Investment per Employee | Training Expense / Employee Count | Custom Financial Object + EmployeeDevelopmentSum | $ |
| SOC-005 | Management Diversity | Count of diverse management / Total management | EmployeeDevelopmentSum | % |
| SOC-006 | Business Functions at Risk | Count where IsBusinessFunctionAtRisk = true | EmployeeDevelopmentSum | # |

#### Governance KPIs

| KPI Code | KPI Name | Calculation | Source Objects | Unit |
|----------|----------|-------------|----------------|------|
| GOV-001 | Total Work-Related Incidents | Sum of IncidentCount where IsWorkRelated = true | OrgIncidentSummary | # |
| GOV-002 | Lost Time Injury Frequency | (Incidents * 1,000,000) / HoursWorked | OrgIncidentSummary | per million hours |
| GOV-003 | Incident Rate per Employee | IncidentCount / Employee Count | OrgIncidentSummary + EmployeeDevelopmentSum | per FTE |
| GOV-004 | Total Fines & Penalties | Sum of FineAmount | OrgIncidentSummary | $ |
| GOV-005 | Monetary Loss from Incidents | Sum of MonetaryLoss | OrgIncidentSummary | $ |
| GOV-006 | Safety Record Trend | QoQ change in incident rate | OrgIncidentSummary | % change |
| GOV-007 | Average Hours Lost per Incident | Sum(LostHours) / Count(Incidents) | OrgIncidentSummary | hours |

#### Cross-Domain KPIs

| KPI Code | KPI Name | Calculation | Source Objects | Unit |
|----------|----------|-------------|----------------|------|
| CROSS-001 | Emissions per Employee | Total Emissions / Total Headcount | AnnualEmssnInventory + EmployeeDevelopmentSum | tCO2e/FTE |
| CROSS-002 | Incident Rate per Energy Unit | Incidents / Total Energy kWh * 1,000,000 | OrgIncidentSummary + StnryAssetCrbnFtprnt | per million kWh |
| CROSS-003 | ESG Risk Score | Weighted score: Emissions + Incidents + Diversity | All objects | 0-100 |
| CROSS-004 | Sustainable Employee Engagement | Training Hours * (1 - Incident Rate) | EmployeeDevelopmentSum + OrgIncidentSummary | hours |
| CROSS-005 | Material Topic Coverage | Count of tracked material topics / Total material topics | MaterialityTopic + Materiality_Impact_Link__c | % |

### KPI Calculation Automation

**Approach 1: Formula Fields (Simple KPIs)**
```apex
// On Quarterly_KPI_Summary__c
Field: Emissions_Per_Employee__c
Type: Formula (Number)
Formula: 
IF(Total_Employee_Count__c > 0, 
   Total_Scope1_Emissions_tCO2e__c + Total_Scope2_Emissions_tCO2e__c) / Total_Employee_Count__c,
   NULL
)
```

**Approach 2: Roll-Up Summary Fields**
```apex
// On Quarterly_Reporting_Period__c
Field: Total_Period_Emissions__c
Type: Roll-Up Summary
Summarized Object: Environmental_Social_Link__c
Filter: Link_Type__c = "Carbon-Employee"
Aggregation: SUM of Carbon_Footprint__r.TotalEmissions
```

**Approach 3: Flow-Based Calculation (Complex KPIs)**
```
Record-Triggered Flow: Calculate_Quarterly_KPIs
Object: Quarterly_Reporting_Period__c
Trigger: After Create, After Update

Actions:
1. Get all related Environmental_Social_Link__c records
2. Loop through and calculate:
   - Total emissions by scope
   - Total employee count
   - Total incidents
   - Cross-domain ratios
3. Update Quarterly_KPI_Summary__c
4. Update MaterialityTopic status if needed
```

**Approach 4: Scheduled Apex (Batch Processing)**
```apex
// For end-of-quarter comprehensive calculations
global class QuarterlyKPICalculationBatch implements Database.Batchable<sObject> {
    
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([
            SELECT Id, Quarter__c, Fiscal_Year__c, 
                   Start_Date__c, End_Date__c
            FROM Quarterly_Reporting_Period__c
            WHERE Period_Status__c = 'Active'
            AND End_Date__c = LAST_N_DAYS:7  // Recently closed quarters
        ]);
    }
    
    global void execute(Database.BatchableContext bc, List<Quarterly_Reporting_Period__c> scope) {
        for (Quarterly_Reporting_Period__c period : scope) {
            // Calculate all KPIs for this period
            QuarterlyKPICalculationService.calculateAllKPIs(period.Id);
        }
    }
    
    global void finish(Database.BatchableContext bc) {
        // Send notification to stakeholders
        // Generate quarterly report
    }
}
```

---

## Implementation Roadmap

### Phase 1: Foundation (Sprints 1-3)
**Goal:** Establish quarterly period framework and basic linking

**Sprint 1:**
- Create `Quarterly_Reporting_Period__c` object
- Build quarters for FY2026 (Q1-Q4)
- Create basic page layouts and list views
- Set up security (OWD, sharing rules)

**Sprint 2:**
- Add `Quarterly_Reporting_Period__c` lookup fields to:
  - EmployeeDevelopmentSum
  - OrgIncidentSummary
  - StnryAssetCrbnFtprnt (if custom field allowed)
- Create data loader templates
- Migrate existing data to assign periods

**Sprint 3:**
- Create `Quarterly_KPI_Summary__c` object
- Build initial KPI calculations (5-10 priority KPIs)
- Create flows for data aggregation
- Test with sample data

**Deliverables:**
- ✅ Quarterly period management
- ✅ Basic time-based linking
- ✅ Initial KPI dashboard (5-10 KPIs)

---

### Phase 2: Cross-Domain Integration (Sprints 4-6)
**Goal:** Link environmental, social, and governance data

**Sprint 4:**
- Create `Environmental_Social_Link__c` junction object
- Build flow: Auto-create links based on Account + Period
- Implement validation rules

**Sprint 5:**
- Enhance `Quarterly_KPI_Summary__c` with cross-domain KPIs
- Build formulas: Emissions per Employee, Incident Rates
- Create Flow: Quarterly aggregation process

**Sprint 6:**
- Create `Materiality_Impact_Link__c` object
- Link MaterialityTopic to KPI summaries
- Build materiality tracking dashboard

**Deliverables:**
- ✅ Cross-domain data linking
- ✅ 15-20 total KPIs calculated
- ✅ Materiality tracking capability

---

### Phase 3: Reporting & Analytics (Sprints 7-9)
**Goal:** Build comprehensive quarterly reports

**Sprint 7:**
- Create report types for quarterly KPIs
- Build 10+ standard reports
- Create executive dashboard

**Sprint 8:**
- Implement variance analysis (QoQ, YoY)
- Create trend charts
- Build drill-down capabilities

**Sprint 9:**
- Set up scheduled flows for quarterly close
- Build notification system for stakeholders
- Create data quality validation rules

**Deliverables:**
- ✅ Quarterly KPI report pack
- ✅ Executive dashboard
- ✅ Automated quarterly close process

---

### Phase 4: Advanced Features (Sprints 10-12)
**Goal:** Target management and allocation logic

**Sprint 10:**
- Create `KPI_Definition__c` metadata object
- Create `Sustainability_Target__c` object
- Build target vs. actual tracking

**Sprint 11:**
- Enhance EmissionsAllocation integration
- Build business function allocation flows
- Implement allocation visualization

**Sprint 12:**
- User training sessions
- Documentation
- Hypercare and optimization

**Deliverables:**
- ✅ Full KPI framework
- ✅ Target tracking
- ✅ Advanced allocation
- ✅ Trained users

---

## Technical Specifications

### Object Limits & Considerations

| Object | Expected Records | Growth Rate | Archiving Strategy |
|--------|------------------|-------------|-------------------|
| Quarterly_Reporting_Period__c | ~20/year | Low | Keep all (reference data) |
| Quarterly_KPI_Summary__c | ~100-500/quarter | Medium | Archive after 3 years |
| Environmental_Social_Link__c | ~1000-5000/quarter | High | Archive after 2 years |
| Materiality_Impact_Link__c | ~50-200/quarter | Low | Archive after 3 years |
| KPI_Definition__c | ~50-100 total | Very Low | Keep all (metadata) |

### API & Integration Points

**Inbound Integrations:**
- Carbon accounting systems → StnryAssetCrbnFtprnt
- HRIS systems → EmployeeDevelopmentSum
- Incident management systems → OrgIncidentSummary
- Financial systems → Revenue/spend data for intensity metrics

**Outbound Integrations:**
- BI tools (Tableau, Power BI) → Quarterly_KPI_Summary__c
- ESG reporting platforms → Aggregated quarterly data
- Materiality assessment tools → MaterialityTopic performance

**Recommended API:**
- REST API for real-time queries
- Bulk API for quarterly data loads
- Streaming API for real-time dashboards

### Security Model

**Object-Level Security:**
```
Quarterly_Reporting_Period__c: Public Read Only
Quarterly_KPI_Summary__c: Controlled by Parent (Reporting Period)
Environmental_Social_Link__c: Private (sharing rules by Account)
Materiality_Impact_Link__c: Public Read Only
```

**Field-Level Security:**
- Sensitive financial fields: CFO, Finance team only
- Incident details: HR, Legal, Safety team
- Carbon data: Sustainability team, Executives

**Sharing Rules:**
- Share KPI summaries with Account-based teams
- Share incident data with regional HR managers
- Share materiality data with disclosure team

---

## Sample Use Cases

### Use Case 1: Quarterly ESG Board Report
**Requirement:** Executive dashboard showing environmental, social, governance KPIs for Q4 FY2026

**Solution:**
1. Query `Quarterly_KPI_Summary__c` where:
   - Quarterly_Reporting_Period__r.Quarter__c = 'Q4'
   - Quarterly_Reporting_Period__r.Fiscal_Year__c = 2026
   - Summary_Type__c = 'Combined'

2. Display KPIs:
   - ENV-001: Total Scope 1+2 Emissions
   - ENV-007: Carbon Intensity per Employee
   - SOC-001: Total Headcount
   - GOV-001: Work-Related Incidents
   - CROSS-001: Emissions per Employee

3. Show variance vs Q3 2026 and Q4 2025

**Report Type:** Custom Report Type
**Dashboard:** Lightning Dashboard with 6 components

---

### Use Case 2: Material Topic Performance Tracking
**Requirement:** Track "Climate Change" material topic performance quarterly

**Solution:**
1. Create MaterialityTopic record: "Climate Change"
2. Link to KPI_Definition__c records:
   - ENV-001 (Scope 1+2)
   - ENV-008 (YoY Change)
   
3. Set up `Materiality_Impact_Link__c` records connecting:
   - MaterialityTopic → AnnualEmssnInventory (current quarter allocation)
   - Target_Value__c = 10% reduction
   - Track Actual_Value__c via flow

4. Flow runs quarterly to update Status__c:
   - On Track (>= 10% reduction)
   - At Risk (5-9% reduction)
   - Off Track (< 5% reduction)

5. Dashboard shows all material topics with status indicators

---

### Use Case 3: Business Function Emissions Allocation
**Requirement:** Allocate carbon footprint to business functions based on headcount

**Solution:**
1. Query EmployeeDevelopmentSum for Q1 2026:
   - Group by BusinessFunction__c
   - Sum EmployeeCount

2. Calculate allocation percentages:
   - Sales: 35% (350 employees)
   - Engineering: 30% (300 employees)
   - Operations: 25% (250 employees)
   - Admin: 10% (100 employees)

3. Query total emissions from StnryAssetCrbnFtprnt for Q1 2026
   - Total: 10,000 tCO2e

4. Create EmissionsAllocation records:
   - Sales: 3,500 tCO2e
   - Engineering: 3,000 tCO2e
   - Operations: 2,500 tCO2e
   - Admin: 1,000 tCO2e

5. Create Environmental_Social_Link__c records for each allocation

6. Update Quarterly_KPI_Summary__c with business function breakdown

---

## Appendix

### A. Sample SOQL Queries

**Query 1: Get all KPIs for a quarter**
```sql
SELECT Id, Name, 
       Total_Scope1_Emissions_tCO2e__c,
       Total_Scope2_Emissions_tCO2e__c,
       Total_Scope3_Emissions_tCO2e__c,
       Total_Employee_Count__c,
       Emissions_Per_Employee__c,
       Total_Incidents__c,
       Quarterly_Reporting_Period__r.Quarter__c,
       Quarterly_Reporting_Period__r.Fiscal_Year__c
FROM Quarterly_KPI_Summary__c
WHERE Quarterly_Reporting_Period__r.Period_Key__c = '2026-Q1'
AND Summary_Type__c = 'Combined'
```

**Query 2: Get carbon footprint with linked employee data**
```sql
SELECT Id, Name, TotScope1EmissionsInTco2e,
       (SELECT Id, Employee_Development_Summary__r.EmployeeCount,
               Employee_Development_Summary__r.BusinessFunction
        FROM Environmental_Social_Links__r
        WHERE Link_Type__c = 'Carbon-Employee')
FROM StnryAssetCrbnFtprnt
WHERE Quarterly_Reporting_Period__r.Period_Key__c = '2026-Q2'
```

**Query 3: Get material topics with performance**
```sql
SELECT MaterialityTopic__r.Name,
       MaterialityTopic__r.Category,
       COUNT(Id) TotalLinks,
       AVG(Variance_Percent__c) AvgVariance
FROM Materiality_Impact_Link__c
WHERE Quarterly_KPI_Summary__r.Quarterly_Reporting_Period__r.Fiscal_Year__c = 2026
GROUP BY MaterialityTopic__r.Name, MaterialityTopic__r.Category
HAVING AVG(Variance_Percent__c) < 0  -- Behind target
```

### B. Data Dictionary

See separate document: `NZC_Quarterly_KPI_Data_Dictionary.xlsx`

### C. Flow Diagrams

See separate document: `NZC_Quarterly_KPI_Flow_Diagrams.pdf`

---

## Document Revision History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2026-02-11 | AI Assistant | Initial architecture document |

---

## Conclusion

This architecture provides three implementation options for quarterly KPI reporting across Net Zero Cloud objects:

1. **Option 1 (Minimal)**: Quick custom fields for immediate needs
2. **Option 2 (Recommended)**: Proper data model with junction objects and quarterly framework
3. **Option 3 (Enterprise)**: Full-featured solution with advanced analytics

**Recommended Next Steps:**
1. Review options with stakeholders
2. Prioritize KPIs for Phase 1
3. Start with Option 2 foundation (Quarterly_Reporting_Period__c)
4. Iterate based on user feedback
5. Scale to Option 3 as needs mature

For questions or implementation support, contact your Salesforce implementation team.
