# Solution Relationships to NZC Objects: EmployeeDevelopmentSum & DocumentClause

## Answer: Logical Relationships Exist, But Not Explicitly Implemented

---

## 📊 Current Solution Scope (Option 5 + Option 8B)

### What's Included

**Option 5: Import Management**
- ✅ Focus: **Environmental Data** (Energy Use Records)
- ✅ Objects: `ImportRecord__c` → Energy Use Records (StnryAssetEnrgyUse, VehicleAssetEnrgyUse, etc.)
- ❌ **No direct relationships** to EmployeeDevelopmentSum or DocumentClause

**Option 8B: Quarterly CFR Automation**
- ✅ Focus: **Environmental Data** (Carbon Footprint Records)
- ✅ Objects: Energy Use Records → CFR Records (StnryAssetCrbnFtprnt, VehicleAssetCrbnFtprnt)
- ❌ **No direct relationships** to EmployeeDevelopmentSum or DocumentClause

**v3.0 Minimal Base (Part of Combined Solution)**
- ✅ `Quarterly_KPI_Summary__c` includes **Social KPI fields**:
  - `Total_Employee_Count__c`
  - `Average_Training_Hours__c`
  - `Employee_Turnover_Rate__c`
  - `Gender_Diversity_Ratio__c`
- ⚠️ **Logical relationship exists** but **not explicitly implemented**

---

## 🔗 Logical Relationships

### EmployeeDevelopmentSum → Quarterly_KPI_Summary__c

**Logical Connection:**
- `EmployeeDevelopmentSum` tracks employee development metrics by period
- `Quarterly_KPI_Summary__c` has fields for social KPIs (employee count, training hours)
- **Both objects relate to Account and Reporting Period**

**Current Implementation:**
- ❌ **No explicit lookup field** from Quarterly_KPI_Summary__c to EmployeeDevelopmentSum
- ✅ **Logical relationship** via:
  - Both link to `Account` (via `Account__c` or `SubsidiaryAccountId`)
  - Both link to reporting period (via `Quarterly_Reporting_Period__c` or `DisclsReportingPeriodId`)

**How They Could Be Linked:**
```
Quarterly_KPI_Summary__c
├── Account__c → Account
├── Quarterly_Reporting_Period__c → Quarterly_Reporting_Period__c
│
EmployeeDevelopmentSum
├── SubsidiaryAccountId → Account (same account)
├── DisclsReportingPeriodId → DisclsReportingPeriod (could map to quarterly period)
│
Relationship: Same Account + Same Period = Related Data
```

---

### DocumentClause → Quarterly_KPI_Summary__c

**Logical Connection:**
- `DocumentClause` stores qualitative/narrative KPI responses
- `Quarterly_KPI_Summary__c` stores quantitative KPI values
- **Both support quarterly ESG reporting**

**Current Implementation:**
- ❌ **No explicit lookup field** from Quarterly_KPI_Summary__c to DocumentClause
- ✅ **Logical relationship** via:
  - Both relate to Account (platform-level)
  - Both relate to reporting period
  - DocumentClause can store qualitative KPIs that complement quantitative KPIs

**How They Could Be Linked:**
```
Quarterly_KPI_Summary__c
├── Account__c → Account
├── Quarterly_Reporting_Period__c → Quarterly_Reporting_Period__c
│
DocumentClause
├── Platform__c → Account (same account) [if field added]
├── Reporting_Period__c → Quarterly_Reporting_Period__c [if field added]
├── KPI_Code__c → Links to KPI definition [if field added]
│
Relationship: Same Account + Same Period + KPI Code = Related Data
```

---

## 📋 What the UPDATED Architecture Includes

### Enhanced Architecture (Not Part of Current Solution)

The **UPDATED architecture document** (`NZC_Quarterly_KPI_Architecture_UPDATED.md`) includes:

**EmployeeDevelopmentSum Enhancements:**
- ✅ `Is_Estimated__c` field (data quality flag)
- ✅ `Platform__c` lookup field (platform management)
- ✅ `Headcount_Source__c` field (data source tracking)

**DocumentClause Enhancements:**
- ✅ `KPI_Code__c` field (links to KPI definitions)
- ✅ `Platform__c` lookup field (platform management)
- ✅ `Reporting_Period__c` lookup field (quarterly period link)
- ✅ `Response_Status__c` field (workflow status)

**Junction Objects:**
- ✅ `Environmental_Social_Link__c` - Links environmental data to social/governance data
- ✅ `Quarterly_KPI_Qualitative__c` - Links DocumentClause to Quarterly_KPI_Summary__c

**But these are NOT part of Option 5 + Option 8B!**

---

## 🎯 Current Solution vs. Enhanced Architecture

### Option 5 + Option 8B (Current Deployment)

**Scope:**
- ✅ Environmental data import and processing
- ✅ Quarterly CFR automation
- ✅ Basic quarterly KPI framework
- ❌ **No explicit relationships** to EmployeeDevelopmentSum or DocumentClause
- ❌ **No social/governance data integration**

**Objects Included:**
- `ImportRecord__c` (staging)
- `Quarterly_Reporting_Period__c` (periods)
- `Quarterly_KPI_Summary__c` (KPIs - includes social fields but no links)
- Energy Use Records (StnryAssetEnrgyUse, VehicleAssetEnrgyUse, etc.)
- CFR Records (StnryAssetCrbnFtprnt, VehicleAssetCrbnFtprnt)

---

### Enhanced Architecture (Future Enhancement)

**Additional Scope:**
- ✅ Explicit relationships to EmployeeDevelopmentSum
- ✅ Explicit relationships to DocumentClause
- ✅ Cross-domain integration (Environmental + Social + Governance)
- ✅ Junction objects for linking
- ✅ Qualitative KPI support via DocumentClause

**Additional Objects:**
- `Environmental_Social_Link__c` (junction)
- `Quarterly_KPI_Qualitative__c` (junction)
- Enhanced fields on EmployeeDevelopmentSum
- Enhanced fields on DocumentClause

---

## 💡 How to Add Relationships (If Needed)

### Option 1: Add Lookup Fields

**Add to Quarterly_KPI_Summary__c:**
```xml
<fields>
    <fullName>Related_Employee_Development_Summary__c</fullName>
    <label>Related Employee Development Summary</label>
    <type>Lookup</type>
    <referenceTo>EmployeeDevelopmentSum</referenceTo>
    <relationshipLabel>Quarterly KPI Summaries</relationshipLabel>
    <relationshipName>QuarterlyKPISummaries</relationshipName>
</fields>

<fields>
    <fullName>Related_Document_Clause__c</fullName>
    <label>Related Document Clause</label>
    <type>Lookup</type>
    <referenceTo>DocumentClause</referenceTo>
    <relationshipLabel>Quarterly KPI Summaries</relationshipLabel>
    <relationshipName>QuarterlyKPISummaries</relationshipName>
</fields>
```

### Option 2: Use Junction Objects

**Create Environmental_Social_Link__c:**
```xml
<fields>
    <fullName>Quarterly_KPI_Summary__c</fullName>
    <type>Lookup</type>
    <referenceTo>Quarterly_KPI_Summary__c</referenceTo>
</fields>
<fields>
    <fullName>Employee_Development_Summary__c</fullName>
    <type>Lookup</type>
    <referenceTo>EmployeeDevelopmentSum</referenceTo>
</fields>
```

### Option 3: Use Formula Fields for Matching

**Add formula fields to Quarterly_KPI_Summary__c:**
- Match by Account + Period
- Use cross-object formulas to reference EmployeeDevelopmentSum data

---

## 📊 Summary Table

| Object | Current Solution | Enhanced Architecture | Logical Relationship |
|--------|------------------|----------------------|---------------------|
| **EmployeeDevelopmentSum** | ❌ No explicit link | ✅ Junction object link | ✅ Via Account + Period |
| **DocumentClause** | ❌ No explicit link | ✅ Junction object link | ✅ Via Account + Period + KPI Code |
| **Social KPI Fields** | ✅ Fields exist on Quarterly_KPI_Summary__c | ✅ Fields + Links | ✅ Data can be aggregated |

---

## 🎯 Recommendation

### For Current Solution (Option 5 + Option 8B)

**Status:** No explicit relationships implemented

**If you need these relationships:**
1. **Option A:** Add lookup fields to `Quarterly_KPI_Summary__c`
   - Additional cost: ~4-6 hours
   - Enables direct linking

2. **Option B:** Use Account + Period matching
   - No additional cost
   - Requires manual linking or flow automation

3. **Option C:** Upgrade to Enhanced Architecture
   - Additional cost: ~$15-25K
   - Full cross-domain integration

### For Future Enhancement

**Consider adding:**
- Lookup fields for explicit relationships
- Junction objects for many-to-many relationships
- Flows to auto-link related records
- Reports that join data across objects

---

## 📝 Conclusion

**Answer:** The current solution (Option 5 + Option 8B) has **logical relationships** to `EmployeeDevelopmentSum` and `DocumentClause` through:
- Shared Account relationships
- Shared reporting period concepts
- Social KPI fields on `Quarterly_KPI_Summary__c`

**However:** There are **no explicit lookup fields or junction objects** linking these objects in the current implementation.

**To add explicit relationships:** Would require additional development (~4-6 hours for lookups, ~15-20 hours for junction objects + flows).

---

**Document Version:** 1.0  
**Date:** February 2026
