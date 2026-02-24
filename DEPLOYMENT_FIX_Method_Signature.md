# Deployment Fix: Method Signature Mismatch

## Issue
**Error:** `Method does not exist or incorrect signature: void getConsumptionMapping(Id) from the type NZC_ConsumptionSettingsMTD`

**Root Cause:** The method `getConsumptionMapping` expects a `String` parameter, but it's being called with an `Id` type.

---

## ✅ Fixed

**File:** `force-app/main/default/classes/NZC_ImportRecordService.cls` (line 135)

**Before:**
```apex
NZC_ConsumptionSettingsMTD.getConsumptionMapping(setting.Id)
```

**After:**
```apex
NZC_ConsumptionSettingsMTD.getConsumptionMapping(String.valueOf(setting.Id))
```

---

## Remaining Issues

### 1. Custom Objects Not Deployed

**Errors:**
- `Variable does not exist: ImportRecord__c`
- `Invalid type: Quarterly_Reporting_Period__c`

**Solution:** Deploy Custom Objects BEFORE Apex classes:
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
→ SFDX: Deploy Source to Org
```

### 2. Custom Metadata Types Not Deployed

**Error:** `Invalid type: ConsumptionMapping__mdt`

**Solution:** Deploy Custom Metadata Types BEFORE Apex classes:
```
Right-click: force-app/main/default/objects (all __mdt.object files)
→ SFDX: Deploy Source to Org
```

---

## Complete Deployment Order

### Phase 0: Prerequisites (MUST BE FIRST!)

1. **Custom Metadata Types**
   ```
   Deploy all __mdt.object files
   ```

2. **Custom Settings**
   ```
   Deploy NZCMasterSettings__c.object
   ```

3. **Custom Labels**
   ```
   Deploy CustomLabels.labels
   ```

### Phase 1: Foundation

4. **Custom Objects**
   ```
   Deploy ImportRecord__c
   Deploy Quarterly_Reporting_Period__c
   ```

### Phase 2: Apex Code

5. **Apex Classes** (Now they can compile!)
   ```
   Deploy all classes
   ```

---

## Status

✅ **Fixed:** Method signature mismatch in `NZC_ImportRecordService.cls`

⚠️ **Action Required:** Deploy prerequisites and custom objects before Apex classes

---

*Deploy in the correct order to resolve all compilation errors!*
