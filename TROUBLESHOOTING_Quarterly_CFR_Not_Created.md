# Troubleshooting: Quarterly StnryAssetCrbnFtprnt Not Created

## Issue

When Energy Use record `7LKWs000000pjfpOAA` (or any StnryAssetEnrgyUse) was created, the expected quarterly **StnryAssetCrbnFtprnt** (Carbon Footprint) record was **not** created based on the record's EndDate.

---

## Root Causes

### 1. **No Record-Triggered Flow** (Primary Cause)

`NZC_QuarterlyCarbonFootprintAutomation` is an **@InvocableMethod**—it only runs when **invoked by a Flow**. There is **no record-triggered flow** in the project that calls it when StnryAssetEnrgyUse records are created or updated.

**Fix:** Create a record-triggered flow (see "Fix #1" below).

---

### 2. **Missing Custom Fields on StnryAssetCrbnFtprnt**

The automation expects:
- `Quarter__c` (Picklist: Q1–Q4)
- `Is_Quarterly_Record__c` (Checkbox)

These custom fields were **not deployed** on `StnryAssetCrbnFtprnt`. Without them, `findOrCreateCarbonFootprint` fails when querying or inserting.

**Fix:** Deploy the new field metadata (see "Fix #2" below).

---

### 3. **Field Mismatches in Apex** (Fixed)

The original `aggregateConsumption` logic used:
- `ConsumptionValue__c` – **does not exist** on StnryAssetEnrgyUse
- `Quarter__c` – **does not exist** on StnryAssetEnrgyUse

The Apex class has been updated to use:
- Date range filtering: `EndDate >= quarterStart AND EndDate <= quarterEnd`
- Correct consumption fields: `FinalEnergyConsumption`, `TotalFuelConsumptionInKwh`, `FuelConsumptionInKwh`, `FuelConsumption`

---

## Fixes

### Fix #1: Create Record-Triggered Flow (Required)

1. **Setup** → **Flows** → **New Flow** → **Record-Triggered Flow**
2. **Object:** StnryAssetEnrgyUse
3. **Trigger:** After a record is created or updated
4. **Entry conditions:**
   - `EndDate` is not null
   - Optionally: `StnryAssetEnvrSrcId` is not null
5. **Action:** Add element → **Action** → **Apex**
6. **Apex class:** `NZC_QuarterlyCarbonFootprintAutomation`
7. **Apex method:** `processEnergyUseRecords`
8. **Input:** Map `Energy Use Record` → `{!$Record}`
9. **Activate** the flow

Name suggestion: `Create_Quarterly_CFR_From_StnryAssetEnrgyUse`

---

### Fix #2: Deploy Custom Fields on StnryAssetCrbnFtprnt

Deploy the new fields:

```
force-app/main/default/objects/StnryAssetCrbnFtprnt/fields/Quarter__c.field-meta.xml
force-app/main/default/objects/StnryAssetCrbnFtprnt/fields/Is_Quarterly_Record__c.field-meta.xml
```

Via CLI:

```bash
sf project deploy start --source-dir force-app/main/default/objects/StnryAssetCrbnFtprnt
```

---

### Fix #3: Deploy Updated Apex (Already Done in Codebase)

Deploy the updated `NZC_QuarterlyCarbonFootprintAutomation.cls`:

```bash
sf project deploy start --source-dir force-app/main/default/classes/NZC_QuarterlyCarbonFootprintAutomation.cls
```

---

## Verification After Fixes

1. **Verify record 7LKWs000000pjfpOAA:**
   - Ensure it has `EndDate` and `StnryAssetEnvrSrcId` populated
2. **Manually trigger:** Edit and save the record (or create a new test record)
3. **Expected:** A corresponding StnryAssetCrbnFtprnt record is created with:
   - Same `StnryAssetEnvrSrcId`
   - `Quarter__c` = quarter derived from EndDate (e.g., Q1 if Jan–Mar)
   - `ReportingYear` = year of EndDate
   - `Is_Quarterly_Record__c` = true

---

## Deployment Order

1. Deploy StnryAssetCrbnFtprnt custom fields (Quarter__c, Is_Quarterly_Record__c)
2. Deploy NZC_QuarterlyCarbonFootprintAutomation.cls
3. Create and activate the record-triggered flow in Setup
