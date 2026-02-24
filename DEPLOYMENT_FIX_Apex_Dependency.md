# Deployment Fix: Apex Class Dependency Error

## Issue
**Error:** `Unable to find Apex action class referenced as 'NZC_ImportRecordProcessingController'.`

**Root Cause:** The Lightning Web Component (`nzc_ImportRecordBatchStart`) references an Apex class (`NZC_ImportRecordProcessingController`) that must be deployed BEFORE the LWC component.

---

## Solution: Deploy Apex Classes First

### ✅ Correct Deployment Sequence:

**Step 1: Deploy Apex Classes FIRST**
```
Right-click on: force-app/main/default/classes
→ Select: SFDX: Deploy Source to Org
→ Wait for ✅ Success (all classes deployed)
```

**Step 2: Then Deploy Lightning Components**
```
Right-click on: force-app/main/default/lwc
→ Select: SFDX: Deploy Source to Org
→ Should now work ✅
```

---

## Why This Happens

- LWC components reference Apex classes via `@salesforce/apex/ClassName.methodName`
- Salesforce validates Apex class existence during LWC deployment
- Solution: Deploy dependencies (Apex) before dependents (LWC)

---

## Complete Dependency Chain

### Deployment Order (Dependencies First):

1. ✅ **Custom Objects** (no dependencies)
   ```
   force-app/main/default/objects
   ```

2. ✅ **Apex Classes** (depend on objects)
   ```
   force-app/main/default/classes
   → Includes: NZC_ImportRecordProcessingController
   ```

3. ✅ **Apex Triggers** (depend on Apex classes)
   ```
   force-app/main/default/triggers
   ```

4. ✅ **Lightning Components (LWC)** (depend on Apex classes)
   ```
   force-app/main/default/lwc
   → References: NZC_ImportRecordProcessingController
   ```

5. ✅ **Flexipages** (depend on LWC components)
   ```
   force-app/main/default/flexipages
   → References: nzc_ImportRecordBatchStart
   ```

---

## Quick Fix

**Deploy Apex Classes:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Wait for all classes to deploy successfully
```

**Then Deploy LWC:**
```
Right-click: force-app/main/default/lwc
→ SFDX: Deploy Source to Org
→ Should now work
```

---

## Verification

After deploying Apex classes, verify:
- [ ] `NZC_ImportRecordProcessingController` is visible in Setup → Apex Classes
- [ ] No compilation errors
- [ ] Methods `clientAttemptBatchStart` and `clientPollingStatus` exist

Then deploy LWC component.

---

## Status

✅ **Apex Class Found:** `NZC_ImportRecordProcessingController.cls` exists in codebase

**Next Step:** Deploy Apex classes first, then LWC components

---

*Deploy Apex classes before Lightning components to resolve this error.*
