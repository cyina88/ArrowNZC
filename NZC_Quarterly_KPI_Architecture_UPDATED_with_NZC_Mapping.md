# Net Zero Cloud Quarterly KPI Architecture - UPDATED
## Incorporating Arrow Source to NZC Object Mapping

**Document Version:** 3.1 (Updated with NZC Object Mapping)  
**Date:** February 11, 2026  
**Update:** Incorporates mapping from "Analyze social and governance rows in the Salesfo... - S&G Analysis.csv"

---

## Executive Summary

### Key Update

This version incorporates the **Arrow Source to NZC Object mapping** to enhance integration between Quarterly_KPI_Summary__c and Net Zero Cloud standard objects. This provides:

1. **Direct relationships** to NZC source objects via Lookup fields
2. **Formula fields** to pull data from NZC objects where applicable
3. **Better traceability** from KPIs to source data
4. **Enhanced reporting** capabilities

---

## Arrow Source to NZC Object Mapping

### Mapping Table

| Arrow Source | Key KPI Themes | Most Likely NZC Object | Mapping Status |
|--------------|----------------|------------------------|----------------|
| **HR** | Headcount, FTE, Turnover, Hires | EmployeeDemographicSum | High Alignment: Arrow's counts match NZC's Employee Count (Double) |
| **HR** | Gender Pay Gap, Diversity, Board Composition | DivrsEquityInclSum, EmploymentCompensationSummary | High Alignment: NZC uses Diversity Category and Remuneration picklists |
| **HR / InfoSec** | Health & Safety, Cyber Incidents, Data Breaches | OrgIncidentSummary | High Alignment: Arrow units (#) map to Incident Count |
| **InfoSec / ESG** | Phishing training, PRI training, ESG awareness | EmployeeDevelopmentSum | Aligned: Map to Average Training Time or Employee Count by Program Category |
| **Vendor Mgmt** | Payment practices, Days to pay | OrgPaymentPracSummary | High Alignment: Maps to G1 Average Number of Days to Pay Invoice |
| **Tax** | Tax paid by jurisdiction | TaxDisclosureSummary | High Alignment: Maps to Customer Tax Collected / Employee Tax Withheld |
| **Platforms** | Volunteering, Community Donations, NPS | SocialContributionSum, EconomicPerformanceSum | Aligned: Quantitative anchors map to Total Amount |

---

## Updated Architecture: Enhanced Integration

### Enhanced Quarterly_KPI_Summary__c Object

#### Core Fields (Unchanged)

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| Name | AutoNumber | Yes | Auto-number |
| Quarterly_Reporting_Period__c | Master-Detail | Yes | Links to period |
| Account__c | Lookup(Account) | Yes | Links to Platform/Group |

#### NEW: NZC Object Lookup Fields

| Field API Name | Type | Required | Purpose | Maps To |
|----------------|------|----------|---------|---------|
| **Related_EmployeeDemographicSum__c** | Lookup(EmployeeDemographicSum) | No | Links to HR demographic data | HR: Headcount, FTE, Turnover, Hires |
| **Related_DivrsEquityInclSum__c** | Lookup(DivrsEquityInclSum) | No | Links to diversity/equity data | HR: Gender Pay Gap, Diversity, Board Composition |
| **Related_EmploymentCompensationSummary__c** | Lookup(EmploymentCompensationSummary) | No | Links to compensation data | HR: Gender Pay Gap, Diversity, Board Composition |
| **Related_OrgIncidentSummary__c** | Lookup(OrgIncidentSummary) | No | Links to incident data | HR/InfoSec: Health & Safety, Cyber Incidents, Data Breaches |
| **Related_EmployeeDevelopmentSum__c** | Lookup(EmployeeDevelopmentSum) | No | Links to training/development data | InfoSec/ESG: Phishing training, PRI training, ESG awareness |
| **Related_OrgPaymentPracSummary__c** | Lookup(OrgPaymentPracSummary) | No | Links to payment practices data | Vendor Mgmt: Payment practices, Days to pay |
| **Related_TaxDisclosureSummary__c** | Lookup(TaxDisclosureSummary) | No | Links to tax disclosure data | Tax: Tax paid by jurisdiction |
| **Related_SocialContributionSum__c** | Lookup(SocialContributionSum) | No | Links to social contribution data | Platforms: Volunteering, Community Donations |
| **Related_EconomicPerformanceSum__c** | Lookup(EconomicPerformanceSum) | No | Links to economic performance data | Platforms: NPS, Economic metrics |

**Total New Lookup Fields:** 9

---

### Enhanced KPI Field Mapping

#### HR KPIs (10 fields) - Enhanced with NZC Integration

| KPI Field | Source | NZC Object | NZC Field | Formula Field Option |
|-----------|--------|------------|-----------|---------------------|
| **KPI_HR_01_Total_Headcount__c** | Manual Entry OR NZC | EmployeeDemographicSum | EmployeeCount | ✅ `Related_EmployeeDemographicSum__r.EmployeeCount` |
| **KPI_HR_02_Women_Percentage__c** | Manual Entry OR NZC | DivrsEquityInclSum | Gender-related fields | ⚠️ Requires calculation from multiple fields |
| **KPI_HR_03_Average_Training_Hours__c** | Manual Entry OR NZC | EmployeeDevelopmentSum | AverageTrainingTime | ✅ `Related_EmployeeDevelopmentSum__r.AverageTrainingTime` |
| **KPI_HR_04_Employee_Turnover_Rate__c** | Manual Entry | EmployeeDemographicSum | (Calculate from records) | ⚠️ Requires aggregation logic |
| **KPI_HR_05_Gender_Diversity_Ratio__c** | Manual Entry OR NZC | DivrsEquityInclSum | Diversity fields | ⚠️ Requires calculation |
| **KPI_HR_06_New_Hires__c** | Manual Entry | EmployeeDemographicSum | (Calculate from records) | ⚠️ Requires aggregation logic |
| **KPI_HR_07_Promotions__c** | Manual Entry | EmployeeDemographicSum | (Not in NZC) | ❌ No NZC source |
| **KPI_HR_08_Employee_Satisfaction_Score__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_HR_09_Training_Completion_Rate__c** | Manual Entry OR NZC | EmployeeDevelopmentSum | (Calculate from records) | ⚠️ Requires aggregation logic |
| **KPI_HR_10_Remote_Work_Percentage__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |

**NZC Integration Coverage:** 3 out of 10 HR KPIs can pull from NZC objects directly

---

#### Governance KPIs (10 fields) - Enhanced with NZC Integration

| KPI Field | Source | NZC Object | NZC Field | Formula Field Option |
|-----------|--------|------------|-----------|---------------------|
| **KPI_Gov_01_Board_Diversity_Percentage__c** | Manual Entry OR NZC | DivrsEquityInclSum | Board diversity fields | ⚠️ Requires calculation |
| **KPI_Gov_02_Ethics_Training_Completion__c** | Manual Entry OR NZC | EmployeeDevelopmentSum | Training completion fields | ⚠️ Requires aggregation logic |
| **KPI_Gov_03_Compliance_Violations__c** | Manual Entry OR NZC | OrgIncidentSummary | IncidentCount (filtered by type) | ✅ `Related_OrgIncidentSummary__r.IncidentCount` (with filter) |
| **KPI_Gov_04_Whistleblower_Reports__c** | Manual Entry OR NZC | OrgIncidentSummary | IncidentCount (filtered by type) | ✅ `Related_OrgIncidentSummary__r.IncidentCount` (with filter) |
| **KPI_Gov_05_Audit_Findings_Resolved__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_Gov_06_Policy_Updates__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_Gov_07_Stakeholder_Engagement_Sessions__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_Gov_08_ESG_Committee_Meetings__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_Gov_09_Transparency_Score__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_Gov_10_Risk_Assessments_Completed__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |

**NZC Integration Coverage:** 2 out of 10 Governance KPIs can pull from NZC objects directly

---

#### InfoSec KPIs (10 fields) - Enhanced with NZC Integration

| KPI Field | Source | NZC Object | NZC Field | Formula Field Option |
|-----------|--------|------------|-----------|---------------------|
| **KPI_InfoSec_01_Security_Incidents__c** | Manual Entry OR NZC | OrgIncidentSummary | IncidentCount (filtered by type) | ✅ `Related_OrgIncidentSummary__r.IncidentCount` (with filter) |
| **KPI_InfoSec_02_Customer_NPS__c** | Manual Entry OR NZC | EconomicPerformanceSum | NPS-related fields | ⚠️ Requires field identification |
| **KPI_InfoSec_03_Data_Breaches__c** | Manual Entry OR NZC | OrgIncidentSummary | IncidentCount (filtered by type) | ✅ `Related_OrgIncidentSummary__r.IncidentCount` (with filter) |
| **KPI_InfoSec_04_Security_Training_Completion__c** | Manual Entry OR NZC | EmployeeDevelopmentSum | Training completion fields | ⚠️ Requires aggregation logic |
| **KPI_InfoSec_05_Vulnerability_Scans__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_InfoSec_06_Patched_Systems_Percentage__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_InfoSec_07_Compliance_Audits_Passed__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_InfoSec_08_Access_Control_Violations__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_InfoSec_09_Security_Certifications__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_InfoSec_10_Incident_Response_Time_Hours__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |

**NZC Integration Coverage:** 3 out of 10 InfoSec KPIs can pull from NZC objects directly

---

#### Finance KPIs (10 fields) - Enhanced with NZC Integration

| KPI Field | Source | NZC Object | NZC Field | Formula Field Option |
|-----------|--------|------------|-----------|---------------------|
| **KPI_Finance_01_Revenue_GBP__c** | Manual Entry OR NZC | EconomicPerformanceSum | Revenue fields | ⚠️ Requires field identification |
| **KPI_Finance_02_Profit_Margin__c** | Manual Entry OR NZC | EconomicPerformanceSum | Profit margin fields | ⚠️ Requires field identification |
| **KPI_Finance_03_Operating_Costs__c** | Manual Entry OR NZC | EconomicPerformanceSum | Operating cost fields | ⚠️ Requires field identification |
| **KPI_Finance_04_Investment_Amount__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_Finance_05_Tax_Paid__c** | Manual Entry OR NZC | TaxDisclosureSummary | Tax paid fields | ✅ `Related_TaxDisclosureSummary__r.[TaxField]` (field TBD) |
| **KPI_Finance_06_Charitable_Donations__c** | Manual Entry OR NZC | SocialContributionSum | Donation amount fields | ✅ `Related_SocialContributionSum__r.[DonationField]` (field TBD) |
| **KPI_Finance_07_ESG_Investment_Percentage__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_Finance_08_Sustainable_Revenue_Pct__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_Finance_09_Carbon_Offset_Cost__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |
| **KPI_Finance_10_ESG_Budget_Allocation__c** | Manual Entry | (Not in NZC) | (Not in NZC) | ❌ No NZC source |

**NZC Integration Coverage:** 3 out of 10 Finance KPIs can pull from NZC objects directly

---

#### Investment KPIs (10 fields)

**No NZC Object Mapping** - All Investment KPIs remain manual entry.

---

#### Environmental KPIs (10 fields)

**Note:** Environmental KPIs map to StnryAssetCrbnFtprnt and AnnualEmssnInventory (already documented in NZC_Integration_Analysis.md). These are annual objects, so quarterly values require manual proration.

---

#### Platform KPIs (via Platforms mapping)

| KPI Theme | Source | NZC Object | NZC Field | Formula Field Option |
|-----------|--------|------------|-----------|---------------------|
| **Volunteering** | Manual Entry OR NZC | SocialContributionSum | Volunteering amount/hours | ✅ `Related_SocialContributionSum__r.[VolunteerField]` (field TBD) |
| **Community Donations** | Manual Entry OR NZC | SocialContributionSum | Donation amount | ✅ `Related_SocialContributionSum__r.[DonationField]` (field TBD) |
| **NPS** | Manual Entry OR NZC | EconomicPerformanceSum | NPS fields | ⚠️ Requires field identification |

---

## NEW: Formula Fields for NZC Integration

### Direct Pull Formula Fields

These formula fields automatically pull values from related NZC objects:

| Formula Field API Name | Formula | Purpose |
|------------------------|---------|---------|
| **Source_HR_Headcount__c** | `Related_EmployeeDemographicSum__r.EmployeeCount` | Pulls headcount from NZC |
| **Source_Training_Hours__c** | `Related_EmployeeDevelopmentSum__r.AverageTrainingTime` | Pulls training hours from NZC |
| **Source_Incident_Count__c** | `Related_OrgIncidentSummary__r.IncidentCount` | Pulls incident count from NZC |
| **Source_Tax_Paid__c** | `Related_TaxDisclosureSummary__r.[TaxField]` | Pulls tax paid from NZC (field TBD) |
| **Source_Donations__c** | `Related_SocialContributionSum__r.[DonationField]` | Pulls donations from NZC (field TBD) |

### Hybrid Fields (Formula with Manual Override)

These fields use NZC data if available, otherwise use manual entry:

| Formula Field API Name | Formula | Purpose |
|------------------------|---------|---------|
| **KPI_HR_01_Total_Headcount_Auto__c** | `IF(ISBLANK(Related_EmployeeDemographicSum__c), KPI_HR_01_Total_Headcount__c, Related_EmployeeDemographicSum__r.EmployeeCount)` | Auto-populates from NZC if linked |

**Note:** This approach requires keeping both manual entry fields AND formula fields, which may be complex. Alternative: Use manual entry fields only, with formula fields showing source values for comparison.

---

## Updated Data Model

### Quarterly_KPI_Summary__c Object Structure

```
Quarterly_KPI_Summary__c (Custom Object)
├── Core Fields (3)
│   ├── Name (AutoNumber)
│   ├── Quarterly_Reporting_Period__c (Master-Detail)
│   └── Account__c (Lookup: Account)
│
├── NZC Object Lookups (9) [NEW]
│   ├── Related_EmployeeDemographicSum__c
│   ├── Related_DivrsEquityInclSum__c
│   ├── Related_EmploymentCompensationSummary__c
│   ├── Related_OrgIncidentSummary__c
│   ├── Related_EmployeeDevelopmentSum__c
│   ├── Related_OrgPaymentPracSummary__c
│   ├── Related_TaxDisclosureSummary__c
│   ├── Related_SocialContributionSum__c
│   └── Related_EconomicPerformanceSum__c
│
├── KPI Fields (60) - Unchanged
│   ├── HR KPIs (10)
│   ├── Finance KPIs (10)
│   ├── InfoSec KPIs (10)
│   ├── Investment KPIs (10)
│   ├── Environmental KPIs (10)
│   └── Governance KPIs (10)
│
├── Intensity Metrics (2 Formula Fields) - Unchanged
│   ├── Emissions_Intensity_Per_Revenue__c
│   └── Energy_Intensity_Per_Employee__c
│
└── Source Data Formula Fields (5+) [NEW]
    ├── Source_HR_Headcount__c
    ├── Source_Training_Hours__c
    ├── Source_Incident_Count__c
    ├── Source_Tax_Paid__c
    └── Source_Donations__c
```

**Total Fields:** 79+ (3 core + 9 lookups + 60 KPIs + 2 intensity + 5+ source formulas)

---

## Updated Custom Fields on Standard Objects

### Additional Fields Needed (Beyond Current Is_Estimated__c)

**No additional fields required** - The integration uses existing NZC object fields via Lookup relationships.

**Current Custom Fields (Unchanged):**
- StnryAssetCrbnFtprnt: Is_Estimated__c (1 field)
- AnnualEmssnInventory: Is_Estimated__c (1 field)
- EmployeeDevelopmentSum: Is_Estimated__c (1 field)
- OrgIncidentSummary: 0 fields
- **NEW:** No additional fields needed for other NZC objects

**Total Custom Fields on Standard Objects:** 3 (unchanged)

---

## Data Entry Process (Updated)

### Step 1: Link to NZC Source Records (NEW)

**For each Quarterly_KPI_Summary__c record:**

1. **Link HR Data:**
   - Find EmployeeDemographicSum record for the quarter/platform
   - Set Related_EmployeeDemographicSum__c lookup
   - Find EmployeeDevelopmentSum record (if training data exists)
   - Set Related_EmployeeDevelopmentSum__c lookup
   - Find DivrsEquityInclSum record (if diversity data exists)
   - Set Related_DivrsEquityInclSum__c lookup

2. **Link Governance/InfoSec Data:**
   - Find OrgIncidentSummary records for the quarter/platform
   - Set Related_OrgIncidentSummary__c lookup (may need multiple records)

3. **Link Finance Data:**
   - Find TaxDisclosureSummary record (if tax data exists)
   - Set Related_TaxDisclosureSummary__c lookup
   - Find EconomicPerformanceSum record (if revenue/NPS data exists)
   - Set Related_EconomicPerformanceSum__c lookup

4. **Link Platform Data:**
   - Find SocialContributionSum record (if volunteering/donations exist)
   - Set Related_SocialContributionSum__c lookup

### Step 2: Review Auto-Populated Values (NEW)

**Formula fields automatically show source values:**
- Source_HR_Headcount__c shows value from EmployeeDemographicSum
- Source_Training_Hours__c shows value from EmployeeDevelopmentSum
- Source_Incident_Count__c shows value from OrgIncidentSummary

**User Decision:**
- Use source value → Copy to manual KPI field
- Override source value → Enter different value in manual KPI field
- No source available → Enter value manually

### Step 3: Enter Manual KPI Values (Unchanged)

**Enter remaining KPIs manually:**
- KPIs without NZC sources (Investment KPIs, etc.)
- KPIs where source value needs adjustment
- KPIs where NZC record doesn't exist for the quarter

---

## Reporting Enhancements

### Enhanced Report Types

**Report Type: Quarterly KPI Summary with NZC Sources**

```
Primary Object: Quarterly_KPI_Summary__c
Related Objects:
- Account
- Quarterly_Reporting_Period__c
- EmployeeDemographicSum (via Related_EmployeeDemographicSum__c)
- EmployeeDevelopmentSum (via Related_EmployeeDevelopmentSum__c)
- OrgIncidentSummary (via Related_OrgIncidentSummary__c)
- TaxDisclosureSummary (via Related_TaxDisclosureSummary__c)
- SocialContributionSum (via Related_SocialContributionSum__c)
- EconomicPerformanceSum (via Related_EconomicPerformanceSum__c)
```

**Report Columns:**
- Period, Account, Platform
- KPI_HR_01_Total_Headcount__c (Manual Entry)
- Source_HR_Headcount__c (From NZC)
- Variance = KPI - Source (Formula)
- [Repeat for other KPIs with NZC sources]

**Benefits:**
- ✅ See manual entry vs. NZC source side-by-side
- ✅ Identify discrepancies
- ✅ Audit trail to source records
- ✅ Single report shows all data

---

## Implementation Impact

### Additional Customization Required

| Component | Count | Effort | Notes |
|-----------|-------|--------|-------|
| **Lookup Fields** | 9 fields | +4 hours | Add 9 lookup fields to Quarterly_KPI_Summary__c |
| **Formula Fields** | 5+ fields | +3 hours | Add source data formula fields |
| **Page Layout Updates** | 1 layout | +1 hour | Add lookup fields to layout |
| **Report Type Updates** | 1 report type | +2 hours | Add related objects to report type |
| **Documentation** | - | +2 hours | Update user guides with linking process |
| **Testing** | - | +3 hours | Test lookup relationships and formulas |
| **TOTAL** | - | **+15 hours** | Adds ~$2,250-$3,000 to project |

---

## Benefits of Enhanced Integration

### ✅ Benefit #1: Source Traceability

**Before:**
- Cannot identify which NZC record was used for KPI value
- No audit trail to source data

**After:**
- Direct Lookup links to source NZC records
- Can navigate from KPI to source record
- Better audit trail

---

### ✅ Benefit #2: Data Quality Validation

**Before:**
- Manual entry only
- No way to compare manual entry vs. source data

**After:**
- Formula fields show source values
- Reports can show variance (Manual Entry vs. NZC Source)
- Users can identify discrepancies

---

### ✅ Benefit #3: Reduced Manual Entry

**Before:**
- All KPIs entered manually
- Users must find NZC records separately

**After:**
- Some KPIs can auto-populate from NZC (via formulas)
- Users link to NZC records once, formulas pull values
- Reduced data entry time (estimated 10-15% reduction)

---

### ✅ Benefit #4: Better Reporting

**Before:**
- Must create separate reports on NZC objects
- Manual Excel consolidation

**After:**
- Single report shows KPIs + NZC source data
- Can compare manual entry vs. source
- Better insights and analysis

---

## Limitations

### ⚠️ Limitation #1: Not All KPIs Have NZC Sources

**Reality:**
- Only ~15-20 out of 60 KPIs (25-33%) have direct NZC sources
- Remaining KPIs still require manual entry
- Investment KPIs have no NZC mapping

**Impact:**
- Still need manual entry for majority of KPIs
- Integration benefits are partial, not complete

---

### ⚠️ Limitation #2: NZC Objects May Not Have Quarterly Data

**Reality:**
- Many NZC objects link to DisclsReportingPeriod (annual periods)
- May not have quarterly records
- Users may need to create NZC records quarterly first

**Impact:**
- Additional data entry overhead (create NZC records + link to KPIs)
- May not reduce manual effort as much as expected

---

### ⚠️ Limitation #3: Formula Field Complexity

**Reality:**
- Formula fields can only reference direct relationships
- Cannot filter or aggregate (e.g., "sum of incidents where type = security")
- Complex calculations require Apex/Flow

**Impact:**
- Some KPIs cannot be fully automated via formulas
- May still need manual entry even with NZC links

---

## Recommendation

### ✅ **ADOPT** Enhanced Integration (Optional Enhancement)

**Recommendation:** Add NZC object Lookup fields and formula fields as an **optional enhancement** (+15 hours).

**Benefits:**
- ✅ Better source traceability
- ✅ Data quality validation
- ✅ Reduced manual entry (10-15%)
- ✅ Better reporting

**Considerations:**
- ⚠️ Only benefits 25-33% of KPIs
- ⚠️ May require quarterly NZC records to be created first
- ⚠️ Adds complexity to data entry process

**Decision Framework:**
- ✅ **Add if:** You want better audit trail and data quality validation
- ✅ **Add if:** NZC objects already have quarterly data
- ⚠️ **Skip if:** Budget is tight and manual entry is acceptable
- ⚠️ **Skip if:** NZC objects only have annual data (no quarterly records)

---

## Updated Customization Inventory

### Custom Objects: 2 (Unchanged)

1. Quarterly_Reporting_Period__c (unchanged)
2. Quarterly_KPI_Summary__c (enhanced with 9 lookup fields)

### Custom Fields on Custom Objects: 79+ (Up from 68)

- Core fields: 3 (unchanged)
- NZC Lookup fields: 9 (NEW)
- KPI fields: 60 (unchanged)
- Intensity metrics: 2 (unchanged)
- Source formula fields: 5+ (NEW)

### Custom Fields on Standard Objects: 3 (Unchanged)

- StnryAssetCrbnFtprnt: Is_Estimated__c (1 field)
- AnnualEmssnInventory: Is_Estimated__c (1 field)
- EmployeeDevelopmentSum: Is_Estimated__c (1 field)

### Implementation Effort: +15 hours

**Total Build Hours:** 195 hours (180 base + 15 enhancement)

---

## Next Steps

1. ✅ **Review NZC object field schemas** to identify exact field names for formula fields
2. ✅ **Test Lookup relationships** in sandbox
3. ✅ **Create formula fields** for direct pulls
4. ✅ **Update page layouts** to include lookup fields
5. ✅ **Update report types** to include related objects
6. ✅ **Update user documentation** with linking process
7. ✅ **Test data entry workflow** with NZC integration

---

*This update enhances the architecture with better NZC integration while maintaining the simplicity of the v3.0 Minimal design.*
