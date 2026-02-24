# Fix: Test Class Still Can't See ImportRecord__c

## Issue
**Error:** `Variable does not exist: ImportRecord__c` in `NZC_ImportRecordServiceTest.cls`  
**Status:** Object exists, permissions granted, but test class still can't compile

---

## 🔍 Advanced Troubleshooting for Test Classes

### Step 1: Verify Object is Actually Accessible in Test Context

**Test classes run in a special context. Verify object accessibility:**

**Run in Developer Console (Execute Anonymous):**
```apex
// Test 1: Can reference type
try {
    List<ImportRecord__c> testList = new List<ImportRecord__c>();
    System.debug('✅ Can create List<ImportRecord__c>');
    
    ImportRecord__c testRecord = new ImportRecord__c();
    System.debug('✅ Can create ImportRecord__c instance');
    
    Schema.DescribeSObjectResult d = ImportRecord__c.sObjectType.getDescribe();
    System.debug('✅ Object Name: ' + d.getName());
    System.debug('✅ Is Accessible: ' + d.isAccessible());
    System.debug('✅ Is Createable: ' + d.isCreateable());
    
    // Test query
    List<ImportRecord__c> records = [SELECT Id FROM ImportRecord__c LIMIT 1];
    System.debug('✅ Query works: ' + records.size() + ' records');
    
} catch (Exception e) {
    System.debug('❌ ERROR: ' + e.getMessage());
    System.debug('❌ Type: ' + e.getTypeName());
    System.debug('❌ Stack: ' + e.getStackTraceString());
}
```

**If this fails, the object isn't accessible. If it passes, the issue is with test class compilation.**

---

### Step 2: Check Default Org (CRITICAL!)

**VS Code might be connected to wrong org:**

```
Command Palette (Cmd+Shift+P) → SFDX: Show Default Org
→ Note the org username/alias
```

**Verify this is the org where ImportRecord__c was deployed:**
```
Command Palette → SFDX: List All Orgs
→ Find the org where ImportRecord__c exists
→ If different, set as default:
   Command Palette → SFDX: Set Default Org
   → Select correct org
```

---

### Step 3: Deploy Object and Test Class Together

**Sometimes deploying together helps:**

**Option A: Deploy Object First, Then Test Class**
```
1. Right-click: force-app/main/default/objects/ImportRecord__c
   → SFDX: Deploy Source to Org
   → Wait for ✅ Success

2. Right-click: force-app/main/default/classes/NZC_ImportRecordServiceTest.cls
   → SFDX: Deploy Source to Org
```

**Option B: Deploy All Classes Together**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ This deploys all classes including test classes
```

---

### Step 4: Check Test Class Metadata

**Verify test class metadata file exists:**
```
File should exist: force-app/main/default/classes/NZC_ImportRecordServiceTest.cls-meta.xml
```

**Check API version:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<ApexClass xmlns="http://soap.sforce.com/2006/04/metadata">
    <apiVersion>61.0</apiVersion>
    <status>Active</status>
</ApexClass>
```

**If missing or wrong API version, update it.**

---

### Step 5: Verify Object Deployment Status

**Check deployment actually succeeded:**
```
Setup → Deploy → Deployment Status
→ Find ImportRecord__c deployment
→ Verify:
   ✅ Status: Succeeded
   ✅ No errors
   ✅ No warnings
```

**If deployment failed or incomplete:**
- Redeploy object
- Fix any errors
- Then deploy test class

---

### Step 6: Check for Namespace Issues

**Verify object API name:**
```
Setup → Object Manager → ImportRecord__c
→ Look at URL or API Name field
→ Should be exactly: ImportRecord__c
→ NOT: YourNamespace__ImportRecord__c
```

**If namespace exists:**
- Check if test class needs namespace prefix
- OR check if org namespace can be removed

---

### Step 7: Try Compiling Test Class Directly in Setup

**Sometimes VS Code compilation differs from Setup compilation:**

```
Setup → Apex Classes → NZC_ImportRecordServiceTest
→ Click "Compile" button
→ Read the exact error message
→ Note any differences from VS Code error
```

**If Setup compilation works but VS Code doesn't:**
- Refresh SObject definitions
- Restart VS Code
- Redeploy from VS Code

---

### Step 8: Check Test Class Dependencies

**The test class depends on:**
- `ImportRecord__c` object ✅ (should be deployed)
- `NZC_ImportRecord_DataFactory` class ⚠️ (check if deployed)
- `NZC_ImportRecordService` class ⚠️ (check if deployed)

**Verify all dependencies are deployed:**
```
Setup → Apex Classes
→ Search for:
   - NZC_ImportRecord_DataFactory ✅
   - NZC_ImportRecordService ✅
   - NZC_ImportRecordServiceTest ❓
```

**If dependencies missing, deploy them first.**

---

### Step 9: Clear VS Code Cache and Refresh

**Sometimes cache is stale:**

**1. Close VS Code completely**

**2. Clear Salesforce cache:**
```
Terminal:
rm -rf ~/.sfdx
rm -rf ~/.sf
```

**3. Reopen VS Code**

**4. Reconnect to org:**
```
Command Palette → SFDX: Authorize an Org
→ Select your org
```

**5. Refresh SObject definitions:**
```
Command Palette → SFDX: Refresh SObject Definitions
→ Wait for completion
```

**6. Redeploy test class**

---

### Step 10: Deploy Everything in Correct Order

**Deploy in this exact order:**

**1. Prerequisites:**
```
Right-click: force-app/main/default/objects (all __mdt.object + NZCMasterSettings__c.object)
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/labels
→ SFDX: Deploy Source to Org
```

**2. Objects:**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Verify in Object Manager ✅
```

**3. All Classes (including test classes):**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ This deploys ALL classes together
→ Should compile successfully ✅
```

---

## 🎯 Most Likely Causes (In Order)

### 1. Wrong Default Org (Most Common)
**Symptom:** Object exists in one org but VS Code is connected to another

**Fix:**
```
Command Palette → SFDX: Show Default Org
→ If wrong, set correct org
→ Verify: Command Palette → SFDX: Show Default Org
```

### 2. Object Not Fully Deployed
**Symptom:** Object shows in Object Manager but compilation fails

**Fix:**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Verify deployment succeeded
→ Check Setup → Deploy → Deployment Status
```

### 3. Metadata Cache Stale
**Symptom:** Object accessible in Setup but not in VS Code

**Fix:**
```
1. Close VS Code
2. Command Palette → SFDX: Refresh SObject Definitions
3. Wait for completion
4. Redeploy test class
```

### 4. Test Class Compilation Order
**Symptom:** Other classes work but test class fails

**Fix:**
```
Deploy all classes together:
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
```

---

## 🔧 Quick Fix Sequence

**1. Verify Default Org:**
```
Command Palette → SFDX: Show Default Org
→ If wrong, set correct org
```

**2. Test Object Accessibility:**
```apex
// Run in Developer Console
List<ImportRecord__c> test = new List<ImportRecord__c>();
System.debug('Works: ' + test);
```

**3. Redeploy Object:**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
```

**4. Refresh Metadata:**
```
Command Palette → SFDX: Refresh SObject Definitions
```

**5. Deploy All Classes:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
```

---

## 📋 Diagnostic Checklist

- [ ] Default org is correct
- [ ] Object exists in Object Manager
- [ ] Object-Level Security granted
- [ ] Field-Level Security granted
- [ ] Object accessible in Developer Console
- [ ] Can create `List<ImportRecord__c>` in Developer Console
- [ ] Can query object in Developer Console
- [ ] SObject definitions refreshed
- [ ] VS Code restarted (if needed)
- [ ] Object redeployed
- [ ] All classes deployed together

---

## 🆘 If Still Failing

**Get detailed information:**

**1. VS Code Output:**
```
View → Output → Salesforce CLI
→ Copy exact error message
→ Note class name and line number
```

**2. Setup Compilation:**
```
Setup → Apex Classes → NZC_ImportRecordServiceTest
→ Click "Compile"
→ Copy exact error message
```

**3. Developer Console Test:**
```apex
// Run this and share results
try {
    List<ImportRecord__c> test = new List<ImportRecord__c>();
    System.debug('SUCCESS');
} catch (Exception e) {
    System.debug('ERROR: ' + e.getMessage());
}
```

**4. Default Org:**
```
Command Palette → SFDX: Show Default Org
→ Share the org username/alias
```

**With this information, we can pinpoint the exact issue!**

---

**Most likely: Wrong default org or object not fully deployed. Check those first!** 🎯
