# Deployment Fix: NZC_ImportCustomSettings Not Found

## Issue
**Error:** `Variable does not exist: NZC_ImportCustomSettings`

**Root Cause:** The `NZC_ImportCustomSettings` class exists in your codebase but hasn't been deployed yet, or it failed to compile due to missing dependencies.

---

## ✅ Solution: Deploy NZC_ImportCustomSettings Class

### Step 1: Verify Class File Exists

**File should be at:**
```
force-app/main/default/classes/NZC_ImportCustomSettings.cls
```

**Check:**
```
✅ File exists: force-app/main/default/classes/NZC_ImportCustomSettings.cls
✅ Metadata exists: force-app/main/default/classes/NZC_ImportCustomSettings.cls-meta.xml
```

### Step 2: Check for Missing Dependencies

**The class references:**
- `NZCMasterSettings__c` (Custom Setting) ✅ Should be deployed
- `NZC_Logging` (Apex class) ⚠️ **May be missing**

**Check if NZC_Logging exists:**
```
Search for: NZC_Logging.cls in force-app/main/default/classes
```

**If NZC_Logging is missing:**
- Copy from `ImportManagementSolution-main/base/classes/NZC_Logging.cls`
- Deploy NZC_Logging FIRST
- Then deploy NZC_ImportCustomSettings

### Step 3: Deploy NZC_ImportCustomSettings

**Option A: Deploy Single Class**
```
Right-click: force-app/main/default/classes/NZC_ImportCustomSettings.cls
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**Option B: Deploy All Classes (Recommended)**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ This deploys ALL classes including NZC_ImportCustomSettings
```

### Step 4: Verify Deployment

**Check in Setup:**
```
Setup → Apex Classes
→ Search for "NZC_ImportCustomSettings"
→ Should appear in list
→ Status: Active (no compilation errors)
```

**Query in Developer Console:**
```apex
// This should compile without error
Boolean test = NZC_ImportCustomSettings.doTriggerOnInsert;
System.debug('Test: ' + test);
```

---

## Why This Happens

**Error: "Variable does not exist: NZC_ImportCustomSettings"**

**Possible Causes:**
1. ❌ Class not deployed yet
2. ❌ Class failed to compile (missing dependencies)
3. ❌ Class deployed but compilation errors prevent it from being recognized

**Common Missing Dependencies:**
- `NZC_Logging` class (referenced in NZC_ImportCustomSettings)
- `NZCMasterSettings__c` Custom Setting (should already be deployed)

---

## Complete Dependency Chain

### NZC_ImportCustomSettings Depends On:
1. ✅ `NZCMasterSettings__c` Custom Setting (should be deployed)
2. ⚠️ `NZC_Logging` Apex class (may be missing)

### Classes That Depend On NZC_ImportCustomSettings:
- `NZC_ImportRecordTrigger` (trigger)
- `NZC_ImportRecordService`
- `NZC_ImportRecordProcessingController`
- `NZC_ImportRecordScheduler`
- Test classes

---

## Quick Fix

**1. Check if NZC_Logging exists:**
```
Search: force-app/main/default/classes/NZC_Logging.cls
```

**2. If missing, copy from source:**
```
Copy: ImportManagementSolution-main/base/classes/NZC_Logging.cls
To: force-app/main/default/classes/NZC_Logging.cls
```

**3. Deploy NZC_Logging first (if missing):**
```
Right-click: force-app/main/default/classes/NZC_Logging.cls
→ SFDX: Deploy Source to Org
```

**4. Deploy NZC_ImportCustomSettings:**
```
Right-click: force-app/main/default/classes/NZC_ImportCustomSettings.cls
→ SFDX: Deploy Source to Org
```

**OR deploy all classes:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
```

---

## Verification After Deployment

**Check compilation:**
```
Setup → Apex Classes → NZC_ImportCustomSettings
→ Should show: Status = Active
→ No compilation errors
```

**Test in Developer Console:**
```apex
// Should execute without error
Boolean insertFlag = NZC_ImportCustomSettings.doTriggerOnInsert;
Boolean updateFlag = NZC_ImportCustomSettings.doTriggerOnUpdate;
Boolean deleteFlag = NZC_ImportCustomSettings.doTriggerOnDelete;
Boolean splitFlag = NZC_ImportCustomSettings.doSplitRecords;
Integer batch = NZC_ImportCustomSettings.batchSize;

System.debug('Insert: ' + insertFlag);
System.debug('Update: ' + updateFlag);
System.debug('Delete: ' + deleteFlag);
System.debug('Split: ' + splitFlag);
System.debug('Batch Size: ' + batch);
```

**Then deploy dependent classes/triggers:**
- Should now compile without "Variable does not exist" errors

---

**Deploy NZC_ImportCustomSettings class (and NZC_Logging if missing)!** 🚀
