# ⚠️ CRITICAL: Deployment Order - Fix Compilation Errors

## Current Errors Analysis

**Error:** `Invalid type: ConsumptionMapping__mdt`  
**Error:** `Variable does not exist: ImportRecord__c`  
**Error:** `Method does not exist: getConsumptionMapping(String)`

**Root Cause:** Apex classes are being compiled BEFORE prerequisites are deployed.

---

## ✅ SOLUTION: Deploy Prerequisites FIRST!

### ⚠️ **YOU MUST DEPLOY IN THIS EXACT ORDER:**

---

## Phase 0: Prerequisites (DEPLOY FIRST - NO EXCEPTIONS!)

### Step 0.1: Deploy Custom Metadata Types

**These MUST be deployed BEFORE any Apex classes!**

```
Right-click: force-app/main/default/objects
→ Select ALL files ending in __mdt.object:
   - ConsumptionSetting__mdt.object
   - ConsumptionMapping__mdt.object
   - ConsumptionGeneralMapping__mdt.object
   - ConsumptionUnitConversion__mdt.object
   - UnitConversionValue__mdt.object
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
→ Verify in Setup → Custom Metadata Types
```

**OR Deploy All at Once:**
```
Right-click: force-app/main/default/objects folder
→ SFDX: Deploy Source to Org
→ This deploys ALL object files including Custom Metadata Types
```

### Step 0.2: Deploy Custom Settings

```
Right-click: force-app/main/default/objects/NZCMasterSettings__c.object
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
→ Verify in Setup → Custom Settings
```

### Step 0.3: Deploy Custom Labels

```
Right-click: force-app/main/default/labels/CustomLabels.labels
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
→ Verify in Setup → Custom Labels
```

---

## Phase 1: Custom Objects (DEPLOY AFTER PREREQUISITES)

### Step 1.1: Deploy Quarterly_Reporting_Period__c

```
Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
→ Verify in Object Manager
```

### Step 1.2: Deploy Quarterly_KPI_Summary__c

```
Right-click: force-app/main/default/objects/Quarterly_KPI_Summary__c
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
→ Verify in Object Manager
```

### Step 1.3: Deploy ImportRecord__c

```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
→ Verify in Object Manager
```

---

## Phase 2: Apex Classes (DEPLOY AFTER PREREQUISITES & OBJECTS)

**⚠️ DO NOT DEPLOY APEX CLASSES UNTIL:**
- ✅ Custom Metadata Types are deployed
- ✅ Custom Settings are deployed
- ✅ Custom Labels are deployed
- ✅ Custom Objects are deployed

### Step 2.1: Deploy Apex Classes

```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should now compile without errors ✅
```

**If you still get errors:**
- Verify prerequisites are actually deployed (check Setup)
- Redeploy prerequisites
- Then redeploy Apex classes

---

## Why These Errors Occur

### Error: "Invalid type: ConsumptionMapping__mdt"

**Cause:** Custom Metadata Type not deployed yet  
**Fix:** Deploy Custom Metadata Types FIRST (Phase 0.1)

### Error: "Variable does not exist: ImportRecord__c"

**Cause:** Custom Object not deployed yet  
**Fix:** Deploy ImportRecord__c FIRST (Phase 1.3)

### Error: "Method does not exist: getConsumptionMapping(String)"

**Cause:** NZC_ConsumptionSettingsMTD class can't compile because ConsumptionMapping__mdt doesn't exist  
**Fix:** Deploy Custom Metadata Types FIRST, then Apex classes

---

## Quick Fix: Deploy Everything in Order

### Option A: Deploy Phase by Phase

**Phase 0: Prerequisites (5 minutes)**
```
1. Deploy all __mdt.object files
2. Deploy NZCMasterSettings__c.object
3. Deploy CustomLabels.labels
```

**Phase 1: Objects (5 minutes)**
```
1. Deploy Quarterly_Reporting_Period__c
2. Deploy Quarterly_KPI_Summary__c
3. Deploy ImportRecord__c
```

**Phase 2: Apex (5 minutes)**
```
1. Deploy classes
2. Deploy triggers
```

**Phase 3: UI (5 minutes)**
```
1. Deploy LWC
2. Deploy flexipages
```

### Option B: Deploy Entire Objects Folder First

**Deploy ALL objects at once:**
```
Right-click: force-app/main/default/objects (entire folder)
→ SFDX: Deploy Source to Org
→ This deploys:
   - Custom Metadata Types (5 files)
   - Custom Settings (1 file)
   - Custom Objects (3 objects)
→ Wait for ✅ Success
```

**Then deploy labels:**
```
Right-click: force-app/main/default/labels
→ SFDX: Deploy Source to Org
```

**Then deploy Apex:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should compile successfully ✅
```

---

## Verification After Each Phase

### After Phase 0 (Prerequisites):
- [ ] Setup → Custom Metadata Types → See 5 types
- [ ] Setup → Custom Settings → See NZCMasterSettings__c
- [ ] Setup → Custom Labels → See StagingBatchEmails

### After Phase 1 (Objects):
- [ ] Setup → Object Manager → See Quarterly_Reporting_Period__c
- [ ] Setup → Object Manager → See Quarterly_KPI_Summary__c
- [ ] Setup → Object Manager → See ImportRecord__c

### After Phase 2 (Apex):
- [ ] Setup → Apex Classes → No compilation errors
- [ ] All classes visible and active

---

## ⚠️ CRITICAL: Do NOT Skip Prerequisites!

**If you deploy Apex classes before prerequisites:**
- ❌ 270+ compilation errors
- ❌ Classes won't compile
- ❌ Deployment will fail

**If you deploy prerequisites first:**
- ✅ Apex classes compile successfully
- ✅ No errors
- ✅ Deployment succeeds

---

## Current Status

**Your Errors Indicate:**
- ⚠️ Custom Metadata Types NOT deployed yet
- ⚠️ Custom Objects NOT deployed yet
- ⚠️ Apex classes trying to compile before prerequisites exist

**Action Required:**
1. ✅ Deploy Prerequisites FIRST (Phase 0)
2. ✅ Deploy Objects SECOND (Phase 1)
3. ✅ Deploy Apex THIRD (Phase 2)

---

**STOP deploying Apex classes. Deploy prerequisites FIRST!** 🚨

*Follow this exact order to resolve all compilation errors!*
