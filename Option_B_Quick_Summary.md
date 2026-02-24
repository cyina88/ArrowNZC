# Option B: Quick Summary - Intensity Metrics Validation
## Creating Quarterly Carbon Footprint Records from Energy Use Records

**Date:** February 11, 2026

---

## ✅ **VALIDATION RESULT: Your Assumption is CORRECT**

**Your Assumption:** Quarterly intensity metrics (emission per FTE, emission per kWh) can be created using Lightning reporting formulas by establishing relationships between `StnryAssetCrbnFtprnt` and `EmployeeDemographicSum`.

**Answer:** ✅ **YES, FEASIBLE**

---

## Key Benefits from EUR vs CFR Document

### ✅ Benefit #1: Built-In Aggregation
- CFR objects **automatically roll up** EUR data
- No manual aggregation required
- Real-time updates when EUR records change

### ✅ Benefit #2: Built-In Intensity Calculations
- CFR objects support **Energy Consumption Intensity** calculations
- Can calculate **Water Intensity** (Total Consumption / Employee Count)
- Designed for performance benchmarking

### ✅ Benefit #3: Built-In Variance Calculations
- **Regional Variance:** Compare against benchmarks
- **Annual Intensity Variance:** YoY comparison
- **Monthly Variance:** Track consumption patterns

### ✅ Benefit #4: Supplemental Emissions Support
- Can add "true-up" emissions not captured in raw data
- Separates calculated vs. supplemental emissions
- Better audit trail

---

## Intensity Metrics Implementation

### Lightning Report Formula Approach

**Report Type:** Custom Report Type
```
Primary Object: StnryAssetCrbnFtprnt
Related Objects: EmployeeDemographicSum (via Account)
```

**Formula Fields:**

1. **Emission_Per_FTE__c**
   ```
   TotScope1EmissionsInTco2e / EmployeeDemographicSum__r.EmployeeCount
   ```

2. **Emission_Per_kWh__c**
   ```
   TotScope1EmissionsInTco2e / TotEnergyConsumptionInKwh
   ```

**✅ Can be calculated in Lightning reports without custom fields!**

---

## Relationship Options

### Option 1: Account-Based (Existing)
- Both objects link to Account
- Join via Account in reports
- ✅ **Works immediately, no custom fields**

### Option 2: Custom Lookup (If Allowed)
- Add lookup on StnryAssetCrbnFtprnt → EmployeeDemographicSum
- ⚠️ **May not be allowed (managed package)**

### Option 3: Via Quarterly_KPI_Summary__c (Recommended)
- Use existing lookups (v3.1 + v3.2)
- Calculate intensity on Quarterly_KPI_Summary__c
- ✅ **No managed package restrictions**

---

## Extended Pros and Cons: Option B

### ✅ **PROS**

1. **Leverages NZC's Built-In Capabilities**
   - Automatic aggregation
   - Intensity calculations
   - Variance calculations
   - Supplemental emissions support

2. **Better Data Model Alignment**
   - CFR objects designed for reporting
   - Semantic correctness
   - Future-proof

3. **Quarterly Intensity Metrics in Lightning Reports**
   - Ad-hoc analysis without custom fields
   - Flexible formulas
   - Quarterly comparison

4. **Better Integration with NZC Reporting**
   - Use NZC's standard reports
   - Dashboard compatibility
   - Future enhancements

5. **Quarterly Variance Tracking**
   - QoQ variance
   - YoY variance
   - Benchmark comparison

---

### ❌ **CONS**

1. **Managed Package Restrictions**
   - May not be able to add Quarter fields
   - Upgrade compatibility concerns
   - Limited customization

2. **Complex Aggregation Logic**
   - Must aggregate multiple EUR records
   - May require Apex
   - Performance concerns

3. **Emission Calculation Complexity**
   - Must calculate emissions from consumption
   - Requires emission factors
   - May need NZC's calculation engine

4. **Scope3CrbnFtprnt Object Doesn't Exist**
   - Cannot create Scope 3 CFR records
   - Must aggregate to other objects

5. **Implementation Effort**
   - +20-25 hours vs. +12-15 hours for Option A
   - More complex implementation

---

## Recommended Approach: Hybrid Solution

### ✅ **Create Quarterly CFR Records + Link to Quarterly_KPI_Summary__c**

**Architecture:**
```
Energy Use Record → Aggregate → Quarterly CFR Record → Link to Quarterly_KPI_Summary__c
```

**Benefits:**
- ✅ CFR records for intensity metrics (Lightning reports)
- ✅ KPI integration (Quarterly_KPI_Summary__c formulas)
- ✅ Maximum flexibility
- ✅ Best of both worlds

**Effort:** +20-25 hours (Option B) + existing v3.2 enhancements

---

## Comparison Matrix

| Aspect | Option A (Aggregate to KPIs) | Option B (Create CFR Records) |
|--------|------------------------------|------------------------------|
| **Effort** | +12-15 hours | +20-25 hours |
| **Intensity Metrics** | Formula fields on KPIs | Lightning report formulas |
| **Aggregation** | Manual (Flow/Apex) | Built-in (CFR) |
| **Variance Tracking** | Custom formulas | Built-in (CFR) |
| **Managed Package Risk** | Low (custom objects) | High (CFR objects) |
| **Reporting Flexibility** | Medium | High |
| **NZC Integration** | Low | High |

---

## Final Recommendation

### ✅ **Proceed with Option B** if:
- Quarterly CFR records required for other NZC processes
- Intensity metrics are critical
- Budget allows +20-25 hours
- Can add Quarter fields (test in sandbox first)

### ⚠️ **Use Option A** if:
- Budget constrained
- Cannot add Quarter fields
- Intensity metrics on KPIs sufficient

### ✅ **Hybrid Approach** (Recommended):
- Create quarterly CFR records
- Link to Quarterly_KPI_Summary__c
- Calculate intensity in both places
- Maximum flexibility

---

**Full Analysis:** See `Option_B_Intensity_Metrics_Validation.md`
