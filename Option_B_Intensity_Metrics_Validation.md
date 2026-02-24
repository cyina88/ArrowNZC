# Option B: Carbon Footprint Records - Intensity Metrics Validation & Extended Analysis
## Creating Quarterly Carbon Footprint Records from Energy Use Records

**Date:** February 11, 2026  
**Purpose:** Validate intensity metrics assumption and evaluate Option B pros/cons

---

## Executive Summary

### ✅ **VALIDATED: Intensity Metrics Assumption**

**Your Assumption:** Quarterly intensity metrics (emission per FTE, emission per kWh) can be created using Lightning reporting formulas by establishing relationships between `StnryAssetCrbnFtprnt` and `EmployeeDemographicSum`.

**Validation Result:** ✅ **YES, FEASIBLE** with the following approach:

1. **Create quarterly carbon footprint records** from energy use records (Option B)
2. **Add relationship** between `StnryAssetCrbnFtprnt` and `EmployeeDemographicSum` (via Account or custom lookup)
3. **Use Lightning report formulas** to calculate intensity metrics:
   - **Emission per FTE** = `StnryAssetCrbnFtprnt.TotScope1EmissionsInTco2e / EmployeeDemographicSum.EmployeeCount`
   - **Emission per kWh** = `StnryAssetCrbnFtprnt.TotScope1EmissionsInTco2e / StnryAssetCrbnFtprnt.TotEnergyConsumptionInKwh`

**Key Benefit from EUR vs CFR Document:**
- ✅ CFR objects have **built-in aggregation calculations** (roll up EUR data automatically)
- ✅ CFR objects have **intensity calculation capabilities** (Energy Consumption Intensity, Water Intensity)
- ✅ CFR objects support **variance calculations** (Year-over-Year, Regional benchmarks)

---

## Benefits of Using Carbon Footprint Records (CFR) vs. Energy Use Records (EUR)

### ✅ Benefit #1: Built-In Aggregation Calculations

**From EUR vs CFR Document:**

**CFR Objects Automatically Aggregate:**
- **Carbon Inventory Record Count:** COUNT() of all associated EURs
- **Total Fuel Consumption:** SUM(EUR.TotalFuelConsumptionInKwh) across all fuel types
- **Allocated Renewable Energy:** SUM(EUR.AllocatedRenewableEnergyInKwh) for Electricity records
- **Total Energy Consumption:** SUM(EUR.TotalEnergyConsumptionInGj)
- **Greenhouse Gas Breakdown:** SUM() of individual Co2, Ch4, and N2o emissions from child EURs
- **Scope 1 Total:** SUM(EUR.Scope1EmissionsInTco2e)

**Impact:**
- ✅ **No manual aggregation** required - CFR automatically rolls up EUR data
- ✅ **Accurate totals** - System calculates, not user
- ✅ **Real-time updates** - When EUR records change, CFR recalculates

**If Using Option A (Aggregate to Quarterly_KPI_Summary__c):**
- ❌ Must manually aggregate energy use records
- ❌ Must use Flow loops or Apex for aggregation
- ❌ More complex implementation

---

### ✅ Benefit #2: Built-In Intensity Calculations

**From EUR vs CFR Document:**

**CFR Objects Support Intensity Calculations:**
- **Energy Consumption Intensity:** `Total Energy Consumption / Occupied Floor Area` (kWh/sqft, kWh/m², kBtu/sqft, kBtu/m²)
- **Average Power Usage Effectiveness (PUE):** `Total Electricity Consumption / IT Equipment Electricity Consumption` (for Data Centers)
- **Water Intensity:** `Total Consumption / Total Units Manufactured` OR `Total Consumption / Employee Count`

**Your Proposed Intensity Metrics:**

1. **Emission per FTE:**
   ```
   Formula: StnryAssetCrbnFtprnt.TotScope1EmissionsInTco2e / EmployeeDemographicSum.EmployeeCount
   Unit: tCO2e per FTE
   ```

2. **Emission per kWh:**
   ```
   Formula: StnryAssetCrbnFtprnt.TotScope1EmissionsInTco2e / StnryAssetCrbnFtprnt.TotEnergyConsumptionInKwh
   Unit: tCO2e per kWh
   ```

**Lightning Report Formula Implementation:**

**Report Type:** Custom Report Type
```
Primary Object: StnryAssetCrbnFtprnt
Related Objects:
- EmployeeDemographicSum (via Account or custom lookup)
- Quarterly_Reporting_Period__c (via custom Quarter field)
```

**Report Formula Fields:**

1. **Emission_Per_FTE__c** (Formula: Number)
   ```
   IF(EmployeeDemographicSum__r.EmployeeCount > 0,
      TotScope1EmissionsInTco2e / EmployeeDemographicSum__r.EmployeeCount,
      NULL)
   ```

2. **Emission_Per_kWh__c** (Formula: Number)
   ```
   IF(TotEnergyConsumptionInKwh > 0,
      TotScope1EmissionsInTco2e / TotEnergyConsumptionInKwh,
      NULL)
   ```

**Benefits:**
- ✅ **Built-in calculation** - CFR objects designed for intensity metrics
- ✅ **Lightning report formulas** - Can calculate in reports without custom fields
- ✅ **Quarterly comparison** - Can compare Q1 vs Q2 vs Q3 vs Q4 intensity
- ✅ **Year-over-Year comparison** - Can compare current quarter vs. prior year quarter

**If Using Option A (Aggregate to Quarterly_KPI_Summary__c):**
- ⚠️ Must create formula fields on Quarterly_KPI_Summary__c
- ⚠️ Cannot leverage CFR's built-in intensity calculations
- ⚠️ Less flexible for ad-hoc intensity analysis

---

### ✅ Benefit #3: Built-In Variance Calculations

**From EUR vs CFR Document:**

**CFR Objects Support Variance Calculations:**
- **Regional Variance:** % difference between asset's intensity and Regional Building Energy Intensity benchmark
- **Annual Intensity Variance:** % difference in energy consumption intensity between current year and `PrevYrAnnlCarbonFootprintId`
- **Monthly Variance:** Tracks variance between highest/lowest normalized monthly consumption vs. average monthly consumption

**Your Use Case:**
- ✅ **Quarterly Variance:** Can calculate QoQ change in intensity metrics
- ✅ **Year-over-Year Variance:** Can compare Q1 2026 vs. Q1 2025 intensity
- ✅ **Benchmark Comparison:** Can compare against regional or industry benchmarks

**Lightning Report Formula Example:**

**QoQ_Intensity_Variance__c** (Formula: Percent)
```
IF(PRIORVALUE(Emission_Per_FTE__c) > 0,
   ((Emission_Per_FTE__c - PRIORVALUE(Emission_Per_FTE__c)) / PRIORVALUE(Emission_Per_FTE__c)) * 100,
   NULL)
```

**Benefits:**
- ✅ **Built-in variance logic** - CFR objects designed for variance calculations
- ✅ **Historical comparison** - Can link to `PrevYrAnnlCarbonFootprintId` for YoY
- ✅ **Performance benchmarking** - Can compare against benchmarks

---

### ✅ Benefit #4: Supplemental Emissions Support

**From EUR vs CFR Document:**

**CFR Objects Support Supplemental Emissions:**
- **EUR Level Logic:** `Total Scope Emissions = Calculated Emissions + Supplemental Emissions`
- **CFR Level Logic:** `Final Total Emissions = SUM(EUR Aggregated Emissions) + CFR-Level Supplemental Emissions`

**Fields Available:**
- `SuplScope1Emissions`
- `SuplScope2LocationBasedEmssn`
- `SuplScope2MarketBasedEmssn`
- `SuplScope3UpstrmEmissions`
- `SuplScope3DnstrmEmissions`

**Impact:**
- ✅ **Manual adjustments** - Can add "true-up" emissions not captured in raw energy data
- ✅ **Data quality** - Can account for missing or estimated data
- ✅ **Audit trail** - Separates calculated vs. supplemental emissions

**If Using Option A (Aggregate to Quarterly_KPI_Summary__c):**
- ❌ No built-in supplemental emissions support
- ❌ Must manually track adjustments
- ❌ Less transparent data quality tracking

---

## Relationship Between StnryAssetCrbnFtprnt and EmployeeDemographicSum

### Current Relationship Status

**Direct Relationship:** ❌ **NONE**

**Current Indirect Relationship:**
```
StnryAssetCrbnFtprnt
├── AccountNameId → Account (Platform)
│
EmployeeDemographicSum
├── SubsidiaryAccountId → Account (Platform)
│
Both link to Account, but no direct relationship
```

---

### Proposed Relationship Options

#### Option 1: Account-Based Relationship (Existing)

**How It Works:**
- Both `StnryAssetCrbnFtprnt` and `EmployeeDemographicSum` link to `Account`
- Lightning reports can join via Account
- Formula fields can reference related records via Account

**Lightning Report Formula:**
```
Emission_Per_FTE__c = 
  StnryAssetCrbnFtprnt.TotScope1EmissionsInTco2e / 
  EmployeeDemographicSum__r.EmployeeCount
```

**Where:** `EmployeeDemographicSum__r` is accessed via Account relationship

**Pros:**
- ✅ No custom fields needed
- ✅ Uses existing Account relationships
- ✅ Works immediately

**Cons:**
- ⚠️ Requires Account to be same for both records
- ⚠️ May have multiple EmployeeDemographicSum records per Account
- ⚠️ Report formulas may need aggregation logic

---

#### Option 2: Custom Lookup Field (Recommended for Quarterly)

**Add to StnryAssetCrbnFtprnt:**
```
Field: Related_EmployeeDemographicSum__c
Type: Lookup(EmployeeDemographicSum)
Required: No
Purpose: Link to employee demographic data for intensity calculations
```

**Matching Logic:**
- Match by Account + Quarter + Year
- Flow can auto-populate when CFR record created

**Pros:**
- ✅ Direct relationship - easier formulas
- ✅ Explicit link - better traceability
- ✅ Can match specific quarter's employee data

**Cons:**
- ⚠️ Requires custom field on managed package object (may not be allowed)
- ⚠️ Requires Flow to populate lookup

**Feasibility:** ⚠️ **DEPENDS ON MANAGED PACKAGE RESTRICTIONS**

---

#### Option 3: Custom Lookup Field on Quarterly_KPI_Summary__c (Hybrid)

**Add to Quarterly_KPI_Summary__c:**
```
Field: Related_StnryAssetCrbnFtprnt__c (Already exists in v3.2)
Field: Related_EmployeeDemographicSum__c (Already exists in v3.1)
```

**Then Calculate Intensity in Quarterly_KPI_Summary__c:**
```
Formula Field: Emission_Per_FTE__c = 
  Related_StnryAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e / 
  Related_EmployeeDemographicSum__r.EmployeeCount
```

**Pros:**
- ✅ No managed package restrictions (custom object)
- ✅ Direct relationships already exist (v3.1 + v3.2)
- ✅ Can calculate intensity at KPI level

**Cons:**
- ⚠️ Intensity calculated on Quarterly_KPI_Summary__c, not CFR
- ⚠️ Less flexible for ad-hoc CFR analysis

**Feasibility:** ✅ **YES - Already Available in v3.2 Architecture**

---

## Extended Pros and Cons Analysis: Option B

### ✅ **PROS of Option B: Create Carbon Footprint Records**

#### 1. **Leverages NZC's Built-In Capabilities**

**From EUR vs CFR Document:**
- ✅ **Automatic aggregation** - CFR rolls up EUR data automatically
- ✅ **Intensity calculations** - Built-in support for performance benchmarking
- ✅ **Variance calculations** - Built-in YoY and regional variance support
- ✅ **Supplemental emissions** - Built-in support for manual adjustments

**Impact:**
- **Less custom code** - Use NZC's native capabilities
- **Better performance** - Optimized aggregation logic
- **More features** - Access to all CFR capabilities

---

#### 2. **Better Data Model Alignment**

**CFR Objects Are Designed For:**
- Quarterly/annual reporting
- Intensity metrics
- Variance analysis
- Benchmark comparison

**Energy Use Records Are Designed For:**
- Transaction-level data
- Raw consumption values
- Individual bill/transaction tracking

**Impact:**
- ✅ **Semantic correctness** - CFR objects match reporting use case
- ✅ **Better reporting** - CFR objects designed for reporting
- ✅ **Future-proof** - Aligns with NZC's intended data model

---

#### 3. **Quarterly Intensity Metrics in Lightning Reports**

**With Quarterly CFR Records:**

**Report Structure:**
```
Report Type: StnryAssetCrbnFtprnt
Grouping: Quarter__c, Fiscal_Year__c
Columns:
- Quarter__c
- TotScope1EmissionsInTco2e
- TotEnergyConsumptionInKwh
- EmployeeDemographicSum__r.EmployeeCount (via Account)
- Formula: Emission_Per_FTE__c
- Formula: Emission_Per_kWh__c
- Formula: QoQ_Intensity_Variance__c
```

**Benefits:**
- ✅ **Ad-hoc analysis** - Users can create reports without custom fields
- ✅ **Flexible formulas** - Can calculate any intensity metric in reports
- ✅ **Quarterly comparison** - Easy to compare Q1 vs Q2 vs Q3 vs Q4
- ✅ **Year-over-Year** - Can compare current quarter vs. prior year quarter

**If Using Option A:**
- ⚠️ Must create formula fields on Quarterly_KPI_Summary__c
- ⚠️ Less flexible for ad-hoc analysis
- ⚠️ Intensity metrics tied to KPI object, not CFR

---

#### 4. **Better Integration with NZC Reporting**

**NZC's Reporting Features:**
- Built-in reports for CFR objects
- Dashboard components for CFR objects
- Standard report types for CFR objects

**Impact:**
- ✅ **Leverage existing reports** - Can use NZC's standard reports
- ✅ **Dashboard compatibility** - CFR objects work with NZC dashboards
- ✅ **Future enhancements** - Benefit from NZC's future CFR enhancements

---

#### 5. **Quarterly Variance Tracking**

**With Quarterly CFR Records:**

**Can Track:**
- **QoQ Variance:** Q2 intensity vs. Q1 intensity
- **YoY Variance:** Q1 2026 intensity vs. Q1 2025 intensity
- **Benchmark Variance:** Current intensity vs. Regional benchmark

**Lightning Report Formula:**
```
QoQ_Intensity_Variance__c = 
  ((Current_Quarter.Emission_Per_FTE__c - Prior_Quarter.Emission_Per_FTE__c) / 
   Prior_Quarter.Emission_Per_FTE__c) * 100
```

**Benefits:**
- ✅ **Performance tracking** - Can track intensity trends over time
- ✅ **Benchmark comparison** - Can compare against industry standards
- ✅ **Goal tracking** - Can track progress toward intensity reduction goals

---

### ❌ **CONS of Option B: Create Carbon Footprint Records**

#### 1. **Managed Package Restrictions**

**Challenge:**
- ⚠️ May not be able to add `Quarter__c` field to `StnryAssetCrbnFtprnt` (managed package)
- ⚠️ May not be able to add lookup to `EmployeeDemographicSum` on CFR objects
- ⚠️ Upgrade compatibility concerns

**Impact:**
- **Must test in sandbox** - Verify fields can be added
- **Risk of breaking** - NZC upgrades may remove custom fields
- **Limited customization** - May not be able to add all desired fields

**Mitigation:**
- ✅ Test Quarter field addition in sandbox first
- ✅ Use Account-based relationships if direct lookup not possible
- ✅ Document custom fields for upgrade testing

---

#### 2. **Complex Aggregation Logic**

**Challenge:**
- Must aggregate multiple energy use records per quarter
- Flow limitations for bulk aggregation
- May require Apex for performance

**Impact:**
- **More complex implementation** - Requires Apex for aggregation
- **Performance concerns** - May hit governor limits with many records
- **Maintenance overhead** - More code to maintain

**Mitigation:**
- ✅ Use Apex batch job for aggregation (better performance)
- ✅ Aggregate incrementally as EUR records created
- ✅ Use CFR's built-in aggregation (if available)

---

#### 3. **Emission Calculation Complexity**

**Challenge:**
- Energy use records contain consumption (kWh, liters)
- Carbon footprint records need emissions (tCO2e)
- Must calculate emissions from consumption using emission factors

**Impact:**
- **Complex calculation** - Requires emission factors and conversion logic
- **May need NZC's calculation engine** - Cannot calculate ourselves
- **Data quality concerns** - Emission factors may vary

**Mitigation:**
- ✅ Let NZC calculate emissions (if auto-calculation available)
- ✅ Use NZC's emission factors (standardized)
- ✅ Trigger NZC's calculation engine (if API available)

---

#### 4. **Scope3CrbnFtprnt Object Doesn't Exist**

**Challenge:**
- Scope3CrbnFtprnt object not found in NZC metadata
- Scope 3 energy use records (AirTravelEnrgyUse, etc.) have no CFR object

**Impact:**
- **Cannot create Scope 3 CFR records** - No object to create
- **Must aggregate to other objects** - VehicleAssetCrbnFtprnt or StnryAssetCrbnFtprnt
- **Less granular** - Scope 3 data mixed with other emissions

**Mitigation:**
- ✅ Aggregate Scope 3 EUR to VehicleAssetCrbnFtprnt (has Scope 3 fields)
- ✅ Aggregate Scope 3 EUR to StnryAssetCrbnFtprnt (has Scope 3 fields)
- ✅ Use AnnualEmssnInventory for Scope 3 totals

---

#### 5. **Implementation Effort**

**Estimated Effort:** +20-25 hours

**Breakdown:**
- Add Quarter fields to CFR objects: 4 hours (if allowed)
- Create Apex class for aggregation: 8 hours
- Create Flow to call Apex: 4 hours
- Create record-triggered flows: 4 hours
- Testing and refinement: 5 hours

**Comparison:**
- Option A (Aggregate to Quarterly_KPI_Summary__c): +12-15 hours
- Option B (Create CFR records): +20-25 hours
- **Difference:** +8-10 hours (~$1,200-$2,000)

---

## Recommended Approach: Hybrid Solution

### ✅ **RECOMMENDED: Create Quarterly CFR Records + Link to Quarterly_KPI_Summary__c**

**Architecture:**

```
Energy Use Record Created
↓
Flow: Determine Quarter from EndDate
↓
Flow: Aggregate EUR records (via Apex)
↓
Flow: Create/Update Quarterly StnryAssetCrbnFtprnt
├── Quarter__c = Q1, Q2, Q3, Q4
├── ReportingYear = 2026
├── TotScope1EmissionsInTco2e = Aggregated from EUR
└── TotEnergyConsumptionInKwh = Aggregated from EUR
↓
Flow: Link to Quarterly_KPI_Summary__c
└── Quarterly_KPI_Summary__c.Related_StnryAssetCrbnFtprnt__c = CFR.Id
↓
Formula Fields on Quarterly_KPI_Summary__c:
├── Source_Scope1_Emissions__c = Related_StnryAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e
├── Source_Energy_Consumption__c = Related_StnryAssetCrbnFtprnt__r.TotEnergyConsumptionInKwh
└── Intensity Metrics:
    ├── Emission_Per_FTE__c = Source_Scope1_Emissions__c / Related_EmployeeDemographicSum__r.EmployeeCount
    └── Emission_Per_kWh__c = Source_Scope1_Emissions__c / Source_Energy_Consumption__c
```

**Benefits:**
- ✅ **Best of both worlds** - CFR records + KPI integration
- ✅ **Quarterly intensity metrics** - Can calculate in Lightning reports on CFR
- ✅ **KPI integration** - Can also calculate on Quarterly_KPI_Summary__c
- ✅ **Flexible reporting** - Can report on CFR or KPI level

**Effort:** +20-25 hours (Option B) + existing v3.2 enhancements

---

## Lightning Report Formula Examples

### Example 1: Quarterly Intensity Metrics Report

**Report Type:** Custom Report Type
```
Primary Object: StnryAssetCrbnFtprnt
Related Objects:
- Account
- EmployeeDemographicSum (via Account)
- Quarterly_Reporting_Period__c (via Quarter__c)
```

**Columns:**
- Quarter__c
- Fiscal_Year__c
- Account.Name
- TotScope1EmissionsInTco2e
- TotEnergyConsumptionInKwh
- EmployeeDemographicSum__r.EmployeeCount (via Account)
- **Formula: Emission_Per_FTE__c**
- **Formula: Emission_Per_kWh__c**

**Formula Field Definitions:**

**Emission_Per_FTE__c** (Formula: Number)
```
IF(EmployeeDemographicSum__r.EmployeeCount > 0,
   TotScope1EmissionsInTco2e / EmployeeDemographicSum__r.EmployeeCount,
   NULL)
```

**Emission_Per_kWh__c** (Formula: Number)
```
IF(TotEnergyConsumptionInKwh > 0,
   TotScope1EmissionsInTco2e / TotEnergyConsumptionInKwh,
   NULL)
```

---

### Example 2: Quarterly Variance Report

**Report Type:** Custom Report Type
```
Primary Object: StnryAssetCrbnFtprnt
Grouping: Quarter__c, Fiscal_Year__c
```

**Columns:**
- Quarter__c
- Fiscal_Year__c
- Emission_Per_FTE__c (from Example 1)
- **Formula: QoQ_Intensity_Variance__c**
- **Formula: YoY_Intensity_Variance__c**

**Formula Field Definitions:**

**QoQ_Intensity_Variance__c** (Formula: Percent)
```
IF(PRIORVALUE(Emission_Per_FTE__c) > 0,
   ((Emission_Per_FTE__c - PRIORVALUE(Emission_Per_FTE__c)) / PRIORVALUE(Emission_Per_FTE__c)) * 100,
   NULL)
```

**YoY_Intensity_Variance__c** (Formula: Percent)
```
IF(PrevYrAnnlCarbonFootprintId__r.Emission_Per_FTE__c > 0,
   ((Emission_Per_FTE__c - PrevYrAnnlCarbonFootprintId__r.Emission_Per_FTE__c) / 
    PrevYrAnnlCarbonFootprintId__r.Emission_Per_FTE__c) * 100,
   NULL)
```

---

## Conclusion

### ✅ **VALIDATION: Intensity Metrics Assumption**

**Your Assumption:** ✅ **VALIDATED**

- ✅ Can create quarterly intensity metrics (emission per FTE, emission per kWh)
- ✅ Can use Lightning report formulas (no custom fields needed)
- ✅ Can establish relationships between StnryAssetCrbnFtprnt and EmployeeDemographicSum (via Account or custom lookup)

**Recommended Approach:**
- ✅ **Option B** (Create quarterly CFR records) provides best foundation for intensity metrics
- ✅ **Hybrid solution** (CFR + Quarterly_KPI_Summary__c) provides maximum flexibility
- ✅ **Lightning report formulas** enable ad-hoc intensity analysis

---

### 📊 **Final Recommendation**

**Proceed with Option B** if:
- ✅ Quarterly carbon footprint records are required for other NZC processes
- ✅ Intensity metrics are critical requirement
- ✅ Budget allows +20-25 hours
- ✅ Can add Quarter fields to CFR objects (test in sandbox first)

**Use Option A** if:
- ⚠️ Budget is constrained (+12-15 hours vs. +20-25 hours)
- ⚠️ Cannot add Quarter fields to CFR objects (managed package restrictions)
- ⚠️ Intensity metrics can be calculated on Quarterly_KPI_Summary__c (sufficient)

**Hybrid Approach** (Recommended):
- ✅ Create quarterly CFR records (Option B)
- ✅ Link to Quarterly_KPI_Summary__c (v3.2 enhancement)
- ✅ Calculate intensity metrics in both places (CFR reports + KPI formulas)
- ✅ Maximum flexibility and reporting options

---

*This analysis validates your intensity metrics assumption and provides comprehensive evaluation of Option B with extended pros/cons based on EUR vs CFR document benefits.*
