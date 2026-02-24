# Import Management Extension: Quick Summary
## Automating Quarterly Carbon Footprint Creation

**Date:** February 11, 2026  
**Status:** ✅ Feasible with modifications

---

## Executive Summary

**Question:** Can the Import Management Solution be extended to automatically create quarterly carbon footprint records from energy use records?

**Answer:** ✅ **YES**, but with important considerations:

1. **Direct carbon footprint creation** has managed package risks (may not be able to add Quarter fields)
2. **Simpler alternative:** Aggregate energy use directly into `Quarterly_KPI_Summary__c` (recommended)
3. **Complex aggregation** requires Apex for performance

---

## Key Findings

### ✅ What Works

1. **Record-triggered flow on Energy Use records** - Standard Salesforce capability
2. **Quarter determination from End Date** - Formula fields can calculate quarter
3. **Matching to Quarterly_Reporting_Period__c** - Straightforward lookup
4. **Aggregation to Quarterly_KPI_Summary__c** - Feasible with Flow or Apex

### ⚠️ Challenges

1. **Carbon footprint objects are annual, not quarterly**
   - `StnryAssetCrbnFtprnt` has `ReportingYear` (annual)
   - No `Quarter__c` field exists
   - **Risk:** May not be able to add Quarter fields (managed package)

2. **Complex aggregation logic**
   - Must sum multiple energy use records per quarter
   - Flow limitations for bulk aggregation
   - **Solution:** Use Apex for aggregation

3. **Emission calculation complexity**
   - Energy use = consumption (kWh)
   - Carbon footprint = emissions (tCO2e)
   - **Solution:** Let NZC calculate emissions or use Apex

4. **Scope3CrbnFtprnt object doesn't exist**
   - Scope 3 data in other objects
   - **Solution:** Aggregate to VehicleAssetCrbnFtprnt or Quarterly_KPI_Summary__c

---

## Recommended Approach

### ✅ **Option A: Aggregate to Quarterly_KPI_Summary__c** (Recommended)

**Flow Logic:**
```
Energy Use Record Created
↓
Determine Quarter from EndDate
↓
Find Quarterly_KPI_Summary__c for Account + Quarter
↓
Aggregate Energy Consumption (sum all EUR for quarter)
↓
Update Quarterly_KPI_Summary__c.KPI_Env_04_Total_Energy_Consumption_kWh__c
```

**Benefits:**
- ✅ No managed package risk
- ✅ Simpler implementation (12-15 hours)
- ✅ Direct KPI population
- ✅ Meets core requirement

**Implementation:**
- Record-triggered flow on `StnryAssetEnrgyUse` and `VehicleAssetEnrgyUse`
- Formula fields for Quarter/Year calculation
- Apex action for aggregation (if many records)

---

### ⚠️ **Option B: Create Carbon Footprint Records** (If Required)

**Flow Logic:**
```
Energy Use Record Created
↓
Determine Quarter from EndDate
↓
Find or Create StnryAssetCrbnFtprnt for Source + Quarter + Year
↓
Aggregate Energy Consumption (via Apex)
↓
Update Carbon Footprint (let NZC calculate emissions)
```

**Requirements:**
- ⚠️ Must add `Quarter__c` field to carbon footprint objects (managed package risk)
- ⚠️ Requires Apex for aggregation (20-25 hours)
- ⚠️ More complex implementation

**Use Case:** Only if quarterly carbon footprint records are required for other NZC processes

---

## Implementation Effort Comparison

| Approach | Hours | Risk | Complexity |
|----------|-------|------|------------|
| **Aggregate to Quarterly_KPI_Summary__c** | +12-15h | Low | Medium |
| **Create Carbon Footprint Records** | +20-25h | High | High |
| **Manual Process** | 0h | Low | Low |

---

## Next Steps

### Phase 1: Implement Aggregation to Quarterly_KPI_Summary__c

1. ✅ Add formula fields to Energy Use objects (Quarter__c, Year__c)
2. ✅ Create record-triggered flow on StnryAssetEnrgyUse
3. ✅ Create record-triggered flow on VehicleAssetEnrgyUse
4. ✅ Create Apex action for aggregation (if needed)
5. ✅ Test and refine

**Timeline:** 12-15 hours

---

### Phase 2: Create Carbon Footprint Records (Optional)

**Only if:**
- Quarterly carbon footprint records are required
- Quarter fields can be added to managed package objects
- Phase 1 is successful

**Timeline:** +20-25 hours

---

## Key Decision Points

1. **Do you need quarterly carbon footprint records?**
   - If YES → Option B (with managed package risk)
   - If NO → Option A (recommended)

2. **Can Quarter fields be added to carbon footprint objects?**
   - Test in sandbox first
   - If YES → Option B feasible
   - If NO → Option A only

3. **How many energy use records per quarter?**
   - If < 100 → Flow aggregation OK
   - If > 100 → Apex aggregation required

---

## Conclusion

**Recommended:** Start with **Option A** (aggregate to Quarterly_KPI_Summary__c)

- ✅ Lower risk
- ✅ Faster implementation
- ✅ Meets core requirement (KPIs populated)
- ✅ Can add Option B later if needed

**Full analysis:** See `Import_Management_Extension_Analysis.md`
