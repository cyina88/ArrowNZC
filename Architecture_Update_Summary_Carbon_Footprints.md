# Architecture Update Summary: Carbon Footprint Objects Integration
## Incorporating StnryAssetCrbnFtprntItm, VehicleAssetCrbnFtprnt, and Scope3 Data

**Date:** February 11, 2026  
**Update Version:** v3.1 → v3.2  
**Source:** User requirement + NZC Spring '26 sObject Field Metadata analysis

---

## What Changed

### ✅ Added: Carbon Footprint Lookup Fields (4 fields)

**New Lookup Fields on Quarterly_KPI_Summary__c:**

1. **Related_StnryAssetCrbnFtprnt__c** → Stationary Asset Carbon Footprint
   - Provides building/facility emissions
   - Scope 1, 2, 3 emissions
   - Energy consumption

2. **Related_StnryAssetCrbnFtprntItm__c** → Stationary Asset Carbon Footprint Item
   - Child of StnryAssetCrbnFtprnt
   - Item-level energy consumption details
   - Links via ParentCarbonFootprintId

3. **Related_VehicleAssetCrbnFtprnt__c** → Vehicle Asset Carbon Footprint
   - **Direct relationship** to AnnualEmssnInventory via AnnualEmssnInventoryId
   - Vehicle-specific Scope 1, 2, 3 emissions
   - Detailed Scope 3 breakdowns (Dnstrm, Upstrm, Employee Commute, Business Travel, etc.)

4. **Related_AnnualEmssnInventory__c** → Annual Emissions Inventory
   - Comprehensive emission totals
   - Primary source for Scope 1, 2, 3 totals

### ✅ Added: Carbon Footprint Source Formula Fields (4 fields)

**New Formula Fields to Pull from Carbon Footprint Objects:**

1. **Source_Scope1_Emissions__c** = Pulls from AnnualEmssnInventory (preferred) or VehicleAssetCrbnFtprnt or StnryAssetCrbnFtprnt
2. **Source_Scope2_Emissions__c** = Pulls from best available source
3. **Source_Scope3_Emissions__c** = Pulls from best available source (sums Dnstrm + Upstrm if needed)
4. **Source_Energy_Consumption__c** = Pulls from StnryAssetCrbnFtprnt or StnryAssetCrbnFtprntItm

---

## Key Findings from Metadata Analysis

### Object Relationships Discovered

| Object | Relationship | Related Object | Field Name |
|--------|-------------|----------------|------------|
| **VehicleAssetCrbnFtprnt** | Lookup | AnnualEmssnInventory | AnnualEmssnInventoryId ⭐ |
| **StnryAssetCrbnFtprntItm** | Lookup | StnryAssetCrbnFtprnt | ParentCarbonFootprintId |
| **StnryAssetCrbnFtprnt** | Lookup | Account | AccountNameId |
| **AnnualEmssnInventory** | Lookup | Account | AccountNameId |

### Scope3CrbnFtprnt Object Status

**Finding:** Scope3CrbnFtprnt object **does not exist** in NZC metadata.

**Scope 3 Data Location:**
- ✅ VehicleAssetCrbnFtprnt has Scope 3 fields:
  - TotalScp3DnstrmEmissions
  - TotalScp3UpstrmEmissions
  - Scp3EmssnDnstrmTrnspDstr
  - Scp3EmssnUpstrmTrnspDstr
  - Scp3EmssnEmpComut
  - Scp3EmssnBusTravl
  - Scp3UncategorizedEmssn
  - Scp3EmssnDnstrmLsdAst
  - Scp3EmssnFuelEnrgy

- ✅ StnryAssetCrbnFtprnt has Scope 3 fields:
  - TotalScp3DnstrmEmissions
  - TotalScp3UpstrmEmissions

- ✅ AnnualEmssnInventory has Scope 3 totals:
  - TotalScope3Emissions

**Recommendation:** Use Related_VehicleAssetCrbnFtprnt__c or Related_StnryAssetCrbnFtprnt__c for Scope 3 data, or use Related_AnnualEmssnInventory__r.TotalScope3Emissions (preferred for totals).

---

## Impact Summary

### Customization Changes

| Component | Before (v3.1) | After (v3.2) | Change |
|-----------|---------------|-------------|--------|
| **Custom Objects** | 2 | 2 | No change |
| **Custom Fields (Custom Objects)** | 79+ | 87+ | +8 fields |
| **Custom Fields (Standard Objects)** | 3 | 3 | No change |
| **Total Custom Fields** | 82+ | 90+ | +8 fields |
| **Implementation Hours** | 195h | 204.5h | +9.5 hours |

### Carbon Footprint Integration Coverage

| Carbon Footprint Object | Relationship Type | Use Case |
|------------------------|-------------------|----------|
| **AnnualEmssnInventory** | Lookup | Primary source for comprehensive totals |
| **VehicleAssetCrbnFtprnt** | Lookup | Vehicle-specific emissions, detailed Scope 3 |
| **StnryAssetCrbnFtprnt** | Lookup | Building/facility emissions |
| **StnryAssetCrbnFtprntItm** | Lookup | Item-level energy consumption details |

---

## Benefits

### ✅ Benefit #1: Comprehensive Emission Source Coverage
- AnnualEmssnInventory (comprehensive totals)
- VehicleAssetCrbnFtprnt (vehicle-specific emissions)
- StnryAssetCrbnFtprnt (stationary asset emissions)
- StnryAssetCrbnFtprntItm (item-level details)

### ✅ Benefit #2: Better Data Granularity
- Can link to specific vehicle footprints
- Can link to specific stationary asset items
- Better traceability to emission sources

### ✅ Benefit #3: Multiple Source Validation
- Can compare AnnualEmssnInventory totals vs. VehicleAssetCrbnFtprnt + StnryAssetCrbnFtprnt
- Can validate that sum of parts equals whole
- Better data quality checks

### ✅ Benefit #4: Vehicle Emissions Tracking
- Separate tracking of vehicle emissions
- Vehicle-specific Scope 1, 2, 3 breakdowns
- Better reporting for fleet management

---

## Limitations

### ⚠️ Limitation #1: Scope3CrbnFtprnt Object Not Found
- Scope3CrbnFtprnt object does not exist
- Scope 3 data exists in VehicleAssetCrbnFtprnt and StnryAssetCrbnFtprnt
- Must aggregate Scope 3 from multiple sources

### ⚠️ Limitation #2: Multiple Records Per Object
- VehicleAssetCrbnFtprnt: May have multiple records per platform/year
- StnryAssetCrbnFtprntItm: Multiple items per StnryAssetCrbnFtprnt
- Lookup fields can only link to one record
- Must aggregate multiple records manually or via reports

### ⚠️ Limitation #3: Annual vs. Quarterly Data
- All carbon footprint objects contain annual data
- Still requires manual proration to quarterly values
- Formula fields show annual totals, not quarterly

---

## Implementation Effort

### Additional Work Required (+9.5 hours)

| Task | Hours | Description |
|------|-------|-------------|
| Add Lookup Fields | 2h | Create 4 carbon footprint lookup fields |
| Add Formula Fields | 3h | Create 4 source data formula fields |
| Update Page Layout | 0.5h | Add lookup fields to layout |
| Update Report Type | 1h | Add carbon footprint objects to report type |
| Documentation | 1h | Update user guides with carbon footprint linking |
| Testing | 2h | Test lookup relationships and formulas |
| **TOTAL** | **9.5h** | **~$1,425-$1,900 additional cost** |

---

## Combined Enhancement Summary

### All Enhancements Combined (v3.0 → v3.2)

| Enhancement | Lookup Fields | Formula Fields | Hours | Cost |
|-------------|---------------|----------------|-------|------|
| **v3.1: Social/Governance NZC Integration** | 9 | 5+ | +15h | $2,250-$3,000 |
| **v3.2: Carbon Footprint Integration** | 4 | 4 | +9.5h | $1,425-$1,900 |
| **TOTAL** | **13** | **9+** | **+24.5h** | **$3,675-$4,900** |

---

## Recommendation

### ✅ **ADOPT** Carbon Footprint Enhancement (Optional Enhancement)

**Recommendation:** Add carbon footprint Lookup fields and formula fields as an **optional enhancement** (+9.5 hours).

**Add if:**
- ✅ You want comprehensive carbon footprint integration
- ✅ You have vehicle emissions to track
- ✅ You want better source traceability
- ✅ You want to validate data across multiple sources

**Skip if:**
- ⚠️ Budget is tight and basic integration is sufficient
- ⚠️ You only use AnnualEmssnInventory (no need for granular sources)
- ⚠️ You don't have vehicle emissions

---

## Updated Files

1. ✅ **NZC_Quarterly_KPI_Architecture_ENHANCED_Carbon_Footprints.md** (NEW)
   - Complete updated architecture with carbon footprint integration

2. ✅ **Complete_Customization_Inventory.md** (UPDATED)
   - Added carbon footprint lookup fields to inventory
   - Updated field counts

3. ✅ **NZC_Integration_Analysis.md** (UPDATED)
   - Updated environmental KPI mapping
   - Added carbon footprint object relationships

4. ✅ **Architecture_Update_Summary_Carbon_Footprints.md** (THIS FILE)
   - Summary of changes

---

## Next Steps

1. ✅ Verify exact field names for formula fields in VehicleAssetCrbnFtprnt
2. ✅ Confirm Scope3CrbnFtprnt object status (if it exists with different name)
3. ✅ Decide if enhancement should be included in base scope or as optional add-on
4. ✅ If included, update project plan to add +9.5 hours
5. ✅ Update user documentation with carbon footprint linking process
6. ✅ Test in sandbox before production deployment

---

*This update enhances the architecture with comprehensive carbon footprint integration, providing better source traceability and data validation capabilities.*
