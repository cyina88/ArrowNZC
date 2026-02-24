# Complete Customization Inventory
## All Implementation Options - Comprehensive List

**Date:** February 11, 2026  
**Purpose:** Complete reference of all customizations proposed across all implementation options

---

## Table of Contents

1. [Custom Objects](#custom-objects)
2. [Custom Fields on Custom Objects](#custom-fields-on-custom-objects)
3. [Custom Fields on Standard NZC Objects](#custom-fields-on-standard-nzc-objects)
4. [Automation Components](#automation-components)
5. [Reports & Dashboards](#reports--dashboards)
6. [Import Management Components](#import-management-components)
7. [Option Comparison Matrix](#option-comparison-matrix)

---

## Custom Objects

### Summary by Option

| Custom Object | v3.0 Minimal (180h) | Import Mgmt + v3.0 (220h) | v2.1 Simplified | v2.0 Complex |
|---------------|---------------------|--------------------------|-----------------|--------------|
| **Quarterly_Reporting_Period__c** | ✅ | ✅ | ✅ | ✅ |
| **Quarterly_KPI_Summary__c** | ✅ | ✅ | ✅ | ✅ |
| **Quarterly_KPI_Qualitative__c** | ❌ | ❌ | ✅ | ✅ |
| **KPI_Definition__c** | ❌ | ❌ | ✅ | ✅ |
| **Environmental_Social_Link__c** | ❌ | ❌ | ✅ | ✅ |
| **Materiality_Impact_Link__c** | ❌ | ❌ | ✅ | ✅ |
| **Data_Fluctuation_Alert__c** | ❌ | ❌ | ❌ | ✅ |
| **External_Disclosure_Exception__c** | ❌ | ❌ | ❌ | ✅ |
| **ImportRecord__c** (Import Mgmt) | ❌ | ✅ | ❌ | ❌ |
| **TOTAL** | **2** | **3** | **6** | **8** |

---

### 1. Quarterly_Reporting_Period__c
**Status:** ✅ Included in ALL options  
**Purpose:** Define fiscal quarters and reporting periods

#### Fields (v3.0 Minimal - 5 fields)
| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Name | AutoNumber | Yes | Auto-number: QRP-{0000} |
| Quarter__c | Picklist | Yes | Q1, Q2, Q3, Q4 |
| Fiscal_Year__c | Number(4,0) | Yes | Year (e.g., 2026) |
| Start_Date__c | Date | Yes | Quarter start date |
| End_Date__c | Date | Yes | Quarter end date |
| Period_Key__c | Formula(Text) | No | Unique identifier: "2026-Q1" |

#### Additional Fields (v2.1/v2.0 - 3 more fields)
| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Period_Status__c | Picklist | No | Draft, Active, Closed, Locked |
| Account__c | Lookup(Account) | No | Links to Group or Platform |
| Previous_Period__c | Lookup(Self) | No | For YoY comparison |

**Validation Rules:** 1 (End Date must be after Start Date)

---

### 2. Quarterly_KPI_Summary__c
**Status:** ✅ Included in ALL options  
**Purpose:** Store 60 quantitative KPIs per platform per quarter

#### Core Fields (All Options)
| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Name | AutoNumber | Yes | Auto-number |
| Quarterly_Reporting_Period__c | Master-Detail | Yes | Links to period |
| Account__c | Lookup(Account) | Yes | Links to Platform/Group |

#### NEW: NZC Object Lookup Fields (v3.1 Enhanced Integration)
| Field API Name | Type | Required | Purpose | Maps To |
|----------------|------|----------|---------|---------|
| Related_EmployeeDemographicSum__c | Lookup(EmployeeDemographicSum) | No | Links to HR demographic data | HR: Headcount, FTE, Turnover, Hires |
| Related_DivrsEquityInclSum__c | Lookup(DivrsEquityInclSum) | No | Links to diversity/equity data | HR: Gender Pay Gap, Diversity, Board Composition |
| Related_EmploymentCompensationSummary__c | Lookup(EmploymentCompensationSummary) | No | Links to compensation data | HR: Gender Pay Gap, Diversity, Board Composition |
| Related_OrgIncidentSummary__c | Lookup(OrgIncidentSummary) | No | Links to incident data | HR/InfoSec: Health & Safety, Cyber Incidents, Data Breaches |
| Related_EmployeeDevelopmentSum__c | Lookup(EmployeeDevelopmentSum) | No | Links to training/development data | InfoSec/ESG: Phishing training, PRI training, ESG awareness |
| Related_OrgPaymentPracSummary__c | Lookup(OrgPaymentPracSummary) | No | Links to payment practices data | Vendor Mgmt: Payment practices, Days to pay |
| Related_TaxDisclosureSummary__c | Lookup(TaxDisclosureSummary) | No | Links to tax disclosure data | Tax: Tax paid by jurisdiction |
| Related_SocialContributionSum__c | Lookup(SocialContributionSum) | No | Links to social contribution data | Platforms: Volunteering, Community Donations |
| Related_EconomicPerformanceSum__c | Lookup(EconomicPerformanceSum) | No | Links to economic performance data | Platforms: NPS, Economic metrics |

#### NEW: Carbon Footprint Lookup Fields (v3.2 Enhanced Integration)
| Field API Name | Type | Required | Purpose | Source Object |
|----------------|------|----------|---------|---------------|
| Related_StnryAssetCrbnFtprnt__c | Lookup(StnryAssetCrbnFtprnt) | No | Links to stationary asset footprint | StnryAssetCrbnFtprnt |
| Related_StnryAssetCrbnFtprntItm__c | Lookup(StnryAssetCrbnFtprntItm) | No | Links to stationary asset item | StnryAssetCrbnFtprntItm (child of StnryAssetCrbnFtprnt) |
| Related_VehicleAssetCrbnFtprnt__c | Lookup(VehicleAssetCrbnFtprnt) | No | Links to vehicle footprint | VehicleAssetCrbnFtprnt (links to AnnualEmssnInventory) |
| Related_AnnualEmssnInventory__c | Lookup(AnnualEmssnInventory) | No | Links to annual inventory | AnnualEmssnInventory (comprehensive totals) |

**Note:** 
- v3.1 lookup fields: Optional enhancement (+15 hours) for social/governance NZC integration
- v3.2 lookup fields: Optional enhancement (+9.5 hours) for carbon footprint integration
- **Total enhancement:** +24.5 hours for all NZC integrations

#### 60 Quantitative KPI Fields (All Options)
**HR KPIs (10 fields):**
- KPI_HR_01_Total_Headcount__c (Number)
- KPI_HR_02_Women_Percentage__c (Percent)
- KPI_HR_03_Average_Training_Hours__c (Number)
- KPI_HR_04_Employee_Turnover_Rate__c (Percent)
- KPI_HR_05_Gender_Diversity_Ratio__c (Number)
- KPI_HR_06_New_Hires__c (Number)
- KPI_HR_07_Promotions__c (Number)
- KPI_HR_08_Employee_Satisfaction_Score__c (Number)
- KPI_HR_09_Training_Completion_Rate__c (Percent)
- KPI_HR_10_Remote_Work_Percentage__c (Percent)

**Finance KPIs (10 fields):**
- KPI_Finance_01_Revenue_GBP__c (Currency)
- KPI_Finance_02_Profit_Margin__c (Percent)
- KPI_Finance_03_Operating_Costs__c (Currency)
- KPI_Finance_04_Investment_Amount__c (Currency)
- KPI_Finance_05_Tax_Paid__c (Currency)
- KPI_Finance_06_Charitable_Donations__c (Currency)
- KPI_Finance_07_ESG_Investment_Percentage__c (Percent)
- KPI_Finance_08_Sustainable_Revenue_Pct__c (Percent)
- KPI_Finance_09_Carbon_Offset_Cost__c (Currency)
- KPI_Finance_10_ESG_Budget_Allocation__c (Currency)

**InfoSec KPIs (10 fields):**
- KPI_InfoSec_01_Security_Incidents__c (Number)
- KPI_InfoSec_02_Customer_NPS__c (Number)
- KPI_InfoSec_03_Data_Breaches__c (Number)
- KPI_InfoSec_04_Security_Training_Completion__c (Percent)
- KPI_InfoSec_05_Vulnerability_Scans__c (Number)
- KPI_InfoSec_06_Patched_Systems_Percentage__c (Percent)
- KPI_InfoSec_07_Compliance_Audits_Passed__c (Number)
- KPI_InfoSec_08_Access_Control_Violations__c (Number)
- KPI_InfoSec_09_Security_Certifications__c (Number)
- KPI_InfoSec_10_Incident_Response_Time_Hours__c (Number)

**Investment KPIs (10 fields):**
- KPI_Inv_01_Portfolio_SDG_Exposure_Pct__c (Percent)
- KPI_Inv_02_ESG_Rated_Investments_Pct__c (Percent)
- KPI_Inv_03_Impact_Investments_Amount__c (Currency)
- KPI_Inv_04_Carbon_Footprint_Per_Investment__c (Number)
- KPI_Inv_05_Sustainable_Assets_Under_Mgmt__c (Currency)
- KPI_Inv_06_ESG_Integration_Score__c (Number)
- KPI_Inv_07_Stakeholder_Engagement_Events__c (Number)
- KPI_Inv_08_Proxy_Voting_ESG_Aligned_Pct__c (Percent)
- KPI_Inv_09_Impact_Metrics_Tracked__c (Number)
- KPI_Inv_10_ESG_Due_Diligence_Processes__c (Number)

**Environmental KPIs (10 fields):**
- KPI_Env_01_Total_Scope1_Emissions_tCO2e__c (Number)
- KPI_Env_02_Total_Scope2_Emissions_tCO2e__c (Number)
- KPI_Env_03_Total_Scope3_Emissions_tCO2e__c (Number)
- KPI_Env_04_Total_Energy_Consumption_kWh__c (Number)
- KPI_Env_05_Renewable_Energy_Percentage__c (Percent)
- KPI_Env_06_Waste_Generated_Tonnes__c (Number)
- KPI_Env_07_Waste_Recycled_Percentage__c (Percent)
- KPI_Env_08_Water_Consumption_Litres__c (Number)
- KPI_Env_09_Carbon_Offset_Purchased_tCO2e__c (Number)
- KPI_Env_10_Green_Building_Certifications__c (Number)

**Governance KPIs (10 fields):**
- KPI_Gov_01_Board_Diversity_Percentage__c (Percent)
- KPI_Gov_02_Ethics_Training_Completion__c (Percent)
- KPI_Gov_03_Compliance_Violations__c (Number)
- KPI_Gov_04_Whistleblower_Reports__c (Number)
- KPI_Gov_05_Audit_Findings_Resolved__c (Number)
- KPI_Gov_06_Policy_Updates__c (Number)
- KPI_Gov_07_Stakeholder_Engagement_Sessions__c (Number)
- KPI_Gov_08_ESG_Committee_Meetings__c (Number)
- KPI_Gov_09_Transparency_Score__c (Number)
- KPI_Gov_10_Risk_Assessments_Completed__c (Number)

#### Intensity Metrics (All Options - 2 Formula Fields)
| Field API Name | Type | Formula | Purpose |
|----------------|------|---------|---------|
| Emissions_Intensity_Per_Revenue__c | Formula(Number) | `KPI_Env_01_Total_Scope1_Emissions_tCO2e__c / (KPI_Finance_01_Revenue_GBP__c / 1000000)` | tCO2e per £m revenue (US-063) |
| Energy_Intensity_Per_Employee__c | Formula(Number) | `KPI_Env_04_Total_Energy_Consumption_kWh__c / KPI_HR_01_Total_Headcount__c` | kWh per employee (US-065) |

#### Additional Fields (v2.1/v2.0 Only)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Summary_Type__c | Picklist | Environmental, Social, Governance, Combined |
| Submission_Status__c | Picklist | Draft, Submitted, Approved, Rejected |
| Submitted_By__c | Lookup(User) | User who submitted |
| Submitted_Date__c | DateTime | Submission timestamp |
| Is_External_Disclosure_View__c | Checkbox | TRUE for group-level summaries |
| Estimated_Data_Percentage__c | Percent | Data quality indicator |
| Has_Unresolved_Fluctuations__c | Formula(Checkbox) | Checks for open DocumentClause records |
| Is_Platform_Level__c | Formula(Checkbox) | Derived from Account RecordType |
| Is_Group_Level__c | Formula(Checkbox) | Derived from Account RecordType |
| Platform_Name__c | Formula(Text) | Account__r.Name |

**Total Fields:**
- v3.0 Minimal: 63 fields (3 core + 60 KPIs + 2 formulas)
- v3.1 Enhanced Integration: 79+ fields (3 core + 9 NZC lookups + 60 KPIs + 2 formulas + 5+ source formulas)
- v3.2 Enhanced Integration: 87+ fields (3 core + 13 NZC lookups + 60 KPIs + 2 formulas + 9+ source formulas)
- v2.1/v2.0: 73 fields (63 + 10 additional)

---

### 3. Quarterly_KPI_Qualitative__c
**Status:** ❌ v3.0 Minimal, ✅ v2.1/v2.0  
**Purpose:** Link DocumentClause records to quarterly periods and KPIs

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Name | AutoNumber | Yes | Auto-number |
| Quarterly_Reporting_Period__c | Master-Detail | Yes | Links to period |
| Document_Clause__c | Lookup(DocumentClause) | Yes | Qualitative response |
| KPI_Definition__c | Lookup(KPI_Definition__c) | No | Links to KPI definition |
| Account__c | Lookup(Account) | Yes | Platform/Group |
| Submitted_By__c | Lookup(User) | No | User who submitted |
| Submission_Date__c | DateTime | No | Submission timestamp |
| Submission_Status__c | Picklist | No | Draft, Submitted, Approved, Rejected |
| Is_Platform_Response__c | Formula(Checkbox) | No | Derived from Account RecordType |
| Platform_Name__c | Formula(Text) | No | Account__r.Name |

**Total Fields:** 9

---

### 4. KPI_Definition__c
**Status:** ❌ v3.0 Minimal, ✅ v2.1/v2.0  
**Purpose:** Metadata object defining each KPI

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Name | Text(80) | Yes | KPI title |
| KPI_Code__c | Text(20) | Yes | Unique code (e.g., "HR-01") |
| Category__c | Picklist | Yes | HR, Finance, InfoSec, Investment, Environmental, Governance |
| Description__c | Long Text Area | No | KPI description |
| Data_Type__c | Picklist | Yes | Quantitative, Qualitative |
| Quantitative_Field_API_Name__c | Text(80) | No | Field API name for quantitative KPIs |
| Unit_of_Measure__c | Text(20) | No | Unit (e.g., "Number", "Percent", "GBP") |
| Is_Mandatory__c | Checkbox | No | Required for submission |
| Active__c | Checkbox | No | Currently active |
| Assigned_Accounts__c | Long Text Area | No | Comma-separated Account names or "All" |

**Total Fields:** 10

---

### 5. Environmental_Social_Link__c
**Status:** ❌ v3.0 Minimal, ✅ v2.1/v2.0  
**Purpose:** Junction object linking environmental and social data

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Name | AutoNumber | Yes | Auto-number |
| Quarterly_KPI_Summary__c | Master-Detail | Yes | Links to KPI summary |
| StnryAssetCrbnFtprnt__c | Lookup | No | Links to emission record |
| AnnualEmssnInventory__c | Lookup | No | Links to inventory |
| EmployeeDevelopmentSum__c | Lookup | No | Links to HR data |
| OrgIncidentSummary__c | Lookup | No | Links to incident data |
| Link_Type__c | Picklist | Yes | Environmental, Social, Cross-Domain |

**Total Fields:** 7

---

### 6. Materiality_Impact_Link__c
**Status:** ❌ v3.0 Minimal, ✅ v2.1/v2.0  
**Purpose:** Link materiality topics to performance data

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Name | AutoNumber | Yes | Auto-number |
| MaterialityTopic__c | Lookup(MaterialityTopic) | Yes | Links to materiality topic |
| Quarterly_KPI_Summary__c | Lookup | No | Links to KPI summary |
| Impact_Score__c | Number | No | Materiality impact score |
| Performance_Score__c | Number | No | Performance score |

**Total Fields:** 5

---

### 7. Data_Fluctuation_Alert__c
**Status:** ❌ v3.0/v2.1, ✅ v2.0 Complex Only  
**Purpose:** Track YoY variances requiring explanation

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Name | AutoNumber | Yes | Auto-number |
| Source_Record__c | Lookup(Polymorphic) | Yes | Links to emission record |
| Previous_Year_Value__c | Number | No | Prior year value |
| Current_Year_Value__c | Number | No | Current year value |
| Variance_Percent__c | Formula(Percent) | No | Calculated variance |
| Change_Category__c | Picklist | No | Structural, Methodology, Data Quality |
| Investigation_Status__c | Picklist | Yes | Open, In Progress, Resolved, Closed |
| Explanation__c | Long Text Area | No | Explanation text |
| DocumentClause__c | Lookup(DocumentClause) | No | Links to explanation |

**Total Fields:** 9

---

### 8. External_Disclosure_Exception__c
**Status:** ❌ v3.0/v2.1, ✅ v2.0 Complex Only  
**Purpose:** Manage platform-specific external disclosures

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Name | AutoNumber | Yes | Auto-number |
| Quarterly_KPI_Summary__c | Lookup | Yes | Links to KPI summary |
| Disclosure_Type__c | Picklist | Yes | SECR, TCFD, GRI, Other |
| Platform_Name__c | Text(80) | Yes | Platform identifier |
| Exception_Reason__c | Long Text Area | No | Why platform-specific disclosure needed |

**Total Fields:** 5

---

### 9. ImportRecord__c (Import Management)
**Status:** ❌ v3.0 Minimal, ✅ Import Mgmt + v3.0 (220h)  
**Purpose:** Staging object for bulk data import

#### Core Fields (Standard Import Management)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Name | AutoNumber | Auto-number |
| Status__c | Picklist | Pending, Processing, Complete, Error |
| Source_File_Name__c | Text(255) | Original file name |
| Processed_Date__c | DateTime | When processed |
| Error_Message__c | Long Text Area | Error details |

#### KPI Staging Fields (65 fields for 220h option)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Staging_Period__c | Text(20) | Period identifier from CSV |
| Staging_Account__c | Text(255) | Account name from CSV |
| Staging_KPI_HR_01__c | Number | HR KPI 1 staging value |
| Staging_KPI_HR_02__c | Number | HR KPI 2 staging value |
| ... (60 more KPI staging fields) | Number | All 60 KPIs |
| Staging_Revenue__c | Currency | Revenue staging value |

**Total Fields:** ~70 (5 core + 65 KPI staging fields)

---

## Custom Fields on Custom Objects

### Summary by Object

| Object | v3.0 Minimal | Import Mgmt + v3.0 | v2.1 Simplified | v2.0 Complex |
|--------|--------------|-------------------|-----------------|--------------|
| Quarterly_Reporting_Period__c | 5 | 5 | 8 | 8 |
| Quarterly_KPI_Summary__c | 63 | 63 | 73 | 73 |
| Quarterly_KPI_Qualitative__c | N/A | N/A | 9 | 9 |
| KPI_Definition__c | N/A | N/A | 10 | 10 |
| Environmental_Social_Link__c | N/A | N/A | 7 | 7 |
| Materiality_Impact_Link__c | N/A | N/A | 5 | 5 |
| Data_Fluctuation_Alert__c | N/A | N/A | N/A | 9 |
| External_Disclosure_Exception__c | N/A | N/A | N/A | 5 |
| ImportRecord__c | N/A | ~70 | N/A | N/A |
| **TOTAL** | **68** | **~138** | **121** | **140** |

---

## Custom Fields on Standard NZC Objects

### Summary by Option

| Standard Object | v3.0 Minimal | Import Mgmt + v3.0 | v2.1 Simplified | v2.0 Complex |
|----------------|--------------|-------------------|-----------------|--------------|
| **StnryAssetCrbnFtprnt** | 1 | 1 | 1 | 6 |
| **AnnualEmssnInventory** | 1 | 1 | 2 | 7 |
| **EmployeeDevelopmentSum** | 1 | 1 | 1 | 3 |
| **OrgIncidentSummary** | 0 | 0 | 1 | 3 |
| **DocumentClause** | 0 | 0 | 5 | 4 |
| **TOTAL** | **3** | **3** | **10** | **23** |

---

### StnryAssetCrbnFtprnt (Stationary Asset Carbon Footprint)

#### v3.0 Minimal / Import Mgmt + v3.0 (1 field)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Is_Estimated__c | Checkbox | Flag estimated vs measured data (US-014) |

#### v2.1 Simplified (1 field)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Is_Estimated__c | Checkbox | Flag estimated vs measured data |

#### v2.0 Complex (6 fields)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Is_Estimated__c | Checkbox | Flag estimated vs measured data |
| Platform__c | Lookup(Account) | Platform identifier |
| Fluctuation_Explanation__c | Long Text Area | YoY variance explanation |
| Change_Category__c | Picklist | Structural, Methodology, Data Quality |
| Evidence_Attached__c | Checkbox | Evidence file attached |
| Evidence_Count__c | Formula(Number) | Number of attached files |

---

### AnnualEmssnInventory (Annual Emissions Inventory)

#### v3.0 Minimal / Import Mgmt + v3.0 (1 field)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Is_Estimated__c | Checkbox | Flag estimated vs measured data (US-014) |

#### v2.1 Simplified (2 fields)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Is_Estimated__c | Checkbox | Flag estimated vs measured data |
| Platform__c | Lookup(Account) | Platform identifier |

#### v2.0 Complex (7 fields)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Is_Estimated__c | Checkbox | Flag estimated vs measured data |
| Platform__c | Lookup(Account) | Platform identifier |
| Reporting_Level__c | Picklist | Group, Platform, Both |
| Fluctuation_Explanation__c | Long Text Area | YoY variance explanation |
| Change_Category__c | Picklist | Structural, Methodology, Data Quality |
| Evidence_Attached__c | Checkbox | Evidence file attached |
| Evidence_Count__c | Formula(Number) | Number of attached files |

---

### EmployeeDevelopmentSum (Employee Development Summary)

#### All Options (1 field)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Is_Estimated__c | Checkbox | Flag estimated vs measured data (US-014) |

#### v2.0 Complex Only (2 additional fields)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Platform__c | Lookup(Account) | Platform identifier |
| Evidence_Attached__c | Checkbox | Evidence file attached |

---

### OrgIncidentSummary (Organization Incident Summary)

#### v3.0 Minimal / Import Mgmt + v3.0
**No custom fields**

#### v2.1 Simplified (1 field)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Platform__c | Lookup(Account) | Platform identifier |

#### v2.0 Complex (3 fields)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Platform__c | Lookup(Account) | Platform identifier |
| Evidence_Attached__c | Checkbox | Evidence file attached |
| Evidence_Count__c | Formula(Number) | Number of attached files |

---

### DocumentClause (Information Library)

#### v3.0 Minimal / Import Mgmt + v3.0
**No custom fields** (use standard object as-is)

#### v2.1 Simplified (5 fields)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| KPI_Reference__c | Text(80) | Links to KPI code |
| Quarterly_Period__c | Lookup(Quarterly_Reporting_Period__c) | Links to period |
| Platform__c | Lookup(Account) | Platform identifier |
| Fluctuation_Explanation__c | Long Text Area | YoY variance explanation |
| Change_Category__c | Picklist | Structural, Methodology, Data Quality |

#### v2.0 Complex (4 fields)
| Field API Name | Type | Purpose |
|----------------|------|---------|
| KPI_Reference__c | Text(80) | Links to KPI code |
| Quarterly_Period__c | Lookup(Quarterly_Reporting_Period__c) | Links to period |
| Fluctuation_Explanation__c | Long Text Area | YoY variance explanation |
| Change_Category__c | Picklist | Structural, Methodology, Data Quality |

---

## Automation Components

### Summary by Option

| Component Type | v3.0 Minimal | Import Mgmt + v3.0 | v2.1 Simplified | v2.0 Complex |
|----------------|--------------|-------------------|-----------------|--------------|
| **Flows** | 0 | 0 | 5 | 6 |
| **Apex Classes** | 0 | Batch (Import Mgmt) | 4 | 9 |
| **Apex Triggers** | 0 | 1 (Import Mgmt) | 0 | 3 |
| **Validation Rules** | 1 | 1 | 5 | 12 |
| **Process Builder** | 0 | 0 | 0 | 0 |
| **Workflow Rules** | 0 | 0 | 0 | 3 |

---

### Flows

#### v2.1 Simplified (5 Flows)

1. **Detect_Fluctuations_Create_DocumentClause**
   - Type: Scheduled Flow
   - Purpose: Detect YoY variances and create DocumentClause records
   - Frequency: Quarterly

2. **KPI_Submission_Validation**
   - Type: Record-Triggered Flow
   - Purpose: Validate required fields before submission
   - Trigger: Before Save

3. **Aggregate_Platform_to_Group**
   - Type: Record-Triggered Flow
   - Purpose: Roll up platform KPIs to group level
   - Trigger: After Save

4. **Auto_Create_Quarterly_Periods**
   - Type: Scheduled Flow
   - Purpose: Auto-create periods for next quarter
   - Frequency: Monthly

5. **Calculate_Quarterly_KPIs**
   - Type: Record-Triggered Flow
   - Purpose: Calculate derived KPIs and intensity metrics
   - Trigger: After Save

#### v2.0 Complex (6 Flows - Adds 1 more)

6. **Auto_Create_Fluctuation_Alerts**
   - Type: Record-Triggered Flow
   - Purpose: Auto-create Data_Fluctuation_Alert__c records
   - Trigger: After Save

---

### Apex Classes

#### Import Management + v3.0 (220h Option)
- **NZC_ImportRecordBatch** - Batch processing for imports
- **NZC_ImportRecordScheduler** - Scheduled job
- **NZC_ImportRecordManager** - Service class
- **NZC_ImportRecordTriggerHandler** - Trigger handler
- **Test Classes** (5+ test classes)

#### v2.1 Simplified (4 Classes)
- **QuarterlyKPICalculationService** - KPI calculations
- **KPIAggregationService** - Platform aggregation
- **QuarterlyKPICalculationBatch** - Batch processing
- **Test Classes** (4 test classes)

#### v2.0 Complex (9 Classes)
- **QuarterlyKPICalculationService** - KPI calculations
- **KPIAggregationService** - Platform aggregation
- **FluctuationDetectionService** - YoY variance detection
- **EvidenceManagementService** - File attachment tracking
- **QuarterlyKPICalculationBatch** - Batch processing
- **FluctuationDetectionBatch** - Batch variance detection
- **EvidenceCompletenessBatch** - Evidence tracking
- **Test Classes** (9 test classes)

---

### Validation Rules

#### v3.0 Minimal / Import Mgmt + v3.0 (1 rule)
- **Quarterly_Reporting_Period__c**: End_Date__c must be after Start_Date__c

#### v2.1 Simplified (5 rules)
- Quarterly_Reporting_Period__c: End_Date__c > Start_Date__c
- Quarterly_KPI_Summary__c: Required fields if Submission_Status__c = "Submitted"
- Quarterly_KPI_Summary__c: Account__c required
- Quarterly_KPI_Summary__c: Is_External_Disclosure_View__c requires Group Account
- Quarterly_KPI_Qualitative__c: Document_Clause__c required

#### v2.0 Complex (12 rules)
- All 5 from v2.1 PLUS:
- Quarterly_KPI_Summary__c: Estimated_Data_Percentage__c validation
- Data_Fluctuation_Alert__c: Investigation_Status__c required
- Data_Fluctuation_Alert__c: Explanation__c required if status = "Resolved"
- AnnualEmssnInventory: Platform__c required
- StnryAssetCrbnFtprnt: Evidence_Attached__c if Is_Estimated__c = TRUE
- AnnualEmssnInventory: Evidence_Attached__c if Is_Estimated__c = TRUE
- DocumentClause: Fluctuation_Explanation__c required if Change_Category__c is set

---

## Reports & Dashboards

### Summary by Option

| Component | v3.0 Minimal | Import Mgmt + v3.0 | v2.1 Simplified | v2.0 Complex |
|-----------|--------------|-------------------|-----------------|--------------|
| **Custom Report Types** | 1 | 1 | 2 | 3 |
| **Standard Reports** | 2 | 5 | 5 | 8 |
| **Dashboards** | 0 | 1 (optional) | 1 | 2 |
| **List Views** | 5 | 11 | 11 | 15 |

---

### Reports

#### v3.0 Minimal (2 Reports)
1. **Quarterly KPI Summary by Platform**
   - Type: Tabular
   - Fields: Period, Account, 10 key KPIs, 2 intensity metrics
   - Filter: Current fiscal year

2. **Data Quality - Estimated Flags**
   - Type: Tabular
   - Objects: StnryAssetCrbnFtprnt, AnnualEmssnInventory
   - Filter: Is_Estimated__c = TRUE

#### Import Mgmt + v3.0 (5 Reports)
1. **Quarterly KPI Summary (all platforms)** - Tabular
2. **Platform Comparison (matrix)** - Matrix
3. **Intensity Metrics** - Summary
4. **Estimated Data Report** - Tabular
5. **YoY Comparison (manual filter)** - Summary

#### v2.1 Simplified (5 Reports)
1. **Quarterly KPI Summary by Platform** - Tabular
2. **Platform Comparison Matrix** - Matrix
3. **Intensity Metrics Dashboard** - Summary
4. **Data Quality Report** - Tabular
5. **YoY Variance Analysis** - Summary

#### v2.0 Complex (8 Reports)
1. **Quarterly KPI Summary by Platform** - Tabular
2. **Platform Comparison Matrix** - Matrix
3. **Intensity Metrics Dashboard** - Summary
4. **Data Quality Report** - Tabular
5. **YoY Variance Analysis** - Summary
6. **Fluctuation Alerts Report** - Tabular
7. **Evidence Completeness Report** - Summary
8. **External Disclosure View** - Summary

---

### Dashboards

#### v3.0 Minimal
**No dashboards**

#### Import Mgmt + v3.0 (Optional - 1 Dashboard)
- **ESG KPI Dashboard**
  - 3 charts: KPI trends, platform comparison, data quality
  - Filters: Period, Platform

#### v2.1 Simplified (1 Dashboard)
- **ESG KPI Dashboard**
  - KPI trends chart
  - Platform comparison chart
  - Data quality indicator

#### v2.0 Complex (2 Dashboards)
- **ESG KPI Dashboard** (same as v2.1)
- **Data Quality & Compliance Dashboard**
  - Evidence completeness
  - Fluctuation alerts
  - Compliance status

---

## Import Management Components

### Status: ✅ Import Mgmt + v3.0 (220h) Only

#### Custom Metadata Types

1. **ConsumptionSetting__mdt** (1 record)
   - Rule name: ESG_KPI_Quarterly
   - Target object: Quarterly_KPI_Summary__c
   - Processing mode: Batch

2. **ConsumptionMapping__mdt** (60 records)
   - Maps CSV columns to KPI fields
   - One record per KPI field
   - Example: "HR_01_Headcount" → KPI_HR_01_Total_Headcount__c

3. **ConsumptionGeneralMapping__mdt** (2 records)
   - Maps Period column → Quarterly_Reporting_Period__c lookup
   - Maps Account column → Account__c lookup

#### Custom Settings

1. **NZCMasterSettings__c** (1 record)
   - Enable batch processing: TRUE
   - Batch size: 200
   - Error notification email: ESG Admin

#### Apex Components (Included in Import Management Package)
- NZC_ImportRecordBatch
- NZC_ImportRecordScheduler
- NZC_ImportRecordManager
- NZC_ImportRecordTriggerHandler
- NZC_ImportRecordTrigger (Trigger)
- Test classes (5+)

---

## Option Comparison Matrix

### Complete Customization Count

| Component | v3.0 Minimal (180h) | Import Mgmt + v3.0 (220h) | v2.1 Simplified | v2.0 Complex |
|-----------|---------------------|--------------------------|-----------------|--------------|
| **Custom Objects** | 2 | 3 | 6 | 8 |
| **Custom Fields (Custom Objects)** | 68 (v3.0) / 79+ (v3.1) / 87+ (v3.2) | ~138 | 121 | 140 |
| **Custom Fields (Standard Objects)** | 3 | 3 | 10 | 23 |
| **Total Custom Fields** | 71 (v3.0) / 82+ (v3.1) / 90+ (v3.2) | ~141 | 131 | 163 |
| **Flows** | 0 | 0 | 5 | 6 |
| **Apex Classes** | 0 | 5+ | 4 | 9 |
| **Apex Triggers** | 0 | 1 | 0 | 3 |
| **Validation Rules** | 1 | 1 | 5 | 12 |
| **Custom Report Types** | 1 | 1 | 2 | 3 |
| **Reports** | 2 | 5 | 5 | 8 |
| **Dashboards** | 0 | 1 | 1 | 2 |
| **List Views** | 5 | 11 | 11 | 15 |
| **Custom Metadata Types** | 0 | 3 | 0 | 0 |
| **Custom Settings** | 0 | 1 | 0 | 0 |

---

## Implementation Effort Summary

| Option | Build Hours | Customizations | Complexity |
|--------|-------------|----------------|------------|
| **v3.0 Minimal (180h)** | 180h | 71 fields, 2 objects, 0 automation | Low |
| **Import Mgmt + v3.0 (220h)** | 220h | ~141 fields, 3 objects, Import Mgmt | Medium |
| **v2.1 Simplified** | ~400h | 131 fields, 6 objects, 5 flows | Medium-High |
| **v2.0 Complex** | ~600h | 163 fields, 8 objects, 6 flows, 9 Apex classes | High |

---

## Notes

1. **v3.0 Minimal** focuses on core data collection only - no automation
2. **Import Mgmt + v3.0** adds bulk import capability but keeps minimal automation
3. **v2.1 Simplified** adds basic automation and platform aggregation
4. **v2.0 Complex** includes full automation, evidence management, and variance detection

5. **60 KPI Fields** are consistent across all options (except Import Mgmt adds staging fields)

6. **DocumentClause** usage:
   - v3.0: Use standard object as-is (no custom fields)
   - v2.1/v2.0: Add custom fields for KPI linking

7. **Account Hierarchy** is used for platform/group distinction in v2.1/v2.0 (no custom Platform__c fields needed)

---

*This inventory provides a complete reference for all customizations across all implementation options. Use this document to compare options and plan deployments.*
