# Deployment Fix: ImportRecord__c Object and Energy Use Fields Not Deployed

## Issue
**Error:** `Variable does not exist: ImportRecord__c`  
**Error:** `No such column 'ImportRecord__c' on entity 'VehicleAssetEnrgyUse'`

**Root Cause:** 
1. The `ImportRecord__c` object hasn't been deployed yet ⚠️ **CRITICAL - MUST DEPLOY FIRST**
2. The `ImportRecord__c` lookup fields on Energy Use objects haven't been deployed yet

**Affected Classes:** Many Apex classes reference `ImportRecord__c`:
- `NZC_ImportRecordBatch`
- `NZC_ImportRecordManager`
- `NZC_ImportRecordService`
- `NZC_ImportRecordTrigger` (trigger)
- All test classes

---

## ✅ Solution: Deploy in Correct Order

### Step 1: Deploy ImportRecord__c Object FIRST

**File should be at:**
```
force-app/main/default/objects/ImportRecord__c/ImportRecord__c.object-meta.xml
```

**Deploy the object:**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
→ Verify in Object Manager
```

**Verify Deployment:**
1. Setup → Object Manager
2. Search for "Import Record"
3. Should appear in list
4. Click to verify fields are visible

### Step 2: Deploy Energy Use Object Fields

**These objects need `ImportRecord__c` lookup fields added:**
- `VehicleAssetEnrgyUse`
- `AirTravelEnrgyUse`
- `StnryAssetEnrgyUse`
- `RentalCarEnrgyUse`
- `FrgtHaulingEnrgyUse`
- `GroundTravelEnrgyUse`
- `HotelStayEnrgyUse`

**Files have been copied to:**
```
force-app/main/default/objects/{ObjectName}/{ObjectName}.object-meta.xml
```

**Deploy all Energy Use object fields:**
```
Right-click: force-app/main/default/objects/VehicleAssetEnrgyUse
→ SFDX: Deploy Source to Org
→ Repeat for each Energy Use object
```

**OR deploy all at once:**
```
Right-click: force-app/main/default/objects
→ SFDX: Deploy Source to Org
→ This will deploy all object field additions
```

### Step 3: Then Deploy Apex Classes

**After ImportRecord__c object AND Energy Use fields are deployed:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should now compile without errors ✅
```

---

## Why This Happens

**Error: "Variable does not exist: ImportRecord__c"**
- Apex test class tries to use `ImportRecord__c` type
- Object doesn't exist in org yet
- Solution: Deploy `ImportRecord__c` object first

**Error: "No such column 'ImportRecord__c' on entity 'VehicleAssetEnrgyUse'"**
- Test queries `VehicleAssetEnrgyUse` with `WHERE ImportRecord__c = ...`
- The `ImportRecord__c` lookup field doesn't exist on `VehicleAssetEnrgyUse` yet
- Solution: Deploy Energy Use object field definitions AFTER deploying `ImportRecord__c` object

---

## Complete Deployment Order

### Phase 0: Prerequisites
1. Custom Metadata Types
2. Custom Settings
3. Custom Labels

### Phase 1: Custom Objects (IN ORDER!)
1. **Quarterly_Reporting_Period__c** (parent)
2. **Quarterly_KPI_Summary__c** (child - depends on parent)
3. **ImportRecord__c** (independent) ⚠️ **MUST BE DEPLOYED FIRST**

### Phase 1.5: Add Fields to Existing NZC Objects
4. **Energy Use Objects** - Add `ImportRecord__c` lookup fields:
   - `VehicleAssetEnrgyUse`
   - `AirTravelEnrgyUse`
   - `StnryAssetEnrgyUse`
   - `RentalCarEnrgyUse`
   - `FrgtHaulingEnrgyUse`
   - `GroundTravelEnrgyUse`
   - `HotelStayEnrgyUse`
   
   ⚠️ **MUST BE DEPLOYED AFTER ImportRecord__c object**

### Phase 2: Apex Code (AFTER OBJECTS!)
4. Apex Classes
5. Apex Triggers

---

## Quick Fix

**⚠️ IMPORTANT: Deploy ImportRecord__c FIRST before any Apex classes!**

**1. Deploy ImportRecord__c object (MUST BE FIRST):**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
→ Verify in Object Manager ✅
```

**Verify Deployment:**
```
Setup → Object Manager → Search "Import Record"
→ Should appear in list
→ Click to verify fields are visible
```

**2. Deploy Energy Use object fields (AFTER ImportRecord__c):**
```
Right-click: force-app/main/default/objects/VehicleAssetEnrgyUse
→ SFDX: Deploy Source to Org
→ Repeat for other Energy Use objects OR deploy entire objects folder
```

**3. Then deploy Apex classes (AFTER objects are deployed):**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should compile without errors ✅
```

**⚠️ If you already deployed Apex classes, redeploy them after ImportRecord__c is deployed!**

---

## Verification

**After deploying ImportRecord__c:**

**Check in Object Manager:**
```
Setup → Object Manager → Search "Import Record"
→ Should appear
→ Click to verify fields
```

**Query in Developer Console:**
```apex
SELECT Id FROM ImportRecord__c LIMIT 1
```
- Should execute without error (may return 0 rows)

**After deploying Energy Use fields:**

**Check field exists on VehicleAssetEnrgyUse:**
```
Setup → Object Manager → Vehicle Asset Energy Use
→ Fields & Relationships
→ Should see "Import Record" field
```

**Query in Developer Console:**
```apex
SELECT Id, ImportRecord__c FROM VehicleAssetEnrgyUse LIMIT 1
```
- Should execute without error (may return 0 rows)

**Then deploy Apex classes:**
- Should compile without "Variable does not exist" or "No such column" errors

---

**Deploy ImportRecord__c object FIRST, then Energy Use fields, then Apex classes!** 🚀
