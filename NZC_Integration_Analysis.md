# Net Zero Cloud Integration Analysis
## How Quarterly_KPI_Summary__c Ties into StnryAssetCrbnFtprnt and AnnualEmssnInventory

**Date:** February 11, 2026  
**Current Architecture:** v3.0 Minimal (180h option)

---

## Executive Summary

### Current Integration Status: ⚠️ **INDIRECT / MANUAL**

The current v3.0 Minimal design has **no direct relationship** between `Quarterly_KPI_Summary__c` and NZC environmental objects (`StnryAssetCrbnFtprnt`, `AnnualEmssnInventory`). 

**Integration is achieved through:**
1. **Account-based linking** (both link to same Account for platform identification)
2. **Manual data entry** (users manually enter Environmental KPIs from NZC objects)
3. **Data quality flags** (`Is_Estimated__c` on both sides for consistency)

**This is by design** - the minimal architecture prioritizes simplicity and manual control over automated integration.

---

## Current Architecture: v3.0 Minimal

### Relationship Diagram

```
Account (Platform/Group)
├── AnnualEmssnInventory (NZC Standard Object)
│   ├── Is_Estimated__c (Custom Field)
│   ├── [Standard NZC fields: TotalScope1Emissions, etc.]
│   └── VehicleAssetCrbnFtprnt (Child via AnnualEmssnInventoryId)
│       ├── TotScope1EmissionsInTco2e
│       ├── TotScope2LocBasedEmissions
│       ├── TotScope2MktBasedEmissions
│       ├── TotalScp3DnstrmEmissions
│       └── TotalScp3UpstrmEmissions
│
├── StnryAssetCrbnFtprnt (NZC Standard Object)
│   ├── Is_Estimated__c (Custom Field)
│   ├── [Standard NZC fields: TotScope1EmissionsInTco2e, etc.]
│   └── StnryAssetCrbnFtprntItm (Child via ParentCarbonFootprintId)
│       ├── TotalEnergyConsumptionInKwh
│       └── TotalEmissionsInTco2e
│
└── Quarterly_KPI_Summary__c (Custom Object)
    ├── Account__c (Lookup → Account)
    ├── Quarterly_Reporting_Period__c (Master-Detail)
    ├── Related_AnnualEmssnInventory__c (Lookup) [NEW in v3.2]
    ├── Related_VehicleAssetCrbnFtprnt__c (Lookup) [NEW in v3.2]
    ├── Related_StnryAssetCrbnFtprnt__c (Lookup) [NEW in v3.2]
    ├── Related_StnryAssetCrbnFtprntItm__c (Lookup) [NEW in v3.2]
    └── Environmental KPI Fields:
        ├── KPI_Env_01_Total_Scope1_Emissions_tCO2e__c
        ├── KPI_Env_02_Total_Scope2_Emissions_tCO2e__c
        ├── KPI_Env_03_Total_Scope3_Emissions_tCO2e__c
        ├── KPI_Env_04_Total_Energy_Consumption_kWh__c
        └── ... (6 more Environmental KPIs)
```

### Key Points

1. **No Direct Relationship (v3.0 Minimal):**
   - ❌ No Lookup from Quarterly_KPI_Summary__c → StnryAssetCrbnFtprnt
   - ❌ No Lookup from Quarterly_KPI_Summary__c → AnnualEmssnInventory
   - ❌ No Lookup from Quarterly_KPI_Summary__c → VehicleAssetCrbnFtprnt
   - ❌ No Lookup from Quarterly_KPI_Summary__c → StnryAssetCrbnFtprntItm
   - ❌ No Master-Detail relationship
   - ❌ No Junction object (Environmental_Social_Link__c was removed in v3.0)

**Note:** v3.2 Enhanced adds Lookup fields to all carbon footprint objects (optional enhancement)

2. **Indirect Linking via Account:**
   - ✅ Both Quarterly_KPI_Summary__c and NZC objects link to Account
   - ✅ Platform identification through Account hierarchy
   - ✅ Reports can join via Account

3. **Manual Data Entry:**
   - Users manually review StnryAssetCrbnFtprnt and AnnualEmssnInventory records
   - Users manually enter values into Quarterly_KPI_Summary__c Environmental KPI fields
   - No automation or data sync

---

## How Data Flows (Current Design)

### Step-by-Step Process

**Step 1: NZC Objects Contain Annual Data**
```
StnryAssetCrbnFtprnt
├── ReportingYear: "2026"
├── ReportingDate: 2026-12-31
├── TotScope1EmissionsInTco2e: 1,250.5
├── TotScope2LocBasedEmissions: 2,100.3
└── AccountNameId → Account (Platform)

AnnualEmssnInventory
├── Year: "2026"
├── TotalScope1Emissions: 1,250.5
├── TotalScope2Emissions: 2,100.3
├── TotalScope3Emissions: 3,500.8
└── AccountNameId → Account (Platform)
```

**Step 2: User Creates Quarterly KPI Summary**
```
Quarterly_KPI_Summary__c
├── Quarterly_Reporting_Period__c → Q1-2026
├── Account__c → Account (Platform) [SAME Account as NZC objects]
└── User manually enters:
    ├── KPI_Env_01_Total_Scope1_Emissions_tCO2e__c: 312.6 (Q1 portion)
    ├── KPI_Env_02_Total_Scope2_Emissions_tCO2e__c: 525.1 (Q1 portion)
    └── ... (from AnnualEmssnInventory or StnryAssetCrbnFtprnt)
```

**Step 3: Data Quality Consistency**
```
StnryAssetCrbnFtprnt.Is_Estimated__c = TRUE
AnnualEmssnInventory.Is_Estimated__c = TRUE
↓
User sets Quarterly_KPI_Summary__c values accordingly
(No automatic sync - user judgment)
```

---

## Environmental KPI Mapping

### Which KPIs Come from Which NZC Object?

| Quarterly_KPI_Summary__c Field | Primary Source | Secondary Sources | Notes |
|--------------------------------|---------------|-------------------|-------|
| **KPI_Env_01_Total_Scope1_Emissions_tCO2e__c** | AnnualEmssnInventory | VehicleAssetCrbnFtprnt, StnryAssetCrbnFtprnt | Annual total, user prorates to quarter |
| **KPI_Env_02_Total_Scope2_Emissions_tCO2e__c** | AnnualEmssnInventory | VehicleAssetCrbnFtprnt, StnryAssetCrbnFtprnt | Annual total, user prorates to quarter |
| **KPI_Env_03_Total_Scope3_Emissions_tCO2e__c** | AnnualEmssnInventory | VehicleAssetCrbnFtprnt (Dnstrm + Upstrm), StnryAssetCrbnFtprnt (Dnstrm + Upstrm) | Annual total, user prorates to quarter. Scope3CrbnFtprnt object not found - data in other objects |
| **KPI_Env_04_Total_Energy_Consumption_kWh__c** | StnryAssetCrbnFtprnt | StnryAssetCrbnFtprntItm (sum of items) | Annual total, user prorates to quarter |
| **KPI_Env_05_Renewable_Energy_Percentage__c** | StnryAssetCrbnFtprnt | (Calculate from items) | Can use annual value or calculate quarterly |
| **KPI_Env_06_Waste_Generated_Tonnes__c** | ❌ Not in NZC | Manual entry | No NZC source |
| **KPI_Env_07_Waste_Recycled_Percentage__c** | ❌ Not in NZC | Manual entry | No NZC source |
| **KPI_Env_08_Water_Consumption_Litres__c** | ❌ Not in NZC | Manual entry | No NZC source |
| **KPI_Env_09_Carbon_Offset_Purchased_tCO2e__c** | ❌ Not in NZC | Manual entry | No NZC source |
| **KPI_Env_10_Green_Building_Certifications__c** | ❌ Not in NZC | Manual entry | No NZC source |

**Key Insight:** 
- **5 out of 10 Environmental KPIs** have potential NZC sources
- **Multiple source options** available (AnnualEmssnInventory, VehicleAssetCrbnFtprnt, StnryAssetCrbnFtprnt, StnryAssetCrbnFtprntItm)
- Still requires **manual proration** from annual to quarterly
- **Scope3CrbnFtprnt object not found** - Scope 3 data exists in VehicleAssetCrbnFtprnt and StnryAssetCrbnFtprnt objects

---

## Limitations of Current Design

### ❌ Limitation #1: No Automatic Data Sync

**Problem:**
- Changes to StnryAssetCrbnFtprnt or AnnualEmssnInventory **do not automatically update** Quarterly_KPI_Summary__c
- Users must **manually re-enter** values if source data changes

**Impact:**
- Risk of **data inconsistency**
- **Manual effort** required to keep KPIs in sync
- **No audit trail** linking KPI values to source records

---

### ❌ Limitation #2: Manual Proration Required

**Problem:**
- NZC objects contain **annual totals** (Year = "2026")
- Quarterly_KPI_Summary__c needs **quarterly values** (Q1, Q2, Q3, Q4)
- Users must **manually prorate** annual totals to quarters

**Example:**
```
AnnualEmssnInventory.TotalScope1Emissions = 1,250.5 tCO2e (for 2026)
↓
User must manually calculate:
- Q1: 312.6 tCO2e (assumed 25% of annual)
- Q2: 312.6 tCO2e
- Q3: 312.6 tCO2e
- Q4: 312.6 tCO2e

But actual quarterly distribution may not be equal!
```

**Impact:**
- **Inaccurate quarterly values** if proration assumptions are wrong
- **No validation** that Q1+Q2+Q3+Q4 = Annual total
- **Manual calculation** overhead

---

### ❌ Limitation #3: No Source Record Traceability

**Problem:**
- Cannot easily identify **which StnryAssetCrbnFtprnt or AnnualEmssnInventory record** was used to populate a KPI
- No way to **drill down** from Quarterly_KPI_Summary__c to source data

**Impact:**
- **Difficult to audit** KPI values
- **Hard to explain** discrepancies
- **No data lineage** tracking

---

### ❌ Limitation #4: Cross-Object Reporting Complexity

**Problem:**
- To compare Quarterly_KPI_Summary__c values with source NZC data, reports must:
  1. Join Quarterly_KPI_Summary__c → Account
  2. Join StnryAssetCrbnFtprnt → Account
  3. Join AnnualEmssnInventory → Account
  4. Filter by Account and Year/Quarter

**Impact:**
- **Complex report types** required
- **Slower report performance** (multiple joins)
- **Difficult for users** to create ad-hoc reports

---

## Comparison: Current vs. Enhanced Integration Options

### Option A: Current Design (v3.0 Minimal)

| Aspect | Implementation |
|--------|----------------|
| **Relationship** | Indirect (via Account) |
| **Data Sync** | Manual entry |
| **Proration** | Manual calculation |
| **Traceability** | None |
| **Complexity** | Low |
| **Custom Objects** | 2 |
| **Custom Fields** | 3 (on NZC objects) |
| **Automation** | None |

**Pros:**
- ✅ Simple data model
- ✅ No automation complexity
- ✅ User has full control
- ✅ Fast to implement

**Cons:**
- ❌ Manual data entry overhead
- ❌ Risk of data inconsistency
- ❌ No source traceability
- ❌ Manual proration required

---

### Option B: Enhanced Integration (v2.1 Simplified - Removed in v3.0)

**What Was Removed:**
- `Environmental_Social_Link__c` junction object
- Lookup fields linking Quarterly_KPI_Summary__c to NZC objects
- Automated flows to sync data

**What It Would Add:**

| Component | Purpose |
|-----------|---------|
| **Environmental_Social_Link__c** | Junction object linking Quarterly_KPI_Summary__c to StnryAssetCrbnFtprnt and AnnualEmssnInventory |
| **Lookup Fields** | Quarterly_KPI_Summary__c → StnryAssetCrbnFtprnt, AnnualEmssnInventory |
| **Flow Automation** | Auto-populate KPIs from NZC objects (with proration logic) |
| **Rollup Summary Fields** | Count of related NZC records on Quarterly_KPI_Summary__c |

**Pros:**
- ✅ Direct relationship to source data
- ✅ Automated data sync (if flows added)
- ✅ Source traceability
- ✅ Better audit trail

**Cons:**
- ❌ More complex data model (+1 custom object)
- ❌ Requires automation (Flows/Apex)
- ❌ Higher implementation cost (+20-30 hours)
- ❌ Still requires proration logic (complex)

---

### Option C: Full Integration (v2.0 Complex - Removed in v3.0)

**What Was Removed:**
- All automation
- Junction objects
- Direct relationships

**What It Would Add:**
- Automated fluctuation detection
- Evidence management
- Complex aggregation flows
- Platform-to-group rollups

**Cost:** +$50-70K vs. v3.0 Minimal

---

## Recommended Enhancements (If Integration Needed)

### Enhancement #1: Add Lookup Fields (Low Effort)

**Add to Quarterly_KPI_Summary__c:**
```apex
Fields:
- Related_AnnualEmssnInventory__c (Lookup: AnnualEmssnInventory)
- Related_StnryAssetCrbnFtprnt__c (Lookup: StnryAssetCrbnFtprnt)
```

**Benefits:**
- ✅ Direct link to source records
- ✅ Better traceability
- ✅ Easier reporting

**Effort:** +2 hours (add 2 lookup fields)

---

### Enhancement #2: Add Formula Fields for Source Data (Medium Effort)

**Add to Quarterly_KPI_Summary__c:**
```apex
Formula Fields:
- Source_Annual_Scope1__c = Related_AnnualEmssnInventory__r.TotalScope1Emissions
- Source_Annual_Scope2__c = Related_AnnualEmssnInventory__r.TotalScope2Emissions
- Source_Annual_Scope3__c = Related_AnnualEmssnInventory__r.TotalScope3Emissions
- Source_Annual_Energy__c = Related_StnryAssetCrbnFtprnt__r.TotEnergyConsumptionInKwh
```

**Benefits:**
- ✅ See source annual values alongside quarterly KPIs
- ✅ Easier validation (Q1+Q2+Q3+Q4 should ≈ Annual)
- ✅ No need to navigate to related records

**Effort:** +4 hours (add 4 formula fields)

---

### Enhancement #3: Add Validation Rule (Low Effort)

**Add Validation Rule:**
```apex
Rule: Quarterly_Total_Should_Match_Annual
IF Quarterly_Reporting_Period__r.Quarter__c = 'Q4'
AND (KPI_Env_01__c + [Q1 Value] + [Q2 Value] + [Q3 Value]) 
    != Related_AnnualEmssnInventory__r.TotalScope1Emissions
THEN Error: "Q1+Q2+Q3+Q4 totals do not match annual inventory"
```

**Benefits:**
- ✅ Data quality validation
- ✅ Prevents proration errors

**Effort:** +2 hours (add validation rule)

**Note:** Requires storing Q1-Q3 values (adds complexity)

---

### Enhancement #4: Add Flow for Auto-Population (High Effort)

**Flow Logic:**
```
1. When Quarterly_KPI_Summary__c created/updated
2. If Related_AnnualEmssnInventory__c is populated
3. Get AnnualEmssnInventory record
4. Calculate quarterly proration (25% of annual, or date-based)
5. Update KPI_Env_01__c, KPI_Env_02__c, etc.
```

**Benefits:**
- ✅ Automated data sync
- ✅ Reduces manual entry
- ✅ Ensures consistency

**Cons:**
- ❌ Proration logic is complex (equal vs. date-based vs. actual)
- ❌ May not match actual quarterly distribution
- ❌ Requires maintenance

**Effort:** +15-20 hours (build Flow + test)

---

## Reporting Integration

### Current Reporting Approach

**Report Type:** Custom Report Type
```
Primary Object: Quarterly_KPI_Summary__c
Related Objects: Account, Quarterly_Reporting_Period__c
```

**To Include NZC Data:**
- Must create **separate report** on StnryAssetCrbnFtprnt or AnnualEmssnInventory
- Join via Account manually in Excel
- Or use **Matrix Report** with Account as grouping

**Example Report:**
```
Report: Quarterly KPIs vs. Annual Inventory

Columns:
- Account Name
- Quarter
- KPI_Env_01_Total_Scope1_Emissions_tCO2e__c (from Quarterly_KPI_Summary__c)
- [Manual lookup] AnnualEmssnInventory.TotalScope1Emissions (from separate query)
- Variance = KPI - Annual/4
```

---

### Enhanced Reporting (With Lookup Fields)

**If Enhancement #1 Added:**

**Report Type:** Custom Report Type
```
Primary Object: Quarterly_KPI_Summary__c
Related Objects: 
- Account
- Quarterly_Reporting_Period__c
- AnnualEmssnInventory (via Related_AnnualEmssnInventory__c)
- StnryAssetCrbnFtprnt (via Related_StnryAssetCrbnFtprnt__c)
```

**Single Report Can Show:**
- Quarterly KPI values
- Source annual values
- Variance calculations
- All in one report!

---

## Data Quality Considerations

### Is_Estimated__c Flag Consistency

**Current Design:**
```
StnryAssetCrbnFtprnt.Is_Estimated__c = TRUE
AnnualEmssnInventory.Is_Estimated__c = TRUE
↓
User should set Quarterly_KPI_Summary__c values accordingly
(But no field on Quarterly_KPI_Summary__c to track this!)
```

**Issue:** No way to flag Quarterly_KPI_Summary__c records as "estimated" based on source data.

**Enhancement Option:**
Add formula field to Quarterly_KPI_Summary__c:
```apex
Is_Source_Estimated__c (Formula: Checkbox)
= Related_AnnualEmssnInventory__r.Is_Estimated__c 
  || Related_StnryAssetCrbnFtprnt__r.Is_Estimated__c
```

**Effort:** +1 hour

---

## Summary: Current Integration Status

### ✅ What Works

1. **Account-based linking** - Both systems use Account for platform identification
2. **Manual data entry** - Users can enter KPIs based on NZC data
3. **Data quality flags** - Is_Estimated__c on NZC objects for transparency

### ⚠️ What's Missing

1. **Direct relationships** - No Lookup fields to source records
2. **Automated sync** - No Flows to auto-populate KPIs
3. **Source traceability** - Cannot easily link KPI values to source records
4. **Proration automation** - Manual calculation required
5. **Validation** - No checks that quarterly totals match annual

### 💡 Recommended Next Steps

**If Integration Needed:**

1. **Add Lookup Fields** (Enhancement #1) - +2 hours
   - Provides source traceability
   - Enables better reporting
   - Low effort, high value

2. **Add Formula Fields** (Enhancement #2) - +4 hours
   - Shows source annual values
   - Enables validation
   - Medium effort, medium value

3. **Add Validation Rule** (Enhancement #3) - +2 hours
   - Ensures data quality
   - Prevents proration errors
   - Low effort, high value

**Total Enhancement Cost:** +8 hours (adds $1,200-$1,600 to project)

**If Full Automation Needed:**

4. **Add Flow for Auto-Population** (Enhancement #4) - +15-20 hours
   - Automated data sync
   - Reduces manual effort
   - High effort, high value (if proration logic is acceptable)

**Total Full Integration Cost:** +23-28 hours (adds $3,450-$5,600 to project)

---

## Conclusion

The current v3.0 Minimal design has **intentional loose coupling** with NZC objects:

- ✅ **Simple** - No complex relationships
- ✅ **Flexible** - Users control data entry
- ⚠️ **Manual** - Requires manual data entry and proration
- ⚠️ **No traceability** - Cannot easily link KPIs to source records

**If tighter integration is needed**, the recommended enhancements above can be added incrementally without requiring a complete architecture change.

---

*This analysis shows the current integration approach and options for enhancement if tighter coupling with NZC objects is desired.*
