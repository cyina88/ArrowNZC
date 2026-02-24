# Fix: ImportRecord__c Error Persists After FLS Grant

## Issue
**Error:** `Variable does not exist: ImportRecord__c`  
**Status:** FLS has been granted, but error still occurs

**Possible Causes:**
1. Object-level security not granted
2. Metadata cache not refreshed
3. Classes compiled before object was accessible
4. Namespace/API name mismatch
5. Object deployment incomplete

---

## ✅ Solution: Complete Troubleshooting Steps

### Step 1: Verify Object-Level Security (CRITICAL!)

**FLS grants field access, but you also need OBJECT-LEVEL access:**

```
Setup → Object Manager → ImportRecord__c
→ Click "Object-Level Security" (or "Sharing Settings")
→ Find "System Administrator" profile
→ Ensure:
   ✅ Read ✅ Create ✅ Edit ✅ Delete
```

**If Object-Level Security is missing:**
- Apex classes can't see the object at all
- Even with FLS, object must be accessible

---

### Step 2: Verify Object Accessibility in Developer Console

**Run this comprehensive test:**

```apex
try {
    // Test 1: Object exists and is accessible
    Schema.DescribeSObjectResult objDescribe = ImportRecord__c.sObjectType.getDescribe();
    System.debug('✅ Object Name: ' + objDescribe.getName());
    System.debug('✅ Object Label: ' + objDescribe.getLabel());
    System.debug('✅ Is Accessible: ' + objDescribe.isAccessible());
    System.debug('✅ Is Createable: ' + objDescribe.isCreateable());
    System.debug('✅ Is Updateable: ' + objDescribe.isUpdateable());
    System.debug('✅ Is Deletable: ' + objDescribe.isDeletable());
    
    // Test 2: Field accessibility
    Schema.DescribeFieldResult fieldDescribe = ImportRecord__c.ShouldProcessImportRecord__c.getDescribe();
    System.debug('✅ Field Is Accessible: ' + fieldDescribe.isAccessible());
    System.debug('✅ Field Is Updateable: ' + fieldDescribe.isUpdateable());
    
    // Test 3: Query works
    List<ImportRecord__c> records = [
        SELECT Id, ShouldProcessImportRecord__c 
        FROM ImportRecord__c 
        LIMIT 1
    ];
    System.debug('✅ Query works! Found ' + records.size() + ' records');
    
    // Test 4: Can create instance
    ImportRecord__c testRecord = new ImportRecord__c();
    System.debug('✅ Can create instance: ' + testRecord);
    
} catch (Exception e) {
    System.debug('❌ ERROR: ' + e.getMessage());
    System.debug('❌ Stack Trace: ' + e.getStackTraceString());
}
```

**Expected Results:**
- All `isAccessible()` calls return `true`
- Query executes without error
- Can create instance without error

**If any test fails, note which one and the error message.**

---

### Step 3: Refresh Metadata Cache Completely

**Option A: Refresh SObject Definitions**
```
Command Palette (Cmd+Shift+P / Ctrl+Shift+P)
→ Type: "SFDX: Refresh SObject Definitions"
→ Select it
→ Wait for completion (may take 1-2 minutes)
```

**Option B: Restart VS Code**
```
1. Close VS Code completely
2. Reopen VS Code
3. Wait for Salesforce extension to initialize
```

**Option C: Clear Salesforce CLI Cache**
```
Terminal:
rm -rf ~/.sfdx
sfdx force:auth:web:login
```

---

### Step 4: Redeploy Object to Force Metadata Refresh

**Sometimes the object metadata needs to be redeployed:**

```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
→ This forces Salesforce to refresh object metadata
```

**After redeploy, verify:**
```
Setup → Object Manager → ImportRecord__c
→ Verify object exists and is accessible
```

---

### Step 5: Check Object Deployment Status

**Verify object is fully deployed:**

```
Setup → Deploy → Deployment Status
→ Find ImportRecord__c deployment
→ Check for:
   ✅ Status: Succeeded
   ✅ No warnings
   ✅ All fields deployed
```

**If deployment shows errors:**
- Fix errors
- Redeploy object

---

### Step 6: Verify API Name is Correct

**Check for namespace issues:**

```
Setup → Object Manager → ImportRecord__c
→ Look at URL or API Name
→ Should be exactly: ImportRecord__c
→ NOT: YourNamespace__ImportRecord__c
```

**If namespace exists:**
- Update code to use namespaced name
- OR remove namespace from org

---

### Step 7: Compile Classes Individually

**Try compiling classes one at a time to find the specific error:**

**Start with a simple class:**
```
Setup → Apex Classes → NZC_ImportRecordConstants
→ Click "Compile" button
→ Check for errors
```

**Then try the batch class:**
```
Setup → Apex Classes → NZC_ImportRecordBatch
→ Click "Compile" button
→ Check for specific error message
```

**The error message will tell you:**
- Which class is failing
- Which line is failing
- What the exact issue is

---

### Step 8: Check VS Code Output for Detailed Errors

**View detailed compilation errors:**

```
View → Output
→ Select "Salesforce CLI" from dropdown
→ Look for deployment/compilation errors
→ Check for specific error messages
```

**Common error patterns:**
- `Variable does not exist: ImportRecord__c` - Object not accessible
- `Field does not exist: ShouldProcessImportRecord__c` - Field FLS issue
- `sObject type 'ImportRecord__c' is not supported` - Object not deployed

---

### Step 9: Verify Profile Has All Required Permissions

**Check System Administrator profile:**

```
Setup → Users → Profiles → System Administrator
→ Object Settings → Find "Import Record"
→ Verify:
   ✅ Object Permissions: Read, Create, Edit, Delete
   ✅ Field Permissions: All fields visible and editable
```

**If permissions are missing:**
- Grant them manually
- OR deploy profile metadata with permissions

---

### Step 10: Try Deploying Classes Again After All Fixes

**After completing all steps above:**

```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Watch Output panel for errors
→ Note specific error messages
```

**If still failing:**
- Check Output panel for exact error
- Note which class/line is failing
- Verify that specific reference

---

## Common Scenarios and Fixes

### Scenario 1: Object-Level Security Missing

**Symptom:** Object exists, FLS granted, but still can't access

**Fix:**
```
Setup → Object Manager → ImportRecord__c → Object-Level Security
→ Grant Read, Create, Edit, Delete to System Administrator
```

### Scenario 2: Metadata Cache Stale

**Symptom:** Object accessible in Setup but not in Apex

**Fix:**
```
Command Palette → SFDX: Refresh SObject Definitions
→ Wait 1-2 minutes
→ Redeploy classes
```

### Scenario 3: Classes Compiled Before Object Was Accessible

**Symptom:** Object exists but classes still show old errors

**Fix:**
```
1. Ensure object is fully deployed and accessible
2. Refresh metadata cache
3. Redeploy classes
```

### Scenario 4: Namespace Mismatch

**Symptom:** Object exists with namespace but code doesn't use it

**Fix:**
- Check actual API name in Object Manager
- Update code to use correct API name
- OR remove namespace from org

---

## Diagnostic Checklist

Run through this checklist:

- [ ] Object exists in Object Manager ✅
- [ ] Object-Level Security granted to System Administrator ✅
- [ ] Field-Level Security granted to System Administrator ✅
- [ ] Object is accessible (`isAccessible()` returns true) ✅
- [ ] Fields are accessible (`field.isAccessible()` returns true) ✅
- [ ] Query works in Developer Console ✅
- [ ] Can create instance in Developer Console ✅
- [ ] Metadata cache refreshed ✅
- [ ] VS Code restarted (if needed) ✅
- [ ] Classes redeployed after fixes ✅

**If all checked but still failing:**
- Check VS Code Output panel for specific error
- Note which class/line is failing
- Verify that specific reference

---

## 🚨 CRITICAL: Most Likely Issue - Object-Level Security

**FLS grants field access, but Object-Level Security grants object access!**

**Check Object-Level Security FIRST:**
```
Setup → Object Manager → ImportRecord__c
→ Look for "Object-Level Security" or "Sharing Settings"
→ Find "System Administrator" profile
→ Ensure ALL are checked:
   ✅ Read
   ✅ Create  
   ✅ Edit
   ✅ Delete
```

**If Object-Level Security section doesn't exist:**
- The object might not be fully deployed
- OR the object sharing model might be preventing access
- Check object sharing settings

---

## Quick Fix Sequence

**1. Grant Object-Level Security (CRITICAL!):**
```
Setup → Object Manager → ImportRecord__c
→ Click "Object-Level Security" (or find in Sharing Settings)
→ Find "System Administrator" profile
→ Check ✅ Read, ✅ Create, ✅ Edit, ✅ Delete
→ Click "Save"
```

**2. Verify Object is Accessible:**
```apex
// Run in Developer Console
Schema.DescribeSObjectResult d = ImportRecord__c.sObjectType.getDescribe();
System.debug('Object Accessible: ' + d.isAccessible());
System.debug('Object Createable: ' + d.isCreateable());
System.debug('Object Updateable: ' + d.isUpdateable());

// If any return false, Object-Level Security is missing!
```

**3. Refresh Metadata:**
```
Command Palette → SFDX: Refresh SObject Definitions
→ Wait 1-2 minutes for completion
```

**4. Test Query:**
```apex
// Should work if Object-Level Security is granted
SELECT Id FROM ImportRecord__c LIMIT 1
```

**5. Redeploy Classes:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should now compile successfully ✅
```

---

## If Still Failing

**Get the exact error:**

1. **Check VS Code Output Panel:**
   ```
   View → Output → Salesforce CLI
   → Look for specific error message
   → Note class name and line number
   ```

2. **Check Setup → Apex Classes:**
   ```
   Find failing class
   → Click "Compile"
   → Read error message carefully
   ```

3. **Check Developer Console:**
   ```
   Query → Execute:
   SELECT Id FROM ImportRecord__c LIMIT 1
   → If this fails, object isn't accessible
   ```

**Share the exact error message for further troubleshooting!**

---

**Most likely issue: Object-Level Security not granted. Check that first!** 🔐
