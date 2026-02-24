# Import Management Solution: Comparison Report

## ImportManagementSolution-main vs force-app/main/default

**Date:** February 2026  
**Purpose:** Identify XML/metadata files from ImportManagementSolution-main that need to be copied to force-app for complete deployment

---

## Summary: Files to Copy

| Category | Count | Status in force-app |
|----------|-------|---------------------|
| **Custom Metadata** | 12 | ❌ Missing |
| **Layouts** | 7 | ❌ Missing |
| **Tabs** | 1 | ❌ Missing |
| **ListViews** | 1 | ⚠️ May be in object |

---

## 1. Custom Metadata (12 files) — **MISSING**

The Import Management solution requires custom metadata records for configuration. **None exist** in force-app.

**Source:** `ImportManagementSolution-main/base/customMetadata/`

| File to Copy | Destination | Purpose |
|--------------|-------------|---------|
| `ConsumptionMapping.AirMappingExample.md` | `force-app/main/default/customMetadata/` | Air travel field mapping example |
| `ConsumptionSetting.AirTravelExample.md` | `force-app/main/default/customMetadata/` | Air travel consumption settings |
| `ConsumptionSetting.FreightHaulingExample.md` | `force-app/main/default/customMetadata/` | Freight hauling settings |
| `ConsumptionSetting.GroundTravelExample.md` | `force-app/main/default/customMetadata/` | Ground travel settings |
| `ConsumptionSetting.HotelStayExample.md` | `force-app/main/default/customMetadata/` | Hotel stay settings |
| `ConsumptionSetting.RentalCarExample.md` | `force-app/main/default/customMetadata/` | Rental car settings |
| `ConsumptionSetting.StationaryEnergyUseExample.md` | `force-app/main/default/customMetadata/` | Stationary energy settings |
| `ConsumptionSetting.VehicleEnergyUseExample.md` | `force-app/main/default/customMetadata/` | Vehicle energy settings |
| `ConsumptionUnitConversion.vehicleFuelExample.md` | `force-app/main/default/customMetadata/` | Unit conversion for vehicle fuel |
| `UnitConversionValue.km_to_mile_example.md` | `force-app/main/default/customMetadata/` | km to mile conversion |
| `UnitConversionValue.lt_to_gal_example.md` | `force-app/main/default/customMetadata/` | liters to gallons conversion |

**Note:** Custom metadata records are required for the Import Record Service to map fields and convert units. Without these, the import may fail or not process correctly.

---

## 2. Layouts (7 files) — **MISSING**

**Source:** `ImportManagementSolution-main/base/layouts/`

| File to Copy | Destination | Purpose |
|--------------|-------------|---------|
| `ConsumptionGeneralMapping__mdt-ConsumptionGeneralMapping Layout.layout` | `force-app/main/default/layouts/` | CMT layout |
| `ConsumptionMapping__mdt-Consumption Mapping Layout.layout` | `force-app/main/default/layouts/` | CMT layout |
| `ConsumptionSetting__mdt-Consumption Setting Layout.layout` | `force-app/main/default/layouts/` | CMT layout |
| `ConsumptionUnitConversion__mdt-Consumption Unit Conversion Layout.layout` | `force-app/main/default/layouts/` | CMT layout |
| `ImportRecord__c-Import Record Layout.layout` | `force-app/main/default/layouts/` | Import Record object layout |
| `UnitConversionValue__mdt-Unit Conversion Value Layout.layout` | `force-app/main/default/layouts/` | CMT layout |
| `UnitConversionValue__mdt-UnitConversionValue Layout.layout` | `force-app/main/default/layouts/` | CMT layout (alternate) |

**Note:** Layouts control field placement on record pages. Without them, users rely on default layouts.

---

## 3. Tabs (1 file) — **MISSING**

**Source:** `ImportManagementSolution-main/base/tabs/`

| File to Copy | Destination | Purpose |
|--------------|-------------|---------|
| `ImportRecord__c.tab` | `force-app/main/default/tabs/` | Adds Import Record tab to app navigation |

**SFDX format:** Create `force-app/main/default/tabs/ImportRecord__c.tab-meta.xml` with content:
```xml
<?xml version="1.0" encoding="UTF-8"?>
<CustomTab xmlns="http://soap.sforce.com/2006/04/metadata">
    <customObject>true</customObject>
    <motif>Custom21: Computer</motif>
</CustomTab>
```

---

## 4. ListViews — **VERIFY**

**ImportManagementSolution has:** `ImportRecord__c.All`

List views are typically stored in the object metadata. Check if `ImportRecord__c.object-meta.xml` in force-app includes the `listViews` element. If not, it may need to be added or the object metadata retrieved from ImportManagementSolution.

---

## 5. Objects (MDAPI vs Source format) — **DIFFERENT FORMAT**

ImportManagementSolution uses MDAPI format (`.object`), force-app uses source format (`.object-meta.xml`).

| Object | ImportManagementSolution | force-app | Notes |
|--------|--------------------------|-----------|-------|
| ImportRecord__c | `.object` | `.object-meta.xml` ✅ | Different format, may have different content |
| ConsumptionSetting__mdt | `.object` | `.object` ✅ | Exists |
| ConsumptionMapping__mdt | `.object` | `.object` ✅ | Exists |
| ConsumptionUnitConversion__mdt | `.object` | `.object` ✅ | Exists |
| ConsumptionGeneralMapping__mdt | `.object` | `.object` ✅ | Exists |
| UnitConversionValue__mdt | `.object` | `.object` ✅ | Exists |
| NZCMasterSettings__c | `.object` | `.object` ✅ | Exists |

---

## 6. Already Present in force-app ✅

| Component | force-app Path |
|-----------|----------------|
| Apex Classes | `classes/` |
| Apex Trigger | `triggers/` |
| LWC (nzc_ImportRecordBatchStart) | `lwc/` |
| FlexiPage | `flexipages/` |
| Permission Set | `permissionsets/` |
| Custom Labels | `labels/CustomLabels.labels` |
| Object fields (Energy Use, ImportRecord, etc.) | `objects/` |
| ImportRecord__c object | `objects/ImportRecord__c/` |

---

## Copy Commands (Quick Reference)

```bash
# From project root
cd /Users/ychun/Arrow

# 1. Copy Custom Metadata (REQUIRED for import to work)
cp -r ImportManagementSolution-main/base/customMetadata/* force-app/main/default/customMetadata/

# 2. Copy Layouts
cp ImportManagementSolution-main/base/layouts/*.layout force-app/main/default/layouts/

# 3. Copy Tab (convert to SFDX format)
mkdir -p force-app/main/default/tabs
# Create ImportRecord__c.tab-meta.xml manually with CustomTab content
```

---

## Deployment Order

1. **Custom Metadata Types** (objects) — already in force-app
2. **Custom Metadata Records** — copy then deploy
3. **Layouts** — copy then deploy
4. **Tab** — create then deploy
5. **Permission Set** — deploy last (references all fields)

---

## Critical vs Optional

| Priority | Component | Impact if Missing |
|----------|-----------|-------------------|
| **Critical** | Custom Metadata records | Import will fail - no ConsumptionSetting, no mappings, no unit conversion |
| **High** | ImportRecord__c Layout | Poor UX but object works |
| **Medium** | Tab | Users must use app menu/search to find Import Record |
| **Low** | CMT Layouts | Admin config less convenient |
