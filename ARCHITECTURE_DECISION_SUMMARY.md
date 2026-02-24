# Architecture Decision Summary

## Decision: Simplified Architecture Selected

**Date:** February 2026  
**Decision:** Use simplified architecture with 3 objects and 7 relationships

---

## ✅ Selected Architecture

### Custom Objects: **3**

1. **ImportRecord__c** (Staging Object)
   - Purpose: Bulk data import
   - Relationships: 0

2. **Quarterly_Reporting_Period__c** (Foundation Object)
   - Purpose: Define quarterly periods
   - Relationships: 1 (as parent)

3. **Quarterly_KPI_Summary__c** (Summary Object)
   - Purpose: Account-level quarterly KPI aggregation
   - Relationships: 6 (1 Master-Detail + 5 Lookups)

---

## 🔗 Relationships: **7 Total**

### Breakdown

1. **Master-Detail:** 1
   - `Quarterly_KPI_Summary__c` → `Quarterly_Reporting_Period__c`

2. **Lookups:** 6
   - `Account__c` → Account
   - `Related_Carbon_Footprint__c` → StnryAssetCrbnFtprnt
   - `Related_Employee_Development__c` → EmployeeDevelopmentSum
   - `Related_Incident_Summary__c` → OrgIncidentSummary
   - `Related_Document_Clause__c` → DocumentClause

---

## 📊 Comparison

| Metric | Current Solution | Simplified Solution | Reduction |
|--------|------------------|---------------------|-----------|
| **Custom Objects** | 6 | 3 | **-50%** |
| **Total Relationships** | 25 | 7 | **-72%** |
| **Master-Detail** | 2 | 1 | **-50%** |
| **Lookups** | 23 | 6 | **-74%** |
| **Junction Objects** | 3 | 0 | **-100%** |

---

## ✅ Capabilities Maintained

✅ **Quarterly Aggregations:** Via reports grouping by Quarterly_Reporting_Period__c  
✅ **Annual Aggregations:** Via reports grouping by Fiscal_Year__c  
✅ **Cross-Domain Reporting:** Via report joins and formula fields  
✅ **ESG Reporting:** All three domains supported (Environmental, Social, Governance)  

---

## ⚠️ Trade-offs Accepted

❌ **Many-to-Many Relationships:** Only one-to-one via direct lookups  
❌ **Relationship Metadata:** No allocation percentages or link types  
❌ **Qualitative Workflow:** Basic DocumentClause linking only  
❌ **Materiality Tracking:** Not included  

---

## 📋 Implementation Status

### ✅ Completed

- ✅ Enhanced `Quarterly_KPI_Summary__c` with direct lookup fields
- ✅ Added formula fields for source values
- ✅ Added cross-domain formula field (Emissions_Per_Employee__c)
- ✅ Removed junction object files
- ✅ Updated documentation

### ⏳ Next Steps

1. Deploy enhanced `Quarterly_KPI_Summary__c` object
2. Grant permissions for new fields
3. Create report types for cross-domain reporting
4. Test quarterly/annual aggregations

---

**Document Version:** 1.0  
**Date:** February 2026
