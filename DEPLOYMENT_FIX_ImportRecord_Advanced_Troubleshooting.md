# Advanced Troubleshooting: ImportRecord__c Still Not Found

## Issue
**Error:** `Variable does not exist: ImportRecord__c`  
**Status:** 
- ✅ Object deployed
- ✅ Object-Level Security granted
- ✅ Field-Level Security granted
- ✅ SObject definitions refreshed
- ❌ Error still persists

---

## 🔍 Advanced Diagnostic Steps

### Step 1: Identify the Exact Failing Class and Line

**Check VS Code Output Panel:**
```
View → Output → Select "Salesforce CLI"
→ Look for specific error messages
→ Note: Which class? Which line? Exact error?
```

**Check Setup → Apex Classes:**
```
Setup → Apex Classes
→ Find classes with errors (red X icon)
→ Click on failing class
→ Click "Compile" button
→ Read the EXACT error message
→ Note the line number
```

**Common failing classes:**
- `NZC_ImportRecordBatch` (line 13: `ImportRecord__c.SObjectType`)
- `NZC_ImportRecordManager` (line 8: `Map<Id, ImportRecord__c>`)
- `NZC_ImportRecordService` (line 20: `List<ImportRecord__c>`)

---

### Step 2: Verify Default Org is Set Correctly

**Check which org VS Code is connected to:**
```
Command Palette → SFDX: Show Default Org
→ Note the org username/alias
```

**Verify this is the correct org:**
```
Command Palette → SFDX: List All Orgs
→ Find your target org
→ Verify it's the default
```

**If wrong org is default:**
```
Command Palette → SFDX: Set Default Org
→ Select correct org
```

---

### Step 3: Check for Namespace Issues

**Verify object API name in org:**
```
Setup → Object Manager → ImportRecord__c
→ Look at URL: /lightning/setup/ObjectManager/ImportRecord__c/view
→ Check API Name field
→ Should be exactly: ImportRecord__c
→ NOT: YourNamespace__ImportRecord__c
```

**If namespace exists:**
- Check if code needs namespace prefix
- OR check if org namespace can be removed

**Test in Developer Console:**
```apex
// Test without namespace
Schema.DescribeSObjectResult d1 = ImportRecord__c.sObjectType.getDescribe();
System.debug('Without namespace: ' + d1.getName());

// If that fails, try with namespace (replace YOUR_NAMESPACE)
// Schema.DescribeSObjectResult d2 = YOUR_NAMESPACE__ImportRecord__c.sObjectType.getDescribe();
```

---

### Step 4: Check API Version Compatibility

**Verify class API version matches object:**
```
Check: force-app/main/default/classes/NZC_ImportRecordBatch.cls-meta.xml
→ Look for <apiVersion>
→ Should be 61.0 or higher
```

**Verify object API version:**
```
Check: force-app/main/default/objects/ImportRecord__c/ImportRecord__c.object-meta.xml
→ Look for API version (usually implicit)
```

**If API versions don't match:**
- Update class API version to match org version
- OR update object metadata

---

### Step 5: Try Deploying Classes Individually

**Deploy classes one at a time to isolate the issue:**

**Start with a simple class:**
```
Right-click: force-app/main/default/classes/NZC_ImportRecordConstants.cls
→ SFDX: Deploy Source to Org
→ Check if it deploys successfully
```

**Then try the batch class:**
```
Right-click: force-app/main/default/classes/NZC_ImportRecordBatch.cls
→ SFDX: Deploy Source to Org
→ Check for specific error
```

**If one class fails:**
- Note which class
- Note the exact error
- Check that class's dependencies

---

### Step 6: Check Compilation Context

**The error might be context-specific:**

**Test in Developer Console:**
```apex
// Test 1: Can reference type
ImportRecord__c testRecord = new ImportRecord__c();
System.debug('Type reference works: ' + testRecord);

// Test 2: Can use in query
List<ImportRecord__c> records = [SELECT Id FROM ImportRecord__c LIMIT 1];
System.debug('Query works: ' + records.size());

// Test 3: Can use SObjectType
Schema.SObjectType objType = ImportRecord__c.SObjectType;
System.debug('SObjectType works: ' + objType);

// Test 4: Can use getDescribe
Schema.DescribeSObjectResult describe = ImportRecord__c.SObjectType.getDescribe();
System.debug('Describe works: ' + describe.getName());
```

**If any test fails, note which one and the error.**

---

### Step 7: Verify Object is Actually Deployed

**Double-check object exists:**
```
Setup → Object Manager → Search "Import Record"
→ Click on ImportRecord__c
→ Verify:
   ✅ Object exists
   ✅ Status: Deployed
   ✅ No errors shown
```

**Query object metadata:**
```apex
// In Developer Console
Schema.DescribeSObjectResult objDescribe = Schema.getGlobalDescribe().get('ImportRecord__c');
if (objDescribe == null) {
    System.debug('❌ Object NOT in Global Describe!');
} else {
    System.debug('✅ Object found: ' + objDescribe.getName());
    System.debug('✅ Label: ' + objDescribe.getLabel());
    System.debug('✅ Accessible: ' + objDescribe.isAccessible());
}
```

**If object is NOT in Global Describe:**
- Object deployment failed
- Redeploy object

---

### Step 8: Check for Metadata API vs Tooling API Sync Issues

**Sometimes metadata is out of sync:**

**Retrieve object from org:**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Retrieve Source from Org
→ Compare with local file
→ If different, object might not be fully deployed
```

**Redeploy object:**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Force refresh
```

---

### Step 9: Check Profile/User Permissions

**Verify the user deploying has correct profile:**
```
Setup → Users → Your User
→ Check Profile
→ Should be System Administrator (or equivalent)
```

**Verify profile has object access:**
```
Setup → Users → Profiles → System Administrator
→ Object Settings → Import Record
→ Verify:
   ✅ Read ✅ Create ✅ Edit ✅ Delete
   ✅ All fields visible and editable
```

**If deploying with different user:**
- Check that user's profile
- Grant permissions to that profile

---

### Step 10: Try Alternative Deployment Method

**If VS Code deployment fails, try Workbench:**

1. **Go to:** https://workbench.developerforce.com
2. **Login to your org**
3. **Migration → Deploy**
4. **Select:** `force-app/main/default/classes` folder
5. **Check:** "Run All Tests" (optional)
6. **Deploy**
7. **Check for specific errors**

**Or try Salesforce CLI directly:**
```
sfdx force:source:deploy -p force-app/main/default/classes -u YourOrgAlias
```

---

## 🎯 Most Likely Causes (In Order)

### 1. Wrong Default Org (Most Common)
**Symptom:** Object exists in one org but VS Code is connected to another

**Fix:**
```
Command Palette → SFDX: Set Default Org
→ Select correct org
→ Verify: Command Palette → SFDX: Show Default Org
```

### 2. Namespace Mismatch
**Symptom:** Object has namespace but code doesn't use it

**Fix:**
- Check actual API name in Object Manager
- Update code to use namespaced name if needed

### 3. Metadata Cache Still Stale
**Symptom:** Refresh didn't complete or failed

**Fix:**
```
1. Close VS Code completely
2. Reopen VS Code
3. Wait for Salesforce extension to initialize
4. Command Palette → SFDX: Refresh SObject Definitions
5. Wait for completion (check Output panel)
```

### 4. Specific Class Compilation Issue
**Symptom:** One class is failing and blocking others

**Fix:**
- Deploy classes individually
- Find the failing class
- Check that class's specific dependencies

### 5. API Version Mismatch
**Symptom:** Class API version incompatible with org

**Fix:**
- Update class API version to match org
- Check: Setup → Apex Classes → API Version

---

## 🔧 Quick Fix Sequence

**1. Verify Default Org:**
```
Command Palette → SFDX: Show Default Org
→ If wrong, set correct org
```

**2. Test Object in Developer Console:**
```apex
Schema.DescribeSObjectResult d = ImportRecord__c.sObjectType.getDescribe();
System.debug('Works: ' + d.isAccessible());
```

**3. If test fails, check namespace:**
```
Setup → Object Manager → ImportRecord__c
→ Check actual API name
```

**4. Restart VS Code:**
```
Close VS Code completely
→ Reopen
→ Wait for extension initialization
```

**5. Refresh SObject Definitions Again:**
```
Command Palette → SFDX: Refresh SObject Definitions
→ Wait for completion (check Output panel)
```

**6. Deploy Classes Individually:**
```
Start with NZC_ImportRecordConstants
→ Then NZC_ImportRecordBatch
→ Note which class fails
```

---

## 📋 Diagnostic Checklist

Run through this checklist and note results:

- [ ] Default org is correct
- [ ] Object exists in Object Manager
- [ ] Object-Level Security granted
- [ ] Field-Level Security granted
- [ ] Object accessible in Developer Console (`isAccessible()` = true)
- [ ] Can query object in Developer Console
- [ ] Can create instance in Developer Console
- [ ] SObject definitions refreshed (check Output panel)
- [ ] VS Code restarted after refresh
- [ ] API version compatible
- [ ] No namespace issues
- [ ] Specific failing class identified
- [ ] Exact error message noted

**Share the results, especially:**
- Which class is failing?
- What's the exact error message?
- What line number?
- Does Developer Console test work?

---

## 🆘 If Still Failing

**Get detailed error information:**

1. **VS Code Output Panel:**
   ```
   View → Output → Salesforce CLI
   → Copy the exact error message
   → Note class name and line number
   ```

2. **Setup → Apex Classes:**
   ```
   Find failing class
   → Click "Compile"
   → Copy exact error message
   ```

3. **Developer Console Test:**
   ```apex
   // Run this and share results
   try {
       Schema.DescribeSObjectResult d = ImportRecord__c.sObjectType.getDescribe();
       System.debug('SUCCESS: ' + d.getName());
   } catch (Exception e) {
       System.debug('ERROR: ' + e.getMessage());
   }
   ```

**With this information, we can pinpoint the exact issue!**

---

**Most likely: Wrong default org or namespace issue. Check those first!** 🎯
