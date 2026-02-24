# Architecture Update Summary: NZC Object Mapping Integration
## Incorporating Arrow Source to NZC Object Mapping

**Date:** February 11, 2026  
**Update Version:** v3.0 → v3.1  
**Source:** "Analyze social and governance rows in the Salesfo... - S&G Analysis.csv"

---

## What Changed

### ✅ Added: NZC Object Lookup Fields (9 fields)

**New Lookup Fields on Quarterly_KPI_Summary__c:**

1. **Related_EmployeeDemographicSum__c** → HR: Headcount, FTE, Turnover, Hires
2. **Related_DivrsEquityInclSum__c** → HR: Gender Pay Gap, Diversity, Board Composition
3. **Related_EmploymentCompensationSummary__c** → HR: Gender Pay Gap, Diversity, Board Composition
4. **Related_OrgIncidentSummary__c** → HR/InfoSec: Health & Safety, Cyber Incidents, Data Breaches
5. **Related_EmployeeDevelopmentSum__c** → InfoSec/ESG: Phishing training, PRI training, ESG awareness
6. **Related_OrgPaymentPracSummary__c** → Vendor Mgmt: Payment practices, Days to pay
7. **Related_TaxDisclosureSummary__c** → Tax: Tax paid by jurisdiction
8. **Related_SocialContributionSum__c** → Platforms: Volunteering, Community Donations
9. **Related_EconomicPerformanceSum__c** → Platforms: NPS, Economic metrics

### ✅ Added: Source Data Formula Fields (5+ fields)

**New Formula Fields to Pull from NZC Objects:**

1. **Source_HR_Headcount__c** = `Related_EmployeeDemographicSum__r.EmployeeCount`
2. **Source_Training_Hours__c** = `Related_EmployeeDevelopmentSum__r.AverageTrainingTime`
3. **Source_Incident_Count__c** = `Related_OrgIncidentSummary__r.IncidentCount`
4. **Source_Tax_Paid__c** = `Related_TaxDisclosureSummary__r.[TaxField]` (field TBD)
5. **Source_Donations__c** = `Related_SocialContributionSum__r.[DonationField]` (field TBD)

---

## Impact Summary

### Customization Changes

| Component | Before (v3.0) | After (v3.1) | Change |
|-----------|---------------|--------------|--------|
| **Custom Objects** | 2 | 2 | No change |
| **Custom Fields (Custom Objects)** | 68 | 79+ | +11 fields |
| **Custom Fields (Standard Objects)** | 3 | 3 | No change |
| **Total Custom Fields** | 71 | 82+ | +11 fields |
| **Implementation Hours** | 180h | 195h | +15 hours |

### KPI Coverage

| KPI Domain | Total KPIs | KPIs with NZC Source | Coverage |
|------------|------------|---------------------|----------|
| **HR** | 10 | 3 | 30% |
| **Finance** | 10 | 3 | 30% |
| **InfoSec** | 10 | 3 | 30% |
| **Governance** | 10 | 2 | 20% |
| **Investment** | 10 | 0 | 0% |
| **Environmental** | 10 | 0* | 0%* |
| **TOTAL** | **60** | **~15-20** | **25-33%** |

*Environmental KPIs map to StnryAssetCrbnFtprnt/AnnualEmssnInventory but are annual, not quarterly

---

## Benefits

### ✅ Benefit #1: Source Traceability
- Direct Lookup links to source NZC records
- Can navigate from KPI to source record
- Better audit trail

### ✅ Benefit #2: Data Quality Validation
- Formula fields show source values
- Reports can show variance (Manual Entry vs. NZC Source)
- Users can identify discrepancies

### ✅ Benefit #3: Reduced Manual Entry
- Some KPIs can auto-populate from NZC (via formulas)
- Estimated 10-15% reduction in manual entry time

### ✅ Benefit #4: Better Reporting
- Single report shows KPIs + NZC source data
- Can compare manual entry vs. source
- Better insights and analysis

---

## Limitations

### ⚠️ Limitation #1: Partial Coverage
- Only 25-33% of KPIs have direct NZC sources
- Remaining KPIs still require manual entry

### ⚠️ Limitation #2: Quarterly Data May Not Exist
- Many NZC objects link to DisclsReportingPeriod (annual periods)
- May need to create NZC records quarterly first

### ⚠️ Limitation #3: Formula Field Constraints
- Cannot filter or aggregate (e.g., "sum of incidents where type = security")
- Complex calculations require Apex/Flow

---

## Implementation Effort

### Additional Work Required (+15 hours)

| Task | Hours | Description |
|------|-------|-------------|
| Add Lookup Fields | 4h | Create 9 lookup fields on Quarterly_KPI_Summary__c |
| Add Formula Fields | 3h | Create 5+ source data formula fields |
| Update Page Layout | 1h | Add lookup fields to layout |
| Update Report Type | 2h | Add related objects to report type |
| Documentation | 2h | Update user guides with linking process |
| Testing | 3h | Test lookup relationships and formulas |
| **TOTAL** | **15h** | **~$2,250-$3,000 additional cost** |

---

## Recommendation

### ✅ **OPTIONAL ENHANCEMENT**

**Add if:**
- ✅ You want better audit trail and data quality validation
- ✅ NZC objects already have quarterly data
- ✅ Budget allows +15 hours

**Skip if:**
- ⚠️ Budget is tight and manual entry is acceptable
- ⚠️ NZC objects only have annual data (no quarterly records)
- ⚠️ You prefer simpler data model

---

## Updated Files

1. ✅ **NZC_Quarterly_KPI_Architecture_UPDATED_with_NZC_Mapping.md** (NEW)
   - Complete updated architecture with NZC integration

2. ✅ **Complete_Customization_Inventory.md** (UPDATED)
   - Added NZC lookup fields to inventory
   - Updated field counts

3. ✅ **Architecture_Update_Summary_NZC_Mapping.md** (THIS FILE)
   - Summary of changes

---

## Next Steps

1. ✅ Review NZC object field schemas to identify exact field names for formula fields
2. ✅ Decide if enhancement should be included in base scope or as optional add-on
3. ✅ If included, update project plan to add +15 hours
4. ✅ Update user documentation with NZC linking process
5. ✅ Test in sandbox before production deployment

---

*This update enhances the architecture with better NZC integration while maintaining the simplicity of the v3.0 Minimal design.*
