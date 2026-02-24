# Import Management Solution Extension Analysis
## Automating Quarterly Carbon Footprint Creation from Energy Use Records

**Date:** February 11, 2026  
**Proposed Enhancement:** Extend Import Management Solution to create quarterly carbon footprint records

---

## Executive Summary

### Proposed Enhancement

**Extend the existing Import Management Solution** to automatically create and match quarterly carbon footprint records (`StnryAssetCrbnFtprnt`, `VehicleAssetCrbnFtprnt`, `Scope3CrbnFtprnt`) from Energy Use Records (`StnryAssetEnrgyUse`, `VehicleAssetEnrgyUse`, etc.) using a **record-triggered flow** that:

1. **Triggers on Energy Use Record creation/update**
2. **Determines quarter** based on End Date of energy use record
3. **Creates or updates** quarterly carbon footprint records
4. **Matches** energy use records to appropriate carbon footprint records

---

## Current Import Management Solution Architecture

### How It Works Today

```
ImportRecord__c (Staging Object)
├── StartDate__c (Date)
├── EndDate__c (Date)
├── ConsumptionValue__c (Number)
├── ConsumptionSettingType__c (Picklist: "StationaryEnergyUse", "VehicleEnergyUse", etc.)
└── SrcId__c (Text) → Links to emission source

↓ [NZC_ImportRecordBatch processes]

Energy Use Records (EUR) Created:
├── StnryAssetEnrgyUse
│   ├── StartDate (Date) ← Split from ImportRecord__c
│   ├── EndDate (Date) ← Split from ImportRecord__c
│   ├── StnryAssetEnvrSrcId → StnryAssetEnvrSrc (emission source)
│   └── ImportRecord__c → Links back to ImportRecord__c
│
├── VehicleAssetEnrgyUse
│   ├── StartDate (Date)
│   ├── EndDate (Date)
│   ├── VehicleAssetEmssnSrcId → VehicleAssetEmssnSrc
│   └── ImportRecord__c → Links back to ImportRecord__c
│
└── [Other EUR types: AirTravelEnrgyUse, FrgtHaulingEnrgyUse, etc.]
```

### Key Features of Current Solution

1. **Date Splitting:** Uses `NZC_CalendarSplitting` to split ImportRecord__c bills into fiscal period buckets
2. **Proration:** Calculates daily consumption and prorates across split periods
3. **Energy Use Record Creation:** Creates EUR records with StartDate and EndDate
4. **Fiscal Period Assignment:** Sets `Fiscal_Period__c` on EUR records

---

## Proposed Extension: Quarterly Carbon Footprint Automation

### Enhancement Architecture

```
Energy Use Record Created/Updated
├── StnryAssetEnrgyUse
│   ├── EndDate: 2026-03-31 (Q1 end)
│   └── StnryAssetEnvrSrcId → StnryAssetEnvrSrc
│
↓ [Record-Triggered Flow: After Create/Update]

Determine Quarter from EndDate:
├── EndDate = 2026-03-31 → Q1 2026
├── EndDate = 2026-06-30 → Q2 2026
├── EndDate = 2026-09-30 → Q3 2026
└── EndDate = 2026-12-31 → Q4 2026

↓ [Flow Logic]

Find or Create Quarterly Carbon Footprint:
├── StnryAssetEnrgyUse → StnryAssetCrbnFtprnt
│   ├── Match: StnryAssetEnvrSrcId + Quarter + Year
│   ├── If exists: Update emissions totals
│   └── If not exists: Create new quarterly footprint
│
├── VehicleAssetEnrgyUse → VehicleAssetCrbnFtprnt
│   ├── Match: VehicleAssetEmssnSrcId + Quarter + Year
│   ├── If exists: Update emissions totals
│   └── If not exists: Create new quarterly footprint
│
└── Scope 3 EUR → Scope3CrbnFtprnt (if object exists)
    ├── Match: Scope3EmssnSrcId + Quarter + Year
    ├── If exists: Update emissions totals
    └── If not exists: Create new quarterly footprint
```

---

## Technical Feasibility Analysis

### ✅ Feasible Components

#### 1. Record-Triggered Flow on Energy Use Records

**Trigger Objects:**
- StnryAssetEnrgyUse
- VehicleAssetEnrgyUse
- AirTravelEnrgyUse (for Scope 3)
- FrgtHaulingEnrgyUse (for Scope 3)
- GroundTravelEnrgyUse (for Scope 3)
- HotelStayEnrgyUse (for Scope 3)
- RentalCarEnrgyUse (for Scope 3)

**Flow Trigger:** After Create, After Update

**Feasibility:** ✅ **YES** - Standard Salesforce Flow capability

---

#### 2. Quarter Determination from End Date

**Logic:**
```
IF EndDate is between Jan 1 and Mar 31 → Q1
IF EndDate is between Apr 1 and Jun 30 → Q2
IF EndDate is between Jul 1 and Sep 30 → Q3
IF EndDate is between Oct 1 and Dec 31 → Q4
```

**Implementation:**
- Formula field on Energy Use Record: `Quarter__c = CASE(MONTH(EndDate), 1, "Q1", 2, "Q1", 3, "Q1", 4, "Q2", 5, "Q2", 6, "Q2", 7, "Q3", 8, "Q3", 9, "Q3", 10, "Q4", 11, "Q4", 12, "Q4", "Unknown")`
- Year: `YEAR(EndDate)`

**Feasibility:** ✅ **YES** - Formula fields and Flow formulas support this

---

#### 3. Matching Energy Use to Carbon Footprint Records

**Matching Logic:**

**For StnryAssetEnrgyUse → StnryAssetCrbnFtprnt:**
```
Match Criteria:
- StnryAssetEnvrSrcId (from EUR) = StnryAssetEnvrSrcId (on footprint)
- Quarter (derived from EndDate) = Quarter__c (on footprint) OR ReportingYear + Quarter calculation
- Year (derived from EndDate) = ReportingYear (on footprint)
```

**For VehicleAssetEnrgyUse → VehicleAssetCrbnFtprnt:**
```
Match Criteria:
- VehicleAssetEmssnSrcId (from EUR) = VehicleAssetEmssnSrcId (on footprint)
- Quarter (derived from EndDate) = Quarter calculation
- Year (derived from EndDate) = ReportingYear (on footprint)
```

**Challenge:** Carbon footprint objects may not have Quarter fields - they have `ReportingYear` (annual).

**Feasibility:** ⚠️ **PARTIAL** - Requires adding Quarter fields to carbon footprint objects OR creating quarterly records

---

#### 4. Creating/Updating Carbon Footprint Records

**Flow Actions:**
- **Get Records:** Find existing carbon footprint for quarter/year/source
- **Decision:** If found, update; if not found, create
- **Update Records:** Update emissions totals
- **Create Records:** Create new quarterly carbon footprint

**Feasibility:** ✅ **YES** - Standard Flow actions support this

---

## Critical Challenges

### ❌ Challenge #1: Carbon Footprint Objects Are Annual, Not Quarterly

**Problem:**
- `StnryAssetCrbnFtprnt` has `ReportingYear` (picklist: "2026", "2027", etc.) - **annual**
- `VehicleAssetCrbnFtprnt` has `ReportingYear` (picklist) - **annual**
- No `Quarter__c` field exists on carbon footprint objects
- No `StartDate`/`EndDate` fields for quarterly periods

**Impact:**
- **Cannot match** energy use records to quarterly carbon footprints
- **Cannot create** quarterly carbon footprint records without custom fields
- **Must add Quarter fields** to carbon footprint objects (managed package risk)

**Workaround Options:**

**Option A: Add Quarter Fields to Carbon Footprint Objects**
- Add `Quarter__c` (Picklist: Q1, Q2, Q3, Q4) to StnryAssetCrbnFtprnt
- Add `Quarter__c` to VehicleAssetCrbnFtprnt
- Add `Quarter__c` to Scope3CrbnFtprnt (if it exists)
- **Risk:** Managed package objects may not allow custom fields

**Option B: Create Quarterly Records with Year + Quarter in Name**
- Use `ReportingYear` = "2026" and create separate records per quarter
- Name pattern: "Q1-2026", "Q2-2026", etc.
- **Risk:** May violate NZC data model constraints

**Option C: Use Quarterly_KPI_Summary__c Instead**
- Don't create carbon footprint records
- Aggregate energy use data directly into Quarterly_KPI_Summary__c
- **Benefit:** No managed package risk
- **Trade-off:** Doesn't create carbon footprint records

---

### ❌ Challenge #2: Energy Use → Carbon Footprint Relationship Chain

**Problem:**
- Energy Use records link to **emission sources** (StnryAssetEnvrSrc, VehicleAssetEmssnSrc)
- Carbon Footprint records link to **emission sources** OR **Accounts**
- **No direct relationship** between Energy Use and Carbon Footprint

**Relationship Chain:**
```
StnryAssetEnrgyUse
├── StnryAssetEnvrSrcId → StnryAssetEnvrSrc
│   └── (How does StnryAssetEnvrSrc relate to StnryAssetCrbnFtprnt?)
│
StnryAssetCrbnFtprnt
├── StnryAssetEnvrSrcId → StnryAssetEnvrSrc (same source!)
└── AccountNameId → Account
```

**Matching Logic Required:**
1. Get StnryAssetEnvrSrcId from Energy Use record
2. Find StnryAssetCrbnFtprnt where:
   - StnryAssetEnvrSrcId matches
   - ReportingYear matches year from EndDate
   - Quarter matches (if Quarter field exists)

**Feasibility:** ⚠️ **COMPLEX** - Requires multi-step lookup logic

---

### ❌ Challenge #3: Aggregating Multiple Energy Use Records

**Problem:**
- One carbon footprint record may have **many energy use records**
- Must **aggregate** emissions from all energy use records for the quarter
- Flow **cannot aggregate** - can only sum in formulas or use Apex

**Example:**
```
Q1 2026 StnryAssetCrbnFtprnt
├── StnryAssetEnrgyUse #1: 100 kWh (Jan 1-15)
├── StnryAssetEnrgyUse #2: 150 kWh (Jan 16-31)
├── StnryAssetEnrgyUse #3: 200 kWh (Feb 1-28)
└── StnryAssetEnrgyUse #4: 250 kWh (Mar 1-31)

Total: 700 kWh for Q1
```

**Flow Limitation:**
- Flow **cannot sum** multiple related records in a single action
- Must use **Get Records** → **Loop** → **Assignment** → **Update**
- **Performance impact** if many energy use records per quarter

**Feasibility:** ⚠️ **POSSIBLE BUT COMPLEX** - Requires loop logic, may hit governor limits

---

### ❌ Challenge #4: Scope3CrbnFtprnt Object Doesn't Exist

**Problem:**
- Scope3CrbnFtprnt object **not found** in NZC metadata
- Scope 3 energy use records (AirTravelEnrgyUse, FrgtHaulingEnrgyUse, etc.) have no carbon footprint object

**Impact:**
- **Cannot create** Scope3CrbnFtprnt records
- Must aggregate Scope 3 energy use into **other objects**:
  - VehicleAssetCrbnFtprnt (has Scope 3 fields)
  - StnryAssetCrbnFtprnt (has Scope 3 fields)
  - AnnualEmssnInventory (has Scope 3 totals)

**Workaround:**
- Aggregate Scope 3 energy use into VehicleAssetCrbnFtprnt or StnryAssetCrbnFtprnt
- Or aggregate into Quarterly_KPI_Summary__c directly

---

### ❌ Challenge #5: Emission Calculation Complexity

**Problem:**
- Energy Use records contain **consumption values** (kWh, liters, etc.)
- Carbon Footprint records contain **emission values** (tCO2e)
- Must **calculate emissions** from consumption using emission factors
- NZC likely has **complex calculation logic** (emission factors, conversion factors)

**Impact:**
- Flow **cannot perform** complex emission calculations
- Must use **Apex** or rely on NZC's existing calculation engine
- May need to **trigger NZC's calculation** rather than calculating ourselves

**Workaround:**
- Let NZC calculate emissions (if it has auto-calculation)
- Or use Apex to calculate emissions from consumption

---

## Proposed Solution Architecture

### Option A: Flow-Based Automation (Recommended)

#### Flow Structure

**Flow Name:** `Create_Quarterly_Carbon_Footprint_From_Energy_Use`

**Trigger:** Record-Triggered Flow
- **Object:** StnryAssetEnrgyUse, VehicleAssetEnrgyUse
- **Trigger:** After Create, After Update
- **Entry Conditions:** EndDate is not null

**Flow Logic:**

```
1. Get Quarter from EndDate
   ├── Formula: Quarter__c = CASE(MONTH(EndDate), 1-3, "Q1", 4-6, "Q2", 7-9, "Q3", 10-12, "Q4")
   └── Formula: Year__c = YEAR(EndDate)

2. Get Quarterly_Reporting_Period__c
   ├── Find Quarterly_Reporting_Period__c where:
   │   ├── Quarter__c = [Quarter from step 1]
   │   └── Fiscal_Year__c = [Year from step 1]

3. Get Emission Source Account
   ├── For StnryAssetEnrgyUse:
   │   └── Get StnryAssetEnvrSrc → AccountNameId → Account
   └── For VehicleAssetEnrgyUse:
       └── Get VehicleAssetEmssnSrc → AccountNameId → Account

4. Find Existing Carbon Footprint
   ├── For StnryAssetEnrgyUse:
   │   └── Get StnryAssetCrbnFtprnt where:
   │       ├── StnryAssetEnvrSrcId = [EUR.StnryAssetEnvrSrcId]
   │       ├── ReportingYear = [Year as text: "2026"]
   │       └── Quarter__c = [Quarter] ← REQUIRES CUSTOM FIELD
   └── For VehicleAssetEnrgyUse:
       └── Get VehicleAssetCrbnFtprnt where:
           ├── VehicleAssetEmssnSrcId = [EUR.VehicleAssetEmssnSrcId]
           ├── ReportingYear = [Year as text]
           └── Quarter__c = [Quarter] ← REQUIRES CUSTOM FIELD

5. Decision: Carbon Footprint Found?
   ├── Yes → Update existing record
   └── No → Create new record

6. Update/Create Carbon Footprint
   ├── Update: Sum energy consumption from all EUR records for quarter
   └── Create: Set initial values from current EUR record
```

**Limitations:**
- ⚠️ Requires Quarter__c field on carbon footprint objects (managed package risk)
- ⚠️ Cannot aggregate emissions in Flow (must use Apex or let NZC calculate)
- ⚠️ Performance concerns with many energy use records

---

### Option B: Apex-Based Automation (More Robust)

#### Apex Class Structure

**Class Name:** `NZC_QuarterlyCarbonFootprintAutomation`

**Trigger:** Record-Triggered Flow calls Apex Action

**Apex Logic:**

```apex
public class NZC_QuarterlyCarbonFootprintAutomation {
    
    public static void processEnergyUseRecords(List<SObject> energyUseRecords) {
        // Group by emission source + quarter + year
        Map<String, List<SObject>> groupedRecords = groupBySourceAndQuarter(energyUseRecords);
        
        // For each group, find or create carbon footprint
        for (String key : groupedRecords.keySet()) {
            List<SObject> groupRecords = groupedRecords.get(key);
            
            // Determine quarter and year
            Date endDate = (Date) groupRecords[0].get('EndDate');
            String quarter = determineQuarter(endDate);
            Integer year = endDate.year();
            
            // Get emission source
            Id sourceId = (Id) groupRecords[0].get('StnryAssetEnvrSrcId'); // or VehicleAssetEmssnSrcId
            
            // Find or create carbon footprint
            SObject footprint = findOrCreateCarbonFootprint(sourceId, quarter, year);
            
            // Aggregate energy consumption
            Decimal totalConsumption = aggregateConsumption(groupRecords);
            
            // Update footprint (or let NZC calculate emissions)
            updateCarbonFootprint(footprint, totalConsumption);
        }
    }
    
    private static String determineQuarter(Date endDate) {
        Integer month = endDate.month();
        if (month <= 3) return 'Q1';
        if (month <= 6) return 'Q2';
        if (month <= 9) return 'Q3';
        return 'Q4';
    }
    
    private static SObject findOrCreateCarbonFootprint(Id sourceId, String quarter, Integer year) {
        // Query for existing quarterly footprint
        // If not found, create new one
        // Return footprint record
    }
    
    private static Decimal aggregateConsumption(List<SObject> records) {
        Decimal total = 0;
        for (SObject record : records) {
            total += (Decimal) record.get('ConsumptionValue__c'); // Field name TBD
        }
        return total;
    }
    
    private static void updateCarbonFootprint(SObject footprint, Decimal consumption) {
        // Update consumption field
        // Let NZC calculate emissions (or calculate ourselves)
        update footprint;
    }
}
```

**Benefits:**
- ✅ Can aggregate multiple records efficiently
- ✅ Can perform complex calculations
- ✅ Better performance for bulk operations
- ✅ Can handle governor limits better

**Cons:**
- ❌ More complex than Flow
- ❌ Requires Apex development (+15-20 hours)

---

### Option C: Hybrid Approach (Recommended)

**Use Flow for Simple Cases, Apex for Complex Aggregation**

**Flow Logic:**
1. Determine quarter from EndDate
2. Get Quarterly_Reporting_Period__c
3. Get emission source and Account
4. Call Apex Action for aggregation and footprint creation

**Apex Action:**
- Aggregate all energy use records for the quarter
- Find or create carbon footprint
- Update footprint with aggregated values

**Benefits:**
- ✅ Flow handles simple logic (quarter determination, lookups)
- ✅ Apex handles complex aggregation
- ✅ Best of both worlds

---

## Required Customizations

### Custom Fields Needed on Carbon Footprint Objects

#### StnryAssetCrbnFtprnt

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| **Quarter__c** | Picklist (Q1, Q2, Q3, Q4) | Yes | Identify quarterly records |
| **Quarterly_Reporting_Period__c** | Lookup(Quarterly_Reporting_Period__c) | No | Link to quarterly period |
| **Is_Quarterly_Record__c** | Checkbox | No | Flag to distinguish quarterly from annual |

**Note:** ⚠️ **Managed package risk** - May not be able to add fields

#### VehicleAssetCrbnFtprnt

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| **Quarter__c** | Picklist (Q1, Q2, Q3, Q4) | Yes | Identify quarterly records |
| **Quarterly_Reporting_Period__c** | Lookup(Quarterly_Reporting_Period__c) | No | Link to quarterly period |
| **Is_Quarterly_Record__c** | Checkbox | No | Flag to distinguish quarterly from annual |

**Note:** ⚠️ **Managed package risk** - May not be able to add fields

#### Scope3CrbnFtprnt (If Object Exists)

Same fields as above.

---

### Custom Fields Needed on Energy Use Objects

#### StnryAssetEnrgyUse

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| **Quarter__c** | Formula(Picklist) | No | Auto-calculate quarter from EndDate |
| **Year__c** | Formula(Number) | No | Auto-calculate year from EndDate |
| **Quarterly_Carbon_Footprint__c** | Lookup(StnryAssetCrbnFtprnt) | No | Link to quarterly footprint created |

**Note:** These can be added as custom fields (not managed package objects)

---

## Implementation Approach

### Step-by-Step Flow Design

#### Flow: Create_Quarterly_Carbon_Footprint_From_StnryAssetEnrgyUse

**Trigger:** Record-Triggered Flow (After Create, After Update)
**Object:** StnryAssetEnrgyUse

**Elements:**

1. **Decision: EndDate Not Null?**
   - Entry condition: `{!$Record.EndDate} != null`
   - If false → Exit

2. **Assignment: Calculate Quarter and Year**
   ```
   Quarter__c = CASE(
       MONTH({!$Record.EndDate}), 
       1, "Q1", 2, "Q1", 3, "Q1",
       4, "Q2", 5, "Q2", 6, "Q2",
       7, "Q3", 8, "Q3", 9, "Q3",
       10, "Q4", 11, "Q4", 12, "Q4",
       "Unknown"
   )
   Year__c = YEAR({!$Record.EndDate})
   ```

3. **Get Records: Quarterly_Reporting_Period__c**
   ```
   WHERE Quarter__c = {!Quarter__c}
   AND Fiscal_Year__c = {!Year__c}
   LIMIT 1
   ```

4. **Get Records: StnryAssetEnvrSrc**
   ```
   WHERE Id = {!$Record.StnryAssetEnvrSrcId}
   LIMIT 1
   ```

5. **Get Records: Account**
   ```
   WHERE Id = {!StnryAssetEnvrSrc.AccountNameId}
   LIMIT 1
   ```

6. **Get Records: Existing StnryAssetCrbnFtprnt**
   ```
   WHERE StnryAssetEnvrSrcId = {!$Record.StnryAssetEnvrSrcId}
   AND ReportingYear = {!Year__c as text}
   AND Quarter__c = {!Quarter__c} ← REQUIRES CUSTOM FIELD
   LIMIT 1
   ```

7. **Decision: Carbon Footprint Found?**
   - If found → Update path
   - If not found → Create path

8. **Update Records Path:**
   - **Get Records:** All StnryAssetEnrgyUse for this source + quarter
   - **Loop:** Sum ConsumptionValue__c
   - **Update Records:** Update StnryAssetCrbnFtprnt with total consumption
   - **Note:** May need Apex for aggregation if many records

9. **Create Records Path:**
   - **Create Records:** StnryAssetCrbnFtprnt
     - StnryAssetEnvrSrcId = {!$Record.StnryAssetEnvrSrcId}
     - ReportingYear = {!Year__c as text}
     - Quarter__c = {!Quarter__c}
     - AccountNameId = {!Account.Id}
     - StartDate = Start of quarter
     - EndDate = End of quarter
     - ConsumptionValue = {!$Record.ConsumptionValue__c} (initial, will be aggregated later)

**Complexity:** ⚠️ **HIGH** - Requires aggregation logic, may hit Flow limits

---

## Alternative Approach: Aggregate to Quarterly_KPI_Summary__c

### Simpler Solution: Skip Carbon Footprint Records

**Instead of creating carbon footprint records, aggregate directly into Quarterly_KPI_Summary__c:**

```
Energy Use Record Created
↓
Flow: Determine Quarter from EndDate
↓
Flow: Find Quarterly_KPI_Summary__c for Account + Quarter
↓
Flow: Aggregate Energy Consumption
↓
Flow: Update Quarterly_KPI_Summary__c.KPI_Env_04_Total_Energy_Consumption_kWh__c
```

**Benefits:**
- ✅ No managed package risk (Quarterly_KPI_Summary__c is custom object)
- ✅ Simpler logic (no carbon footprint matching)
- ✅ Direct KPI population
- ✅ No need for Quarter fields on carbon footprint objects

**Trade-offs:**
- ❌ Doesn't create carbon footprint records
- ❌ May need carbon footprint records for other NZC processes
- ❌ Less granular (no item-level footprints)

---

## Pros and Cons Analysis

### ✅ Pros of Proposed Extension

1. **Automated Quarterly Footprint Creation**
   - No manual creation of carbon footprint records
   - Automatic matching based on End Date
   - Reduces data entry overhead

2. **Leverages Existing Import Management**
   - Uses proven date splitting logic
   - Reuses existing energy use record structure
   - Consistent with current data flow

3. **Better Data Traceability**
   - Energy use records linked to carbon footprints
   - Can trace from import → energy use → carbon footprint → KPI

4. **Real-Time Updates**
   - Carbon footprints update as energy use records are created
   - No batch processing delay

---

### ❌ Cons of Proposed Extension

1. **Managed Package Restrictions**
   - May not be able to add Quarter fields to carbon footprint objects
   - Risk of breaking NZC functionality
   - Upgrade compatibility concerns

2. **Complex Aggregation Logic**
   - Must aggregate multiple energy use records per quarter
   - Flow limitations for aggregation
   - May require Apex for performance

3. **Emission Calculation Complexity**
   - Energy use has consumption, carbon footprint needs emissions
   - Must calculate emissions from consumption
   - May need NZC's calculation engine

4. **Performance Concerns**
   - Flow may hit governor limits with many records
   - May need batch processing instead of record-triggered flow

5. **Scope3CrbnFtprnt Object Missing**
   - Cannot create Scope 3 footprints
   - Must use alternative approach

---

## Recommended Approach

### ✅ **HYBRID SOLUTION: Aggregate to Quarterly_KPI_Summary__c**

**Instead of creating carbon footprint records, aggregate energy use directly into Quarterly_KPI_Summary__c:**

#### Flow: Aggregate_Energy_Use_To_Quarterly_KPI

**Trigger:** Record-Triggered Flow (After Create, After Update)
**Object:** StnryAssetEnrgyUse, VehicleAssetEnrgyUse

**Logic:**

```
1. Determine Quarter from EndDate
   ├── Quarter__c = CASE(MONTH(EndDate), ...)
   └── Year__c = YEAR(EndDate)

2. Get Account from Emission Source
   ├── StnryAssetEnrgyUse → StnryAssetEnvrSrc → AccountNameId → Account
   └── VehicleAssetEnrgyUse → VehicleAssetEmssnSrc → AccountNameId → Account

3. Get Quarterly_Reporting_Period__c
   └── WHERE Quarter__c = {!Quarter__c} AND Fiscal_Year__c = {!Year__c}

4. Find Quarterly_KPI_Summary__c
   └── WHERE Account__c = {!Account.Id}
       AND Quarterly_Reporting_Period__c = {!Quarterly_Reporting_Period__c.Id}

5. Decision: Quarterly_KPI_Summary Found?
   ├── Yes → Update
   └── No → Create

6. Aggregate Energy Consumption
   ├── Get Records: All Energy Use records for Account + Quarter
   ├── Loop: Sum ConsumptionValue__c
   └── Update: Quarterly_KPI_Summary__c.KPI_Env_04_Total_Energy_Consumption_kWh__c

7. Update/Create Quarterly_KPI_Summary__c
   └── Set KPI_Env_04_Total_Energy_Consumption_kWh__c = Aggregated total
```

**Benefits:**
- ✅ No managed package risk
- ✅ Simpler logic
- ✅ Direct KPI population
- ✅ Can still link to carbon footprint records manually if needed

**Implementation Effort:** +12-15 hours

---

## Alternative: Create Carbon Footprint Records (If Fields Can Be Added)

### If Quarter Fields Can Be Added to Carbon Footprint Objects

**Flow: Create_Quarterly_Carbon_Footprint**

**Logic:**

```
1. Determine Quarter from EndDate
2. Get Emission Source and Account
3. Find or Create Carbon Footprint
   ├── Match: SourceId + Quarter + Year
   └── Create if not found
4. Aggregate Energy Consumption (via Apex Action)
5. Update Carbon Footprint
   ├── Set ConsumptionValue = Aggregated total
   └── Let NZC calculate emissions (or trigger calculation)
```

**Implementation Effort:** +20-25 hours (includes Apex development)

---

## Comparison Matrix

| Approach | Pros | Cons | Effort | Risk |
|----------|------|------|--------|------|
| **Aggregate to Quarterly_KPI_Summary__c** | ✅ No managed package risk<br>✅ Simpler logic<br>✅ Direct KPI population | ❌ Doesn't create carbon footprints<br>❌ Less granular | +12-15h | Low |
| **Create Carbon Footprint Records** | ✅ Creates proper footprints<br>✅ Better data model | ❌ Managed package risk<br>❌ Complex aggregation<br>❌ May need Apex | +20-25h | High |
| **Manual Process** | ✅ No automation risk<br>✅ Full control | ❌ Manual effort<br>❌ Time-consuming | 0h | Low |

---

## Recommendation

### ✅ **RECOMMENDED: Aggregate to Quarterly_KPI_Summary__c**

**Reasons:**
1. ✅ **No managed package risk** - Uses custom objects only
2. ✅ **Simpler implementation** - Direct aggregation, no footprint matching
3. ✅ **Faster to implement** - 12-15 hours vs. 20-25 hours
4. ✅ **Meets core requirement** - KPIs populated automatically
5. ✅ **Can still link to carbon footprints** - Via Lookup fields if needed

**If Carbon Footprint Records Are Required:**
- Add Quarter fields to carbon footprint objects (if allowed)
- Use Apex for aggregation and footprint creation
- Implement as Phase 2 enhancement after validating approach

---

## Implementation Plan

### Phase 1: Aggregate to Quarterly_KPI_Summary__c (Recommended)

**Duration:** +12-15 hours

**Tasks:**
1. Add formula fields to Energy Use objects (Quarter__c, Year__c) - 2 hours
2. Create record-triggered flow on StnryAssetEnrgyUse - 4 hours
3. Create record-triggered flow on VehicleAssetEnrgyUse - 4 hours
4. Create Apex action for aggregation (if needed) - 3 hours
5. Testing and refinement - 3 hours

**Deliverable:** Energy use records automatically aggregate into Quarterly_KPI_Summary__c

---

### Phase 2: Create Carbon Footprint Records (Optional)

**Duration:** +20-25 hours (if Phase 1 successful)

**Tasks:**
1. Verify Quarter fields can be added to carbon footprint objects - 2 hours
2. Add Quarter fields to StnryAssetCrbnFtprnt, VehicleAssetCrbnFtprnt - 4 hours
3. Create Apex class for footprint creation/update - 8 hours
4. Create Flow to call Apex action - 4 hours
5. Testing and refinement - 5 hours

**Deliverable:** Quarterly carbon footprint records created automatically

---

## Conclusion

**Feasibility:** ✅ **YES, with modifications**

**Recommended Approach:**
- ✅ **Phase 1:** Aggregate energy use directly to Quarterly_KPI_Summary__c (+12-15 hours)
- ⚠️ **Phase 2:** Create carbon footprint records if required (+20-25 hours, if fields can be added)

**Key Considerations:**
- ⚠️ Managed package restrictions may prevent Quarter fields on carbon footprint objects
- ⚠️ Aggregation complexity requires Apex for performance
- ✅ Simpler approach (aggregate to KPIs) avoids managed package risk

---

*This analysis demonstrates how the Import Management Solution can be extended to automate quarterly carbon footprint creation, with recommendations for the most feasible approach.*
