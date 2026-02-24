# Reporting Capabilities Analysis
## Can Users Create Report Types Joining Carbon Footprint Records with Quarterly_KPI_Summary__c?

**Date:** February 11, 2026  
**Question:** Will end users be able to create report types and run Lightning reports across carbon footprint records and Quarterly_KPI_Summary__c according to common quarter?

---

## Executive Summary

### ✅ **YES, BUT WITH CONDITIONS**

**Short Answer:** End users **CAN** create report types joining carbon footprint records with Quarterly_KPI_Summary__c, but filtering by "common quarter" requires specific field configurations.

**Key Requirements:**
1. ✅ Lookup fields exist (v3.2 Enhanced provides these)
2. ⚠️ Quarter fields on CFR objects (Option 8B adds these)
3. ✅ Report type configuration (can be created)

---

## Current Object Relationships

### Relationship Structure

```
Quarterly_KPI_Summary__c (Custom Object)
├── Quarterly_Reporting_Period__c (Master-Detail) ⭐
│   ├── Quarter__c (Picklist: Q1, Q2, Q3, Q4)
│   └── Fiscal_Year__c (Number)
│
├── Lookup Fields to Carbon Footprints (v3.2 Enhanced):
│   ├── Related_StnryAssetCrbnFtprnt__c → StnryAssetCrbnFtprnt
│   ├── Related_VehicleAssetCrbnFtprnt__c → VehicleAssetCrbnFtprnt
│   ├── Related_AnnualEmssnInventory__c → AnnualEmssnInventory
│   └── Related_StnryAssetCrbnFtprntItm__c → StnryAssetCrbnFtprntItm
│
└── Account__c → Account (Platform)
```

**Carbon Footprint Objects (with Option 8B):**
```
StnryAssetCrbnFtprnt (NZC Standard Object)
├── Quarter__c (Picklist: Q1, Q2, Q3, Q4) ⭐ [Option 8B adds this]
├── ReportingYear (Picklist: "2026", "2027", etc.)
├── Quarterly_Reporting_Period__c (Lookup) ⭐ [Option 8B adds this]
└── AccountNameId → Account

VehicleAssetCrbnFtprnt (NZC Standard Object)
├── Quarter__c (Picklist: Q1, Q2, Q3, Q4) ⭐ [Option 8B adds this]
├── ReportingYear (Picklist)
├── Quarterly_Reporting_Period__c (Lookup) ⭐ [Option 8B adds this]
└── AnnualEmssnInventoryId → AnnualEmssnInventory
```

---

## Report Type Capabilities

### ✅ **Scenario 1: With Lookup Fields Only (v3.2 Enhanced, No Option 8B)**

**Can Users Create Report Types?** ✅ **YES**

**Report Type Structure:**
```
Report Type: Quarterly KPI Summary with Carbon Footprints
Primary Object: Quarterly_KPI_Summary__c
Related Objects (via Lookups):
- StnryAssetCrbnFtprnt (via Related_StnryAssetCrbnFtprnt__c)
- VehicleAssetCrbnFtprnt (via Related_VehicleAssetCrbnFtprnt__c)
- AnnualEmssnInventory (via Related_AnnualEmssnInventory__c)
- Quarterly_Reporting_Period__c (via Master-Detail)
```

**What Users CAN Do:**
- ✅ Join Quarterly_KPI_Summary__c with CFR objects via lookups
- ✅ Show KPI values alongside CFR values in same report
- ✅ Filter by Quarterly_Reporting_Period__c (Quarter + Year)
- ✅ Compare manual KPI entries vs. CFR source values

**What Users CANNOT Do (Without Option 8B):**
- ❌ Filter CFR records by Quarter directly (no Quarter__c field on CFR)
- ❌ Match CFR records to Quarterly_KPI_Summary__c by quarter automatically
- ❌ Create reports showing "all CFR records for Q1 2026" without manual linking

**Example Report:**
```
Columns:
- Quarterly_Reporting_Period__r.Quarter__c (Q1, Q2, Q3, Q4)
- Quarterly_Reporting_Period__r.Fiscal_Year__c (2026)
- Account.Name (Platform)
- KPI_Env_01_Total_Scope1_Emissions_tCO2e__c (Manual Entry)
- Related_StnryAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e (From CFR)
- Source_Scope1_Emissions__c (Formula field - pulls from CFR)
- Variance = KPI - Source (Formula)

Filter:
- Quarterly_Reporting_Period__r.Quarter__c = Q1
- Quarterly_Reporting_Period__r.Fiscal_Year__c = 2026
```

**Limitation:** CFR records shown are only those manually linked via lookup fields. Cannot automatically show all CFR records for a quarter.

---

### ✅ **Scenario 2: With Lookup Fields + Quarter Fields (v3.2 Enhanced + Option 8B)**

**Can Users Create Report Types?** ✅ **YES - FULL CAPABILITY**

**Report Type Structure:**
```
Report Type: Quarterly KPI Summary with Carbon Footprints (by Quarter)
Primary Object: Quarterly_KPI_Summary__c
Related Objects:
- Quarterly_Reporting_Period__c (via Master-Detail)
- StnryAssetCrbnFtprnt (via Related_StnryAssetCrbnFtprnt__c)
- VehicleAssetCrbnFtprnt (via Related_VehicleAssetCrbnFtprnt__c)
- AnnualEmssnInventory (via Related_AnnualEmssnInventory__c)
```

**What Users CAN Do:**
- ✅ Join Quarterly_KPI_Summary__c with CFR objects via lookups
- ✅ Filter CFR records by Quarter__c field directly
- ✅ Match CFR records to Quarterly_KPI_Summary__c by quarter automatically
- ✅ Create reports showing "all CFR records for Q1 2026" even if not linked
- ✅ Cross-filter by common quarter across both objects

**Example Report Type 1: Linked Records Only**
```
Report Type: Quarterly KPIs with Linked CFR Records
Primary: Quarterly_KPI_Summary__c
Related: StnryAssetCrbnFtprnt (via Related_StnryAssetCrbnFtprnt__c)

Columns:
- Quarterly_Reporting_Period__r.Quarter__c
- Quarterly_Reporting_Period__r.Fiscal_Year__c
- Account.Name
- KPI_Env_01_Total_Scope1_Emissions_tCO2e__c
- Related_StnryAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e
- Related_StnryAssetCrbnFtprnt__r.Quarter__c (should match period quarter)

Filter:
- Quarterly_Reporting_Period__r.Quarter__c = Q1
- Quarterly_Reporting_Period__r.Fiscal_Year__c = 2026
- Related_StnryAssetCrbnFtprnt__r.Quarter__c = Q1 (ensures quarter match)
```

**Example Report Type 2: All CFR Records by Quarter (Even Unlinked)**
```
Report Type: All Quarterly CFR Records
Primary: StnryAssetCrbnFtprnt
Related: Quarterly_KPI_Summary__c (via reverse lookup)

Columns:
- Quarter__c
- ReportingYear
- AccountNameId (Platform)
- TotScope1EmissionsInTco2e
- TotEnergyConsumptionInKwh
- [Reverse lookup to Quarterly_KPI_Summary__c if linked]

Filter:
- Quarter__c = Q1
- ReportingYear = "2026"
```

**Example Report Type 3: Cross-Object Quarter Comparison**
```
Report Type: Quarterly Comparison Across Objects
Primary: Quarterly_Reporting_Period__c
Related:
- Quarterly_KPI_Summary__c (via Master-Detail)
- StnryAssetCrbnFtprnt (via Quarterly_KPI_Summary__c → Related_StnryAssetCrbnFtprnt__c)

Columns:
- Quarter__c
- Fiscal_Year__c
- Quarterly_KPI_Summary__r.KPI_Env_01_Total_Scope1_Emissions_tCO2e__c
- Quarterly_KPI_Summary__r.Related_StnryAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e
- Variance = KPI - CFR (Formula)

Filter:
- Quarter__c = Q1
- Fiscal_Year__c = 2026
```

---

## Detailed Report Type Examples

### Report Type 1: Quarterly KPI Summary with All Carbon Footprint Sources

**Configuration:**
```
Report Type Name: Quarterly KPI Summary with Carbon Footprints
Primary Object: Quarterly_KPI_Summary__c
Related Objects:
- Quarterly_Reporting_Period__c (Master-Detail)
- Account (via Account__c)
- StnryAssetCrbnFtprnt (via Related_StnryAssetCrbnFtprnt__c)
- VehicleAssetCrbnFtprnt (via Related_VehicleAssetCrbnFtprnt__c)
- AnnualEmssnInventory (via Related_AnnualEmssnInventory__c)
- StnryAssetCrbnFtprntItm (via Related_StnryAssetCrbnFtprntItm__c)
```

**Available Columns:**

**From Quarterly_Reporting_Period__c:**
- Quarter__c
- Fiscal_Year__c
- Start_Date__c
- End_Date__c
- Period_Key__c

**From Quarterly_KPI_Summary__c:**
- All 60 KPI fields
- 2 Intensity metric formulas
- Source data formula fields

**From StnryAssetCrbnFtprnt (via Related_StnryAssetCrbnFtprnt__c):**
- TotScope1EmissionsInTco2e
- TotScope2LocBasedEmissions
- TotScope2MktBasedEmissions
- TotEnergyConsumptionInKwh
- Quarter__c (if Option 8B implemented)
- ReportingYear

**From VehicleAssetCrbnFtprnt (via Related_VehicleAssetCrbnFtprnt__c):**
- TotScope1EmissionsInTco2e
- TotScope2LocBasedEmissions
- TotalScp3DnstrmEmissions
- TotalScp3UpstrmEmissions
- Quarter__c (if Option 8B implemented)

**From AnnualEmssnInventory (via Related_AnnualEmssnInventory__c):**
- TotalScope1Emissions
- TotalScope2Emissions
- TotalScope3Emissions
- Year

**Filtering Options:**

**With Option 8B (Quarter fields on CFR):**
- ✅ Filter by Quarterly_Reporting_Period__r.Quarter__c = Q1
- ✅ Filter by Quarterly_Reporting_Period__r.Fiscal_Year__c = 2026
- ✅ Filter by Related_StnryAssetCrbnFtprnt__r.Quarter__c = Q1 (ensures match)
- ✅ Filter by Related_VehicleAssetCrbnFtprnt__r.Quarter__c = Q1
- ✅ Cross-filter: Show only records where KPI quarter matches CFR quarter

**Without Option 8B (No quarter fields on CFR):**
- ✅ Filter by Quarterly_Reporting_Period__r.Quarter__c = Q1
- ✅ Filter by Quarterly_Reporting_Period__r.Fiscal_Year__c = 2026
- ❌ Cannot filter CFR records by quarter directly
- ⚠️ Can only show CFR records that are manually linked via lookup fields

---

### Report Type 2: Carbon Footprint Records by Quarter (Reverse Lookup)

**Configuration:**
```
Report Type Name: Quarterly Carbon Footprints with KPIs
Primary Object: StnryAssetCrbnFtprnt
Related Objects:
- Quarterly_KPI_Summary__c (via reverse lookup - if Option 8B links them)
- Account (via AccountNameId)
- Quarterly_Reporting_Period__c (via Quarterly_Reporting_Period__c lookup - Option 8B)
```

**Available Columns:**

**From StnryAssetCrbnFtprnt:**
- Quarter__c (if Option 8B)
- ReportingYear
- TotScope1EmissionsInTco2e
- TotEnergyConsumptionInKwh
- AccountNameId (Platform)

**From Quarterly_KPI_Summary__c (via reverse lookup):**
- KPI_Env_01_Total_Scope1_Emissions_tCO2e__c
- KPI_Env_04_Total_Energy_Consumption_kWh__c
- All other KPI fields

**Filtering Options:**

**With Option 8B:**
- ✅ Filter by Quarter__c = Q1
- ✅ Filter by ReportingYear = "2026"
- ✅ Filter by Quarterly_Reporting_Period__r.Quarter__c = Q1
- ✅ Show all CFR records for Q1 2026, even if not linked to KPIs

**Without Option 8B:**
- ❌ Cannot filter by quarter (no Quarter__c field)
- ⚠️ Can only filter by ReportingYear (annual, not quarterly)
- ❌ Cannot match to Quarterly_KPI_Summary__c by quarter

---

## Lightning Report Formula Examples

### Formula 1: Quarter Match Indicator

**Formula Field:** `Quarter_Match__c` (Formula: Checkbox)

**Purpose:** Indicates if CFR quarter matches KPI quarter

**Formula:**
```
Related_StnryAssetCrbnFtprnt__r.Quarter__c = Quarterly_Reporting_Period__r.Quarter__c
```

**Use Case:** Filter reports to show only records where quarters match

---

### Formula 2: Variance Between KPI and CFR

**Formula Field:** `Scope1_Variance__c` (Formula: Number)

**Purpose:** Calculate difference between manual KPI entry and CFR source

**Formula:**
```
KPI_Env_01_Total_Scope1_Emissions_tCO2e__c - 
Related_StnryAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e
```

**Use Case:** Identify discrepancies between manual entries and CFR values

---

### Formula 3: Quarter Filter Helper

**Formula Field:** `Quarter_Filter_Key__c` (Formula: Text)

**Purpose:** Create a filterable key combining quarter and year

**Formula:**
```
Quarterly_Reporting_Period__r.Quarter__c + '-' + 
TEXT(Quarterly_Reporting_Period__r.Fiscal_Year__c)
```

**Result:** "Q1-2026", "Q2-2026", etc.

**Use Case:** Easy filtering and grouping by quarter-year combination

---

## Limitations & Workarounds

### ❌ **Limitation 1: Without Option 8B, Cannot Filter CFR by Quarter**

**Problem:**
- CFR objects don't have Quarter__c field
- Cannot filter CFR records by quarter in reports
- Can only show CFR records manually linked via lookup fields

**Workaround:**
- Use ReportingYear filter (annual, not quarterly)
- Manually link CFR records to Quarterly_KPI_Summary__c
- Use Account-based filtering (if CFR and KPI link to same Account)

---

### ❌ **Limitation 2: Report Types Require Relationships**

**Problem:**
- Report types can only join objects via lookup/master-detail relationships
- Cannot join objects based on formula fields or picklist values alone

**Workaround:**
- Use lookup fields (v3.2 Enhanced provides these)
- If Option 8B adds Quarterly_Reporting_Period__c lookup to CFR, can join via that

---

### ⚠️ **Limitation 3: Multiple CFR Records Per Quarter**

**Problem:**
- One Quarterly_KPI_Summary__c may link to multiple CFR records
- Report may show duplicate rows

**Workaround:**
- Use matrix reports to aggregate
- Use summary reports with grouping
- Filter to show only primary CFR record (if designated)

---

### ⚠️ **Limitation 4: Reverse Lookup Reports**

**Problem:**
- Report types starting from CFR objects cannot automatically find related Quarterly_KPI_Summary__c
- Salesforce doesn't support "reverse lookup" in standard report types

**Workaround:**
- Create custom report type with CFR as primary
- Use formula fields to reference Quarterly_KPI_Summary__c
- Or create junction object to link CFR ↔ Quarterly_KPI_Summary__c

---

## Recommended Report Type Configurations

### Configuration 1: Standard Cross-Object Report (Recommended)

**Report Type:** Quarterly KPI Summary with Carbon Footprints

**Primary Object:** Quarterly_KPI_Summary__c

**Related Objects:**
- Quarterly_Reporting_Period__c (Master-Detail)
- StnryAssetCrbnFtprnt (via Related_StnryAssetCrbnFtprnt__c)
- VehicleAssetCrbnFtprnt (via Related_VehicleAssetCrbnFtprnt__c)
- AnnualEmssnInventory (via Related_AnnualEmssnInventory__c)

**Use Case:** Compare manual KPI entries with CFR source values

**Filtering:** By Quarterly_Reporting_Period__c (Quarter + Year)

---

### Configuration 2: Quarter-Based CFR Report (Requires Option 8B)

**Report Type:** Quarterly Carbon Footprints

**Primary Object:** StnryAssetCrbnFtprnt

**Related Objects:**
- Quarterly_Reporting_Period__c (via Quarterly_Reporting_Period__c lookup)
- Account (via AccountNameId)

**Use Case:** View all CFR records for a specific quarter

**Filtering:** By Quarter__c and ReportingYear

---

### Configuration 3: Period-Centric Report (Requires Option 8B)

**Report Type:** Quarterly Period with KPIs and CFRs

**Primary Object:** Quarterly_Reporting_Period__c

**Related Objects:**
- Quarterly_KPI_Summary__c (via Master-Detail)
- StnryAssetCrbnFtprnt (via Quarterly_KPI_Summary__c → Related_StnryAssetCrbnFtprnt__c)

**Use Case:** View all data for a specific quarter in one report

**Filtering:** By Quarter__c and Fiscal_Year__c

---

## User Capabilities Summary

### ✅ **What Users CAN Do**

1. **Create Report Types**
   - ✅ Join Quarterly_KPI_Summary__c with CFR objects via lookups
   - ✅ Show KPI values alongside CFR values
   - ✅ Filter by Quarterly_Reporting_Period__c (quarter + year)
   - ✅ Compare manual entries vs. CFR source values

2. **With Option 8B (Quarter fields on CFR):**
   - ✅ Filter CFR records by Quarter__c directly
   - ✅ Match CFR records to KPIs by quarter automatically
   - ✅ Create reports showing all CFR records for a quarter
   - ✅ Cross-filter by common quarter across objects

3. **Lightning Report Formulas**
   - ✅ Calculate variance between KPI and CFR
   - ✅ Create quarter match indicators
   - ✅ Calculate intensity metrics
   - ✅ Create filter helper fields

---

### ❌ **What Users CANNOT Do**

1. **Without Option 8B:**
   - ❌ Filter CFR records by quarter directly
   - ❌ Automatically match CFR records to KPIs by quarter
   - ❌ Show all CFR records for a quarter (only manually linked ones)

2. **General Limitations:**
   - ❌ Reverse lookup reports (CFR → KPI) without custom configuration
   - ❌ Join objects based on formula fields alone
   - ❌ Join objects without relationships

---

## Recommendations

### ✅ **For Full Reporting Capability: Implement Option 8B**

**Why:**
- ✅ Adds Quarter__c fields to CFR objects
- ✅ Enables quarter-based filtering on CFR records
- ✅ Allows automatic quarter matching
- ✅ Enables comprehensive cross-object reporting

**Without Option 8B:**
- ⚠️ Users can still create reports, but limited to manually linked records
- ⚠️ Cannot filter CFR records by quarter
- ⚠️ Cannot automatically match CFR to KPIs by quarter

---

### ✅ **Pre-Build Report Types**

**Recommendation:** Create these report types during implementation:

1. **Quarterly KPI Summary with Carbon Footprints**
   - Primary: Quarterly_KPI_Summary__c
   - Related: All CFR objects via lookups
   - Use: Compare KPIs with CFR sources

2. **Quarterly Carbon Footprints** (if Option 8B)
   - Primary: StnryAssetCrbnFtprnt
   - Related: Quarterly_Reporting_Period__c
   - Use: View all CFR records by quarter

3. **Quarterly Period Overview** (if Option 8B)
   - Primary: Quarterly_Reporting_Period__c
   - Related: Quarterly_KPI_Summary__c → CFR objects
   - Use: Complete quarter view

---

## Conclusion

### ✅ **YES, Users Can Create Report Types**

**With v3.2 Enhanced (Lookup Fields):**
- ✅ Users CAN create report types joining CFR with Quarterly_KPI_Summary__c
- ✅ Users CAN filter by Quarterly_Reporting_Period__c (quarter + year)
- ⚠️ Limited to manually linked CFR records
- ⚠️ Cannot filter CFR records by quarter directly

**With v3.2 Enhanced + Option 8B (Quarter Fields):**
- ✅ Users CAN create report types joining CFR with Quarterly_KPI_Summary__c
- ✅ Users CAN filter by quarter on both objects
- ✅ Users CAN automatically match CFR to KPIs by quarter
- ✅ Users CAN view all CFR records for a quarter (even unlinked)

**Recommendation:** Implement Option 8B for full quarter-based reporting capability.

---

*This analysis confirms that users can create report types joining carbon footprint records with Quarterly_KPI_Summary__c, with full quarter-based filtering capability when Option 8B is implemented.*
