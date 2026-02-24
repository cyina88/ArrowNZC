# Deployment Fix: Import_Record_Record_Page Action Override Error

## Issue
**Error:** `Import_Record_Record_Page does not exist or is not a valid override for action View.`

**Root Cause:** The `ImportRecord__c` object references a flexipage in its actionOverrides, but:
1. The flexipage must be deployed BEFORE the object, OR
2. The actionOverrides can be removed temporarily

## Solution Options

### Option 1: Deploy Flexipage First (Recommended)

**Step 1: Deploy Flexipage**
```
Right-click on: force-app/main/default/flexipages
→ Select: SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**Step 2: Then Deploy Object**
```
Right-click on: force-app/main/default/objects/ImportRecord__c
→ Select: SFDX: Deploy Source to Org
→ Should now work ✅
```

---

### Option 2: Remove Action Overrides Temporarily (Quick Fix)

If you want to deploy the object without the custom page:

**Edit:** `force-app/main/default/objects/ImportRecord__c/ImportRecord__c.object-meta.xml`

**Remove lines 129-144** (the two View actionOverrides):

```xml
<!-- REMOVE THESE TWO actionOverrides -->
<actionOverrides>
    <actionName>View</actionName>
    <comment>Action override created by Lightning App Builder during activation.</comment>
    <content>Import_Record_Record_Page</content>
    <formFactor>Large</formFactor>
    <skipRecordTypeSelect>false</skipRecordTypeSelect>
    <type>Flexipage</type>
</actionOverrides>
<actionOverrides>
    <actionName>View</actionName>
    <comment>Action override created by Lightning App Builder during activation.</comment>
    <content>Import_Record_Record_Page</content>
    <formFactor>Small</formFactor>
    <skipRecordTypeSelect>false</skipRecordTypeSelect>
    <type>Flexipage</type>
</actionOverrides>
```

**Keep only:**
```xml
<actionOverrides>
    <actionName>View</actionName>
    <type>Default</type>
</actionOverrides>
```

**Then:**
1. Deploy the object (will use default page)
2. Deploy the flexipage
3. Re-add actionOverrides later if needed

---

## Recommended Approach

**Best Practice:** Deploy in this order:

1. ✅ **Deploy Flexipage First**
   ```
   force-app/main/default/flexipages
   ```

2. ✅ **Then Deploy Object**
   ```
   force-app/main/default/objects/ImportRecord__c
   ```

3. ✅ **Then Deploy Everything Else**
   ```
   force-app/main/default/classes
   force-app/main/default/triggers
   etc.
   ```

---

## Why This Happens

- Salesforce validates actionOverrides during object deployment
- If the referenced flexipage doesn't exist yet, deployment fails
- Solution: Deploy dependencies (flexipage) before dependents (object)

---

## Status

✅ **Flexipage metadata file updated** - Added `sobjectType` to metadata file

**Next Step:** Deploy flexipage first, then object (Option 1)
