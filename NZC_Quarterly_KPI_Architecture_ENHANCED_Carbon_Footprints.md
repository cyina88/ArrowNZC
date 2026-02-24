# Net Zero Cloud Quarterly KPI Architecture - ENHANCED
## Incorporating Additional Carbon Footprint Objects

**Document Version:** 3.2 (Enhanced with Additional Carbon Footprint Objects)  
**Date:** February 11, 2026  
**Update:** Incorporates StnryAssetCrbnFtprntItm, VehicleAssetCrbnFtprnt, and Scope3 data

---

## Executive Summary

### Key Update

This version incorporates **additional carbon footprint objects** that provide more granular emission data:

1. **StnryAssetCrbnFtprntItm** (Stationary Asset Carbon Footprint Item)
   - Child of StnryAssetCrbnFtprnt
   - Provides item-level emission details
   - Links to StnryAssetCrbnFtprnt via `ParentCarbonFootprintId`

2. **VehicleAssetCrbnFtprnt** (Vehicle Asset Carbon Footprint)
   - **Direct relationship** to AnnualEmssnInventory via `AnnualEmssnInventoryId`
   - Provides vehicle-specific Scope 1, 2, and 3 emissions
   - Contains detailed Scope 3 breakdowns

3. **Scope3CrbnFtprnt** (Scope 3 Carbon Footprint)
   - **Note:** Object not found in metadata, but Scope 3 data exists in:
     - VehicleAssetCrbnFtprnt (has Scope 3 fields)
     - StnryAssetCrbnFtprnt (has Scope 3 fields)
     - AnnualEmssnInventory (has Scope 3 totals)

---

## Carbon Footprint Object Relationships

### Relationship Hierarchy

```
AnnualEmssnInventory (Annual Emissions Inventory)
├── AccountNameId → Account (Platform)
│
├── VehicleAssetCrbnFtprnt (Vehicle Asset Carbon Footprint)
│   ├── AnnualEmssnInventoryId → AnnualEmssnInventory ⭐ DIRECT LINK
│   ├── TotScope1EmissionsInTco2e
│   ├── TotScope2LocBasedEmissions
│   ├── TotScope2MktBasedEmissions
│   ├── TotalScp3DnstrmEmissions
│   ├── TotalScp3UpstrmEmissions
│   └── [Detailed Scope 3 breakdowns]
│
└── StnryAssetCrbnFtprnt (Stationary Asset Carbon Footprint)
    ├── AccountNameId → Account (Platform)
    ├── TotScope1EmissionsInTco2e
    ├── TotScope2LocBasedEmissions
    ├── TotScope2MktBasedEmissions
    ├── TotalScp3DnstrmEmissions
    ├── TotalScp3UpstrmEmissions
    └── StnryAssetCrbnFtprntItm (Stationary Asset Carbon Footprint Item)
        ├── ParentCarbonFootprintId → StnryAssetCrbnFtprnt ⭐ CHILD RELATIONSHIP
        ├── TotalEnergyConsumptionInKwh
        ├── TotalEmissionsInTco2e
        └── [Item-level details]
```

### Key Relationships

| Object | Relationship Type | Related Object | Field Name |
|--------|------------------|----------------|------------|
| **VehicleAssetCrbnFtprnt** | Lookup | AnnualEmssnInventory | AnnualEmssnInventoryId |
| **StnryAssetCrbnFtprntItm** | Lookup | StnryAssetCrbnFtprnt | ParentCarbonFootprintId |
| **StnryAssetCrbnFtprnt** | Lookup | Account | AccountNameId |
| **AnnualEmssnInventory** | Lookup | Account | AccountNameId |

---

## Enhanced Quarterly_KPI_Summary__c Object

### NEW: Additional Carbon Footprint Lookup Fields

| Field API Name | Type | Required | Purpose | Source Object |
|----------------|------|----------|---------|---------------|
| **Related_StnryAssetCrbnFtprnt__c** | Lookup(StnryAssetCrbnFtprnt) | No | Links to stationary asset footprint | StnryAssetCrbnFtprnt |
| **Related_StnryAssetCrbnFtprntItm__c** | Lookup(StnryAssetCrbnFtprntItm) | No | Links to stationary asset item | StnryAssetCrbnFtprntItm |
| **Related_VehicleAssetCrbnFtprnt__c** | Lookup(VehicleAssetCrbnFtprnt) | No | Links to vehicle footprint | VehicleAssetCrbnFtprnt |
| **Related_AnnualEmssnInventory__c** | Lookup(AnnualEmssnInventory) | No | Links to annual inventory | AnnualEmssnInventory |

**Note:** These are in addition to the 9 NZC object lookups added in v3.1.

**Total Lookup Fields:** 13 (9 from v3.1 + 4 carbon footprint objects)

---

## Enhanced Environmental KPI Mapping

### Updated KPI Source Mapping

| KPI Field | Primary Source | Secondary Sources | Formula Field Option |
|-----------|---------------|-------------------|---------------------|
| **KPI_Env_01_Total_Scope1_Emissions_tCO2e__c** | AnnualEmssnInventory | VehicleAssetCrbnFtprnt, StnryAssetCrbnFtprnt | ✅ `Related_AnnualEmssnInventory__r.TotalScope1Emissions` OR `Related_VehicleAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e` |
| **KPI_Env_02_Total_Scope2_Emissions_tCO2e__c** | AnnualEmssnInventory | VehicleAssetCrbnFtprnt, StnryAssetCrbnFtprnt | ✅ `Related_AnnualEmssnInventory__r.TotalScope2Emissions` OR `Related_VehicleAssetCrbnFtprnt__r.TotScope2LocBasedEmissions` |
| **KPI_Env_03_Total_Scope3_Emissions_tCO2e__c** | AnnualEmssnInventory | VehicleAssetCrbnFtprnt, StnryAssetCrbnFtprnt | ✅ `Related_AnnualEmssnInventory__r.TotalScope3Emissions` OR `Related_VehicleAssetCrbnFtprnt__r.TotalScp3DnstrmEmissions + TotalScp3UpstrmEmissions` |
| **KPI_Env_04_Total_Energy_Consumption_kWh__c** | StnryAssetCrbnFtprnt | StnryAssetCrbnFtprntItm | ✅ `Related_StnryAssetCrbnFtprnt__r.TotEnergyConsumptionInKwh` OR SUM of `Related_StnryAssetCrbnFtprntItm__r.TotalEnergyConsumptionInKwh` |
| **KPI_Env_05_Renewable_Energy_Percentage__c** | StnryAssetCrbnFtprnt | (Calculate from items) | ⚠️ Requires calculation from multiple sources |
| **KPI_Env_06_Waste_Generated_Tonnes__c** | Manual Entry | (Not in carbon footprint objects) | ❌ No NZC source |
| **KPI_Env_07_Waste_Recycled_Percentage__c** | Manual Entry | (Not in carbon footprint objects) | ❌ No NZC source |
| **KPI_Env_08_Water_Consumption_Litres__c** | Manual Entry | (Not in carbon footprint objects) | ❌ No NZC source |
| **KPI_Env_09_Carbon_Offset_Purchased_tCO2e__c** | Manual Entry | (Not in carbon footprint objects) | ❌ No NZC source |
| **KPI_Env_10_Green_Building_Certifications__c** | Manual Entry | (Not in carbon footprint objects) | ❌ No NZC source |

---

## NEW: Enhanced Formula Fields

### Carbon Footprint Source Data Formula Fields

| Formula Field API Name | Formula | Purpose |
|------------------------|---------|---------|
| **Source_Scope1_Emissions__c** | `IF(ISBLANK(Related_AnnualEmssnInventory__c), IF(ISBLANK(Related_VehicleAssetCrbnFtprnt__c), Related_StnryAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e, Related_VehicleAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e), Related_AnnualEmssnInventory__r.TotalScope1Emissions)` | Pulls Scope 1 from best available source |
| **Source_Scope2_Emissions__c** | `IF(ISBLANK(Related_AnnualEmssnInventory__c), IF(ISBLANK(Related_VehicleAssetCrbnFtprnt__c), Related_StnryAssetCrbnFtprnt__r.TotScope2LocBasedEmissions, Related_VehicleAssetCrbnFtprnt__r.TotScope2LocBasedEmissions), Related_AnnualEmssnInventory__r.TotalScope2Emissions)` | Pulls Scope 2 from best available source |
| **Source_Scope3_Emissions__c** | `IF(ISBLANK(Related_AnnualEmssnInventory__c), IF(ISBLANK(Related_VehicleAssetCrbnFtprnt__c), Related_StnryAssetCrbnFtprnt__r.TotalScp3DnstrmEmissions + Related_StnryAssetCrbnFtprnt__r.TotalScp3UpstrmEmissions, Related_VehicleAssetCrbnFtprnt__r.TotalScp3DnstrmEmissions + Related_VehicleAssetCrbnFtprnt__r.TotalScp3UpstrmEmissions), Related_AnnualEmssnInventory__r.TotalScope3Emissions)` | Pulls Scope 3 from best available source |
| **Source_Energy_Consumption__c** | `IF(ISBLANK(Related_StnryAssetCrbnFtprnt__c), Related_StnryAssetCrbnFtprntItm__r.TotalEnergyConsumptionInKwh, Related_StnryAssetCrbnFtprnt__r.TotEnergyConsumptionInKwh)` | Pulls energy consumption from best available source |

**Note:** These formulas prioritize AnnualEmssnInventory (most comprehensive), then VehicleAssetCrbnFtprnt, then StnryAssetCrbnFtprnt.

---

## Updated Data Model

### Quarterly_KPI_Summary__c Object Structure (Enhanced)

```
Quarterly_KPI_Summary__c (Custom Object)
├── Core Fields (3)
│   ├── Name (AutoNumber)
│   ├── Quarterly_Reporting_Period__c (Master-Detail)
│   └── Account__c (Lookup: Account)
│
├── NZC Object Lookups - Social/Governance (9) [from v3.1]
│   ├── Related_EmployeeDemographicSum__c
│   ├── Related_DivrsEquityInclSum__c
│   ├── Related_EmploymentCompensationSummary__c
│   ├── Related_OrgIncidentSummary__c
│   ├── Related_EmployeeDevelopmentSum__c
│   ├── Related_OrgPaymentPracSummary__c
│   ├── Related_TaxDisclosureSummary__c
│   ├── Related_SocialContributionSum__c
│   └── Related_EconomicPerformanceSum__c
│
├── NZC Object Lookups - Carbon Footprints (4) [NEW]
│   ├── Related_StnryAssetCrbnFtprnt__c
│   ├── Related_StnryAssetCrbnFtprntItm__c
│   ├── Related_VehicleAssetCrbnFtprnt__c
│   └── Related_AnnualEmssnInventory__c
│
├── KPI Fields (60) - Unchanged
│   ├── HR KPIs (10)
│   ├── Finance KPIs (10)
│   ├── InfoSec KPIs (10)
│   ├── Investment KPIs (10)
│   ├── Environmental KPIs (10)
│   └── Governance KPIs (10)
│
├── Intensity Metrics (2 Formula Fields) - Unchanged
│   ├── Emissions_Intensity_Per_Revenue__c
│   └── Energy_Intensity_Per_Employee__c
│
├── Source Data Formula Fields - Social/Governance (5+) [from v3.1]
│   ├── Source_HR_Headcount__c
│   ├── Source_Training_Hours__c
│   ├── Source_Incident_Count__c
│   ├── Source_Tax_Paid__c
│   └── Source_Donations__c
│
└── Source Data Formula Fields - Carbon Footprints (4) [NEW]
    ├── Source_Scope1_Emissions__c
    ├── Source_Scope2_Emissions__c
    ├── Source_Scope3_Emissions__c
    └── Source_Energy_Consumption__c
```

**Total Fields:** 87+ (3 core + 13 lookups + 60 KPIs + 2 intensity + 9+ source formulas)

---

## Data Entry Process (Updated)

### Step 1: Link to Carbon Footprint Source Records (NEW)

**For each Quarterly_KPI_Summary__c record:**

1. **Link Annual Emissions Inventory (Primary Source):**
   - Find AnnualEmssnInventory record for the year/platform
   - Set Related_AnnualEmssnInventory__c lookup
   - **This provides comprehensive Scope 1, 2, 3 totals**

2. **Link Vehicle Asset Carbon Footprint (If Applicable):**
   - Find VehicleAssetCrbnFtprnt records linked to AnnualEmssnInventory
   - Set Related_VehicleAssetCrbnFtprnt__c lookup
   - **Provides vehicle-specific emissions breakdown**

3. **Link Stationary Asset Carbon Footprint (If Applicable):**
   - Find StnryAssetCrbnFtprnt record for the year/platform
   - Set Related_StnryAssetCrbnFtprnt__c lookup
   - **Provides building/facility emissions**

4. **Link Stationary Asset Carbon Footprint Item (If Granular Data Needed):**
   - Find StnryAssetCrbnFtprntItm records (children of StnryAssetCrbnFtprnt)
   - Set Related_StnryAssetCrbnFtprntItm__c lookup (may need multiple records)
   - **Provides item-level energy consumption details**

### Step 2: Review Auto-Populated Values (Enhanced)

**Formula fields automatically show source values from multiple sources:**

- **Source_Scope1_Emissions__c** shows value from AnnualEmssnInventory (preferred) or VehicleAssetCrbnFtprnt or StnryAssetCrbnFtprnt
- **Source_Scope2_Emissions__c** shows value from best available source
- **Source_Scope3_Emissions__c** shows value from best available source (may sum Dnstrm + Upstrm)
- **Source_Energy_Consumption__c** shows value from StnryAssetCrbnFtprnt or StnryAssetCrbnFtprntItm

**User Decision:**
- Use source value → Copy to manual KPI field
- Override source value → Enter different value in manual KPI field
- No source available → Enter value manually

### Step 3: Enter Manual KPI Values (Unchanged)

**Enter remaining KPIs manually:**
- KPIs without NZC sources (Waste, Water, Carbon Offsets, etc.)
- KPIs where source value needs adjustment
- KPIs where NZC record doesn't exist for the quarter

---

## Enhanced Reporting

### Updated Report Type

**Report Type: Quarterly KPI Summary with All Carbon Footprint Sources**

```
Primary Object: Quarterly_KPI_Summary__c
Related Objects:
- Account
- Quarterly_Reporting_Period__c
- AnnualEmssnInventory (via Related_AnnualEmssnInventory__c)
- VehicleAssetCrbnFtprnt (via Related_VehicleAssetCrbnFtprnt__c)
- StnryAssetCrbnFtprnt (via Related_StnryAssetCrbnFtprnt__c)
- StnryAssetCrbnFtprntItm (via Related_StnryAssetCrbnFtprntItm__c)
- [Plus all 9 social/governance objects from v3.1]
```

**Report Columns:**
- Period, Account, Platform
- KPI_Env_01_Total_Scope1_Emissions_tCO2e__c (Manual Entry)
- Source_Scope1_Emissions__c (From NZC - Auto)
- Variance = KPI - Source (Formula)
- Related_AnnualEmssnInventory__r.TotalScope1Emissions (Direct from AnnualEmssnInventory)
- Related_VehicleAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e (Direct from Vehicle)
- Related_StnryAssetCrbnFtprnt__r.TotScope1EmissionsInTco2e (Direct from Stationary)
- [Repeat for Scope 2, Scope 3, Energy]

**Benefits:**
- ✅ See manual entry vs. NZC source side-by-side
- ✅ Compare values across multiple carbon footprint objects
- ✅ Identify discrepancies between sources
- ✅ Audit trail to all source records
- ✅ Single report shows all data

---

## Implementation Impact

### Additional Customization Required

| Component | Count | Effort | Notes |
|-----------|-------|--------|-------|
| **Lookup Fields** | 4 fields | +2 hours | Add 4 carbon footprint lookup fields |
| **Formula Fields** | 4 fields | +3 hours | Add source data formula fields for emissions |
| **Page Layout Updates** | 1 layout | +0.5 hours | Add lookup fields to layout |
| **Report Type Updates** | 1 report type | +1 hour | Add carbon footprint objects to report type |
| **Documentation** | - | +1 hour | Update user guides with carbon footprint linking |
| **Testing** | - | +2 hours | Test lookup relationships and formulas |
| **TOTAL** | - | **+9.5 hours** | Adds ~$1,425-$1,900 to project |

**Combined with v3.1 Enhancement:**
- v3.1 Enhancement: +15 hours
- Carbon Footprint Enhancement: +9.5 hours
- **Total Enhancement:** +24.5 hours (~$3,675-$4,900)

---

## Benefits of Enhanced Carbon Footprint Integration

### ✅ Benefit #1: Comprehensive Emission Source Coverage

**Before:**
- Only StnryAssetCrbnFtprnt and AnnualEmssnInventory considered
- Missing vehicle emissions
- Missing item-level details

**After:**
- ✅ AnnualEmssnInventory (comprehensive totals)
- ✅ VehicleAssetCrbnFtprnt (vehicle-specific emissions)
- ✅ StnryAssetCrbnFtprnt (stationary asset emissions)
- ✅ StnryAssetCrbnFtprntItm (item-level energy consumption)

---

### ✅ Benefit #2: Better Data Granularity

**Before:**
- Only aggregate totals available
- Cannot drill down to specific sources

**After:**
- ✅ Can link to specific vehicle footprints
- ✅ Can link to specific stationary asset items
- ✅ Better traceability to emission sources

---

### ✅ Benefit #3: Multiple Source Validation

**Before:**
- Single source (AnnualEmssnInventory or StnryAssetCrbnFtprnt)
- No way to cross-validate

**After:**
- ✅ Can compare AnnualEmssnInventory totals vs. VehicleAssetCrbnFtprnt + StnryAssetCrbnFtprnt
- ✅ Can validate that sum of parts equals whole
- ✅ Better data quality checks

---

### ✅ Benefit #4: Vehicle Emissions Tracking

**Before:**
- Vehicle emissions not explicitly tracked
- Mixed into stationary asset totals

**After:**
- ✅ Separate tracking of vehicle emissions
- ✅ Vehicle-specific Scope 1, 2, 3 breakdowns
- ✅ Better reporting for fleet management

---

## Limitations

### ⚠️ Limitation #1: Scope3CrbnFtprnt Object Not Found

**Reality:**
- Scope3CrbnFtprnt object does not exist in NZC metadata
- Scope 3 data exists within:
  - VehicleAssetCrbnFtprnt (has Scope 3 fields)
  - StnryAssetCrbnFtprnt (has Scope 3 fields)
  - AnnualEmssnInventory (has Scope 3 totals)

**Impact:**
- Cannot create direct lookup to Scope3CrbnFtprnt
- Must aggregate Scope 3 from multiple sources
- Formula fields must sum Dnstrm + Upstrm emissions

**Workaround:**
- Use Related_VehicleAssetCrbnFtprnt__c or Related_StnryAssetCrbnFtprnt__c
- Sum TotalScp3DnstrmEmissions + TotalScp3UpstrmEmissions
- Or use Related_AnnualEmssnInventory__r.TotalScope3Emissions (preferred)

---

### ⚠️ Limitation #2: Multiple Records Per Object

**Reality:**
- VehicleAssetCrbnFtprnt: May have multiple records per platform/year
- StnryAssetCrbnFtprntItm: Multiple items per StnryAssetCrbnFtprnt

**Impact:**
- Lookup fields can only link to **one record**
- Must aggregate multiple records manually or via reports
- May need to create summary records first

**Workaround Options:**
1. **Link to primary/representative record** (simplest)
2. **Use reports to aggregate** multiple records (more complex)
3. **Create summary records** in NZC first (most accurate)

---

### ⚠️ Limitation #3: Annual vs. Quarterly Data

**Reality:**
- All carbon footprint objects contain **annual data**
- Quarterly_KPI_Summary__c needs **quarterly values**
- Still requires **manual proration**

**Impact:**
- Formula fields show annual totals, not quarterly
- Users must still prorate annual totals to quarters
- No automation of quarterly breakdown

**Workaround:**
- Formula fields show annual source values
- Users manually calculate quarterly portion
- Or create quarterly carbon footprint records in NZC first (if supported)

---

## Updated Customization Inventory

### Custom Objects: 2 (Unchanged)

1. Quarterly_Reporting_Period__c (unchanged)
2. Quarterly_KPI_Summary__c (enhanced with 13 lookup fields)

### Custom Fields on Custom Objects: 87+ (Up from 79+)

- Core fields: 3 (unchanged)
- NZC Lookup fields - Social/Governance: 9 (from v3.1)
- NZC Lookup fields - Carbon Footprints: 4 (NEW)
- KPI fields: 60 (unchanged)
- Intensity metrics: 2 (unchanged)
- Source formula fields - Social/Governance: 5+ (from v3.1)
- Source formula fields - Carbon Footprints: 4 (NEW)

### Custom Fields on Standard Objects: 3 (Unchanged)

- StnryAssetCrbnFtprnt: Is_Estimated__c (1 field)
- AnnualEmssnInventory: Is_Estimated__c (1 field)
- EmployeeDevelopmentSum: Is_Estimated__c (1 field)

**Note:** No additional fields needed on VehicleAssetCrbnFtprnt or StnryAssetCrbnFtprntItm - using existing NZC fields via lookups.

### Implementation Effort: +9.5 hours

**Total Build Hours:** 204.5 hours (180 base + 15 v3.1 + 9.5 carbon footprints)

---

## Recommendation

### ✅ **ADOPT** Carbon Footprint Enhancement (Optional Enhancement)

**Recommendation:** Add carbon footprint Lookup fields and formula fields as an **optional enhancement** (+9.5 hours).

**Benefits:**
- ✅ Comprehensive emission source coverage
- ✅ Better data granularity
- ✅ Multiple source validation
- ✅ Vehicle emissions tracking

**Considerations:**
- ⚠️ Still requires manual proration (annual → quarterly)
- ⚠️ Multiple records per object may require aggregation
- ⚠️ Scope3CrbnFtprnt object doesn't exist (use existing objects)

**Decision Framework:**
- ✅ **Add if:** You want comprehensive carbon footprint integration
- ✅ **Add if:** You have vehicle emissions to track
- ✅ **Add if:** You want better source traceability
- ⚠️ **Skip if:** Budget is tight and basic integration is sufficient
- ⚠️ **Skip if:** You only use AnnualEmssnInventory (no need for granular sources)

---

## Updated Architecture Summary

### Version Comparison

| Version | Description | Lookup Fields | Formula Fields | Build Hours |
|---------|-------------|---------------|----------------|-------------|
| **v3.0 Minimal** | Base architecture | 0 | 2 | 180h |
| **v3.1 Enhanced** | + Social/Governance NZC integration | 9 | 7+ | 195h |
| **v3.2 Enhanced** | + Carbon Footprint integration | 13 | 11+ | 204.5h |

### All Enhancements Combined

**Total Enhancement:** +24.5 hours (~$3,675-$4,900)

**Includes:**
- ✅ 9 Social/Governance NZC object lookups
- ✅ 4 Carbon Footprint object lookups
- ✅ 9+ Source data formula fields
- ✅ Enhanced reporting capabilities

---

## Next Steps

1. ✅ **Verify Scope3CrbnFtprnt object** - Confirm if it exists or if Scope 3 data is only in other objects
2. ✅ **Review VehicleAssetCrbnFtprnt fields** - Identify exact field names for formula fields
3. ✅ **Test Lookup relationships** in sandbox
4. ✅ **Create formula fields** for carbon footprint data pulls
5. ✅ **Update page layouts** to include carbon footprint lookup fields
6. ✅ **Update report types** to include carbon footprint objects
7. ✅ **Update user documentation** with carbon footprint linking process
8. ✅ **Test data entry workflow** with multiple carbon footprint sources

---

*This update enhances the architecture with comprehensive carbon footprint integration, providing better source traceability and data validation capabilities.*
