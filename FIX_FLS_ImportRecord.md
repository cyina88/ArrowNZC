# Fix Field-Level Security (FLS) for ImportRecord__c

## Issue
**Problem:** System Administrator does not have FLS access to any fields on `ImportRecord__c` object

**Impact:** Apex classes can't access fields, causing "Variable does not exist" errors

---

## ✅ Solution: Grant Field-Level Security Access

### Option 1: Manual Setup (Quickest)

**Grant FLS to System Administrator Profile:**

1. **Go to Setup:**
   ```
   Setup → Object Manager → ImportRecord__c
   ```

2. **Click "Fields & Relationships"**

3. **For EACH field, click the field name, then:**
   - Click "Set Field-Level Security"
   - Check ✅ "Visible" for System Administrator
   - Check ✅ "Read" for System Administrator  
   - Check ✅ "Edit" for System Administrator (if field is editable)
   - Click "Save"

**Required Fields to Grant Access:**
- `ShouldProcessImportRecord__c` ✅ Read, Edit
- `CreationErrors__c` ✅ Read, Edit
- `ConsumptionSettingType__c` ✅ Read, Edit
- `StartDate__c` ✅ Read, Edit
- `EndDate__c` ✅ Read, Edit
- `ConsumptionValue__c` ✅ Read, Edit
- `ConsumptionUnit__c` ✅ Read, Edit
- `SrcId__c` ✅ Read, Edit
- `DistanceValue__c` ✅ Read, Edit (if exists)
- `DistanceUnit__c` ✅ Read, Edit (if exists)
- `ConsumptionFuelType__c` ✅ Read, Edit (if exists)
- All other custom fields ✅ Read, Edit

**Quick Method - Grant All Fields at Once:**
```
Setup → Object Manager → ImportRecord__c → Fields & Relationships
→ Select all fields (checkbox at top)
→ Click "Set Field-Level Security"
→ Select "System Administrator" profile
→ Check ✅ "Visible" and ✅ "Read" for all
→ Click "Save"
```

---

### Option 2: Deploy Permission Set (Recommended for Production)

**The Import Management solution includes a permission set:**

**File:** `ImportManagementSolution-main/base/permissionsets/NZC_Import_mangement.permissionset`

**Deploy Permission Set:**
```
Right-click: ImportManagementSolution-main/base/permissionsets/NZC_Import_mangement.permissionset
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**Then Assign Permission Set:**
```
Setup → Users → Permission Sets
→ Find "NZC Import management"
→ Click "Manage Assignments"
→ Add System Administrator users
```

**Note:** Permission sets grant FLS to assigned users, but profiles still need FLS for Apex classes to work.

---

### Option 3: Update Profile Metadata (Advanced)

**Create/Update Profile Metadata:**

**File:** `force-app/main/default/profiles/Admin.profile-meta.xml`

**Add fieldPermissions for ImportRecord__c fields:**

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Profile xmlns="http://soap.sforce.com/2006/04/metadata">
    <fieldPermissions>
        <editable>true</editable>
        <field>ImportRecord__c.ShouldProcessImportRecord__c</field>
        <readable>true</readable>
    </fieldPermissions>
    <fieldPermissions>
        <editable>true</editable>
        <field>ImportRecord__c.CreationErrors__c</field>
        <readable>true</readable>
    </fieldPermissions>
    <fieldPermissions>
        <editable>true</editable>
        <field>ImportRecord__c.ConsumptionSettingType__c</field>
        <readable>true</readable>
    </fieldPermissions>
    <!-- Add all other fields... -->
</Profile>
```

**Deploy Profile:**
```
Right-click: force-app/main/default/profiles/Admin.profile-meta.xml
→ SFDX: Deploy Source to Org
```

---

## Quick Fix: Grant All Fields Access (Fastest)

**Step 1: Go to Object Manager**
```
Setup → Object Manager → ImportRecord__c
```

**Step 2: Select All Fields**
```
Click "Fields & Relationships"
→ Check the checkbox at the top (selects all fields)
```

**Step 3: Set Field-Level Security**
```
Click "Set Field-Level Security" button
→ Select "System Administrator" profile
→ Check ✅ "Visible"
→ Check ✅ "Read"  
→ Check ✅ "Edit" (for editable fields)
→ Click "Save"
```

**Step 4: Verify**
```
Try query in Developer Console:
SELECT Id, ShouldProcessImportRecord__c, ConsumptionSettingType__c 
FROM ImportRecord__c LIMIT 1
→ Should execute without FLS error ✅
```

**Step 5: Redeploy Apex Classes**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should now compile successfully ✅
```

---

## Why This Happens

**Salesforce Behavior:**
- When you deploy custom objects, fields are created
- But Field-Level Security is NOT automatically granted
- Profiles need explicit FLS permissions to access fields
- Apex classes run in user context, so they need FLS access too

**Impact:**
- Object exists ✅
- Fields exist ✅
- But fields aren't accessible ❌
- Apex classes can't compile ❌

---

## Verification

**After granting FLS, verify:**

**1. Query works:**
```apex
SELECT Id, ShouldProcessImportRecord__c FROM ImportRecord__c LIMIT 1
```

**2. Describe works:**
```apex
Schema.DescribeFieldResult field = ImportRecord__c.ShouldProcessImportRecord__c.getDescribe();
System.debug('Is Accessible: ' + field.isAccessible());
System.debug('Is Updateable: ' + field.isUpdateable());
```

**3. Apex classes compile:**
```
Setup → Apex Classes → NZC_ImportRecordBatch
→ Click "Compile" button
→ Should compile without errors ✅
```

---

## Critical Fields That Must Have FLS

**These fields are referenced by Apex classes and MUST have FLS:**

1. ✅ `ShouldProcessImportRecord__c` - Used in batch queries
2. ✅ `CreationErrors__c` - Used in batch queries
3. ✅ `ConsumptionSettingType__c` - Used in batch queries
4. ✅ `StartDate__c` - Used throughout service classes
5. ✅ `EndDate__c` - Used throughout service classes
6. ✅ `ConsumptionValue__c` - Core field
7. ✅ `ConsumptionUnit__c` - Core field
8. ✅ `SrcId__c` - Used in data factory and service classes

**If any of these fields don't have FLS, Apex classes will fail!**

---

## After Fixing FLS

**1. Grant FLS to System Administrator (see above)**

**2. Redeploy Apex Classes:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should compile successfully ✅
```

**3. Test:**
```apex
// Should work now
List<ImportRecord__c> records = [
    SELECT Id, ShouldProcessImportRecord__c 
    FROM ImportRecord__c 
    LIMIT 1
];
```

---

**Grant Field-Level Security to System Administrator profile for all ImportRecord__c fields!** 🔐
