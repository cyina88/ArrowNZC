# Deployment Fix: LWC Component Missing Error

## Issue
**Error:** `We couldn't retrieve the design time component information for component c:nzc_ImportRecordBatchStart.`

**Root Cause:** The flexipage references a Lightning Web Component (`nzc_ImportRecordBatchStart`) that must be deployed BEFORE the flexipage.

---

## Solution: Deploy in Correct Order

### ✅ Correct Deployment Sequence:

**Step 1: Deploy Lightning Component FIRST**
```
Right-click on: force-app/main/default/lwc/nzc_ImportRecordBatchStart
→ Select: SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**Step 2: Then Deploy Flexipage**
```
Right-click on: force-app/main/default/flexipages
→ Select: SFDX: Deploy Source to Org
→ Should now work ✅
```

---

## Complete Deployment Order

### Recommended Sequence:

1. ✅ **Custom Objects**
   ```
   force-app/main/default/objects/ImportRecord__c
   force-app/main/default/objects/Quarterly_Reporting_Period__c
   ```

2. ✅ **Lightning Components (LWC)**
   ```
   force-app/main/default/lwc/nzc_ImportRecordBatchStart
   ```

3. ✅ **Apex Classes**
   ```
   force-app/main/default/classes
   ```

4. ✅ **Apex Triggers**
   ```
   force-app/main/default/triggers
   ```

5. ✅ **Flexipages** (After LWC components exist)
   ```
   force-app/main/default/flexipages
   ```

6. ✅ **Report Types & Reports**
   ```
   Create manually in Setup
   ```

---

## Why This Happens

- Flexipages reference Lightning components via `<componentName>`
- Salesforce validates component existence during flexipage deployment
- Solution: Deploy dependencies (LWC) before dependents (flexipage)

---

## Quick Fix: Deploy LWC First

**Deploy Lightning Component:**
```
Right-click: force-app/main/default/lwc
→ SFDX: Deploy Source to Org
```

**Then Deploy Flexipage:**
```
Right-click: force-app/main/default/flexipages
→ SFDX: Deploy Source to Org
```

---

## Alternative: Remove Component Reference Temporarily

If you want to deploy flexipage without the component:

**Edit:** `force-app/main/default/flexipages/Import_Record_Record_Page.flexipage`

**Remove lines 120-130** (the sidebar region with the component):

```xml
<!-- REMOVE THIS REGION -->
<flexiPageRegions>
    <itemInstances>
        <componentInstance>
            <componentName>nzc_ImportRecordBatchStart</componentName>
            <identifier>c_nzc_ImportRecordBatchStart</identifier>
        </componentInstance>
    </itemInstances>
    <mode>Replace</mode>
    <name>sidebar</name>
    <type>Region</type>
</flexiPageRegions>
```

**Then:**
1. Deploy flexipage (without component)
2. Deploy LWC component
3. Re-add component reference later if needed

---

## Status

✅ **Component Found:** `nzc_ImportRecordBatchStart` exists in `force-app/main/default/lwc/`

**Next Step:** Deploy LWC component first, then flexipage

---

*Deploy the Lightning component before the flexipage to resolve this error.*
