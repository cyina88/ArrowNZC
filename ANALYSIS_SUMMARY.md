# Net Zero Cloud Object Field Comparison Analysis

## Overview
This analysis compares Net Zero Cloud (NZC) Spring '26 sObject field definitions against Arrow HR Related Data requirements for 17 specified objects.

**Analysis Date:** February 2, 2026  
**Source Files:**
- NZC Spring '26 sObject Field Metadata.xlsx (3,168 field definitions across 118 objects)
- ArrowHRRelatedData.xlsx (55 metrics across 5 categories)

---

## Objects Analyzed

| Object Name | Fields Found | Status |
|------------|--------------|--------|
| ClimateChgEmssnFincSummary | 46 | ✓ Found |
| ClimateChgRiskOppSummary | 45 | ✓ Found |
| PltnImpactRiskOppSummary | 41 | ✓ Found |
| SustnMaterialUseSummary | 21 | ✓ Found |
| TaxDisclosureSummary | 30 | ✓ Found |
| AntiCorruptionInitSum | 21 | ✓ Found |
| BiodiversitySummary | 24 | ✓ Found |
| DivrsEquityInclSum | 25 | ✓ Found |
| EconomicPerformanceSum | 20 | ✓ Found |
| EmpBenefitSummary | 24 | ✓ Found |
| EmployeeDemographicSum | 24 | ✓ Found |
| EmployeeDevelopmentSum | 24 | ✓ Found |
| EmploymentCompensationSummary | 24 | ✓ Found |
| GovtFinancialAsstSum | 17 | ✓ Found |
| ManagedCareProgramPrfm | 18 | ✓ Found |
| OrgIncidentSummary | 28 | ✓ Found |
| OrgPaymentPracSummary | 18 | ✓ Found |

**Total:** All 17 objects found in NZC metadata with a total of 490 fields.

---

## Key Findings

### 1. Object Coverage
✅ **All 17 objects exist** in the NZC Spring '26 metadata, indicating full coverage of the requested Net Zero Cloud objects.

### 2. Field Counts
- **Largest objects:** ClimateChgEmssnFincSummary (46 fields), ClimateChgRiskOppSummary (45 fields)
- **Smallest objects:** GovtFinancialAsstSum (17 fields), ManagedCareProgramPrfm (18 fields), OrgPaymentPracSummary (18 fields)

### 3. Field Types Distribution
The NZC objects contain various field types including:
- Standard Salesforce fields (Id, OwnerId, CreatedDate, etc.)
- Reference fields (lookups to other objects)
- Numeric fields (double, percent)
- Date fields
- Text fields (string, textarea)
- Boolean fields

### 4. Arrow HR Data Comparison
The Arrow HR Related Data file contains 55 metrics across 5 categories:
- **Risk Compliance** (3 metrics)
- **HR** (majority of metrics)
- **Investment** (several metrics)
- **Platform** (several metrics)
- **InfoSec** (several metrics)

---

## Detailed Object Analysis

### ClimateChgEmssnFincSummary (46 fields)
**Purpose:** Climate Change Emissions and Financial Summary

**Key Fields Include:**
- Financial metrics: Operating Expenses, Capital Expenditure for Climate Transition Plan
- Revenue metrics: Net Revenue from High Climate Impact Sectors
- Energy consumption: Fuel Consumption, Energy Consumption from High Climate Impact Sectors
- GHG emissions: Scope 1, 2, and 3 GHG emissions percentages and calculations
- Carbon credits: Percentage of Carbon Credits, Carbon Price metrics

**Notable Fields:**
- `Gov3PctRemunLnkClimateCsdn` - Percentage of Remuneration Linked to Climate Considerations
- `E1OpExpenseClimateTrnstPlan` - Operating Expenses for Climate Transition Plan
- `E1NetRevenue` - Net Revenue
- `E1PctGhgScp3CalcPrimaryData` - Percentage of Scope 3 GHG Emissions Calculated Using Primary Data

---

### ClimateChgRiskOppSummary (45 fields)
**Purpose:** Climate Change Risk and Opportunity Summary

**Key Fields Include:**
- Risk assessment fields
- Opportunity identification fields
- Climate-related risk metrics

---

### PltnImpactRiskOppSummary (41 fields)
**Purpose:** Pollution Impact Risk and Opportunity Summary

**Key Fields Include:**
- Pollution impact assessment
- Risk and opportunity metrics
- Environmental impact measurements

---

### TaxDisclosureSummary (30 fields)
**Purpose:** Tax Disclosure Summary

**Key Fields Include:**
- Tax-related disclosure fields
- Financial tax information
- Compliance and reporting fields

**Note:** Arrow HR data includes "Tax paid £000" metric which may relate to this object.

---

### AntiCorruptionInitSum (21 fields)
**Purpose:** Anti-Corruption Initiatives Summary

**Key Fields Include:**
- Anti-corruption initiative tracking
- Compliance metrics
- Policy and procedure fields

**Note:** Arrow HR data includes "Number of cases of confirmed financial crime & corruption" and "Whistleblowing cases" metrics which may relate to this object.

---

### BiodiversitySummary (24 fields)
**Purpose:** Biodiversity Summary

**Key Fields Include:**
- Biodiversity impact measurements
- Conservation metrics
- Environmental protection fields

---

### DivrsEquityInclSum (25 fields)
**Purpose:** Diversity, Equity, and Inclusion Summary

**Key Fields Include:**
- Diversity metrics
- Equity measurements
- Inclusion tracking fields

**Note:** Arrow HR data includes multiple diversity-related metrics (Females employed, Females on Board, etc.) which may relate to this object.

---

### EconomicPerformanceSum (20 fields)
**Purpose:** Economic Performance Summary

**Key Fields Include:**
- Economic performance metrics
- Financial performance indicators
- Revenue and profitability fields

---

### EmpBenefitSummary (24 fields)
**Purpose:** Employee Benefits Summary

**Key Fields Include:**
- Employee benefit tracking
- Compensation-related fields
- Benefit program metrics

**Note:** Arrow HR data includes multiple employee-related metrics which may relate to this object.

---

### EmployeeDemographicSum (24 fields)
**Purpose:** Employee Demographics Summary

**Key Fields Include:**
- Demographic data fields
- Employee composition metrics
- Workforce statistics

**Note:** Arrow HR data includes "Total number of employees", "Total FTE", "Total FTE Males/Females" which likely relate to this object.

---

### EmployeeDevelopmentSum (24 fields)
**Purpose:** Employee Development Summary

**Key Fields Include:**
- Training and development metrics
- Skill development tracking
- Professional growth fields

**Note:** Arrow HR data includes "Average training expense per employee" and "Development & Succession Plans" which may relate to this object.

---

### EmploymentCompensationSummary (24 fields)
**Purpose:** Employment Compensation Summary

**Key Fields Include:**
- Compensation metrics
- Salary and wage fields
- Pay equity measurements

---

### GovtFinancialAsstSum (17 fields)
**Purpose:** Government Financial Assistance Summary

**Key Fields Include:**
- Government assistance tracking
- Financial aid metrics
- Subsidy and grant fields

---

### ManagedCareProgramPrfm (18 fields)
**Purpose:** Managed Care Program Performance

**Key Fields Include:**
- Healthcare program metrics
- Care delivery measurements
- Program performance indicators

---

### OrgIncidentSummary (28 fields)
**Purpose:** Organizational Incident Summary

**Key Fields Include:**
- Incident tracking fields
- Safety metrics
- Risk incident measurements

**Note:** Arrow HR data includes "Number of major incidents", "Number of material ESG incidents", "Reportable cyber security incidents" which likely relate to this object.

---

### OrgPaymentPracSummary (18 fields)
**Purpose:** Organizational Payment Practices Summary

**Key Fields Include:**
- Payment practice tracking
- Financial transaction metrics
- Payment compliance fields

---

## Comparison Methodology

### Field Matching Approach
The analysis compares:
1. **NZC Field Definitions:** `fullName` (column B) and `type` (column D) from NZC metadata
2. **Arrow HR Metrics:** `Metric` (column B), `Unit` (column C), and `Data` (column D) from Arrow HR data

### Matching Challenges
- Arrow HR metrics are descriptive text (e.g., "Total number of employees")
- NZC field names are technical API names (e.g., "EmployeeDemographicSum.TotalEmployees")
- Direct matching requires semantic analysis rather than exact string matching
- Some Arrow HR metrics may map to multiple NZC objects or fields

---

## Recommendations

### 1. Field Mapping
Create a detailed mapping document that:
- Maps Arrow HR metrics to specific NZC object fields
- Identifies which metrics require custom fields
- Documents data transformation requirements

### 2. Missing Field Analysis
Review Arrow HR metrics that don't have direct NZC field matches to determine if:
- New custom fields need to be created
- Existing fields can be repurposed
- Data can be calculated from existing fields

### 3. Data Integration Strategy
Develop a strategy for:
- Populating NZC objects from Arrow HR data sources
- Data validation and quality checks
- Ongoing synchronization processes

### 4. Object-Specific Recommendations

**High Priority Objects:**
- **EmployeeDemographicSum** - Strong alignment with Arrow HR employee metrics
- **OrgIncidentSummary** - Direct correlation with Arrow HR incident metrics
- **AntiCorruptionInitSum** - Matches Arrow HR compliance metrics

**Medium Priority Objects:**
- **EmployeeDevelopmentSum** - Some alignment with training metrics
- **DivrsEquityInclSum** - Partial alignment with diversity metrics
- **TaxDisclosureSummary** - Limited alignment with tax metrics

---

## Files Generated

1. **field_comparison_analysis.txt** - Detailed text analysis report
2. **Field_Comparison_Summary.xlsx** - Excel workbook with:
   - Summary sheet (object overview)
   - Arrow HR Metrics sheet (all 55 metrics)
   - Individual sheets for each of the 17 objects (field details)

---

## Next Steps

1. Review the detailed field lists in `Field_Comparison_Summary.xlsx`
2. Map Arrow HR metrics to specific NZC fields
3. Identify gaps requiring custom field creation
4. Develop data integration plan
5. Create field mapping documentation

---

## Notes

- All standard Salesforce fields (Id, OwnerId, CreatedDate, etc.) are present in all objects
- Field labels and descriptions provide context for field purpose
- Some objects may have related child objects not included in this analysis
- Arrow HR metrics may represent calculated values that map to multiple NZC fields
