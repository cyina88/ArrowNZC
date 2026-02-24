# Deployment Fix: ImportRecord__c Exists But Still Shows "Variable Does Not Exist"

## Issue
**Error:** `Variable does not exist: ImportRecord__c`  
**Status:** Object exists in org but Apex classes still can't reference it

**Possible Causes:**
1. Object exists but isn't accessible to Apex classes
2. Metadata cache needs refresh
3. Object deployment incomplete (fields missing)
4. Namespace/API name mismatch
5. Object visibility/permission issue

---

## ✅ Solution: Verify Object Accessibility

### Step 1: Verify Object Actually Exists and Is Accessible

**Check in Object Manager:**
```
Setup → Object Manager → Search "Import Record"
→ Click on ImportRecord__c
→ Verify:
   ✅ Object exists
   ✅ Status: Deployed
   ✅ Fields are visible
   ✅ No deployment errors
```

**Query in Developer Console:**
```apex
// Test 1: Simple query
SELECT Id FROM ImportRecord__c LIMIT 1

// Test 2: Describe object
Schema.DescribeSObjectResult describe = ImportRecord__c.sObjectType.getDescribe();
System.debug('Object Name: ' + describe.getName());
System.debug('Label: ' + describe.getLabel());
System.debug('Is Accessible: ' + describe.isAccessible());
System.debug('Is Createable: ' + describe.isCreateable());
```

**Expected Results:**
- Query executes without error
- `isAccessible()` returns `true`
- Object name is exactly `ImportRecord__c`

---

### Step 2: Check Object Metadata Completeness

**Verify Required Fields Exist:**
```
Setup → Object Manager → ImportRecord__c → Fields & Relationships
→ Verify these fields exist:
   ✅ ShouldProcessImportRecord__c
   ✅ CreationErrors__c
   ✅ ConsumptionSettingType__c
   ✅ StartDate__c
   ✅ EndDate__c
   ✅ ConsumptionValue__c
   ✅ ConsumptionUnit__c
```

**If fields are missing:**
- The object deployment may be incomplete
- Redeploy the object metadata

---

### Step 3: Refresh Metadata Cache

**Option A: Redeploy Object**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Force refresh metadata
```

**Option B: Retrieve from Org**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Retrieve Source from Org
→ Compare with local file
→ If different, redeploy
```

**Option C: Clear VS Code Cache**
```
Command Palette (Cmd+Shift+P)
→ SFDX: Refresh SObject Definitions
→ Wait for completion
```

---

### Step 4: Check for Namespace Issues

**If org has a namespace:**
- Object might be `YourNamespace__ImportRecord__c`
- Check actual API name in Object Manager
- Update code if namespace is required

**Verify API Name:**
```
Setup → Object Manager → ImportRecord__c
→ Look at URL or API Name field
→ Should be exactly: ImportRecord__c
```

---

### Step 5: Verify Object Permissions

**Check Object-Level Security:**
```
Setup → Object Manager → ImportRecord__c
→ Object-Level Security
→ Verify profiles/permission sets have access
```

**Check Field-Level Security:**
```
Setup → Object Manager → ImportRecord__c → Fields & Relationships
→ Click each field → Field-Level Security
→ Verify fields are accessible
```

---

### Step 6: Redeploy Apex Classes After Verification

**After confirming object is accessible:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should now compile successfully ✅
```

**If still failing, try deploying classes individually:**
```
1. Deploy NZC_ImportRecordConstants first
2. Then deploy other classes
```

---

## Troubleshooting Specific Errors

### Error: "Variable does not exist: ImportRecord__c" in NZC_ImportRecordBatch

**Line 13:** `ImportRecord__c.SObjectType.getDescribe()`

**Fix:**
1. Verify object exists: `SELECT Id FROM ImportRecord__c LIMIT 1`
2. Verify accessibility: `ImportRecord__c.sObjectType.getDescribe().isAccessible()`
3. Redeploy object if needed
4. Refresh metadata cache

### Error: "Variable does not exist: ImportRecord__c" in Test Classes

**Fix:**
1. Ensure object is deployed BEFORE test classes
2. Verify test classes can see the object
3. Check if test is running in correct org context

---

## Complete Verification Checklist

- [ ] Object exists in Object Manager
- [ ] Object API name is exactly `ImportRecord__c`
- [ ] Object is accessible (`isAccessible()` returns true)
- [ ] Required fields exist and are accessible
- [ ] No deployment errors on object
- [ ] Metadata cache refreshed
- [ ] Object permissions configured
- [ ] Apex classes redeployed after object verification

---

## Quick Fix Sequence

**1. Verify Object:**
```
Setup → Object Manager → ImportRecord__c
→ Verify exists and accessible
```

**2. Test in Developer Console:**
```apex
Schema.DescribeSObjectResult d = ImportRecord__c.sObjectType.getDescribe();
System.debug('Accessible: ' + d.isAccessible());
```

**3. Refresh Metadata:**
```
Command Palette → SFDX: Refresh SObject Definitions
```

**4. Redeploy Object (if needed):**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
```

**5. Redeploy Apex Classes:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
```

---

## If Still Failing

**Check VS Code Output Panel:**
```
View → Output → Select "Salesforce CLI"
→ Look for specific error messages
→ Check which class/line is failing
```

**Check Salesforce Setup:**
```
Setup → Apex Classes
→ Find failing class
→ Click "Compile" button
→ Review detailed error message
```

**Verify Object Deployment:**
```
Setup → Deploy → Deployment Status
→ Find ImportRecord__c deployment
→ Check for any warnings/errors
```

---

**The object exists but Apex can't see it - verify accessibility and refresh metadata!** 🔍
