# Retrieve and Compare Metadata: ImportRecord__c

## Step-by-Step: Retrieve from Org and Compare

### Method 1: VS Code Retrieve (Recommended)

**Step 1: Retrieve ImportRecord__c Object from Org**

```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Retrieve Source from Org
→ Wait for completion
```

**This will:**
- Retrieve the object metadata from the connected org
- Update the local file if different
- Show any differences in VS Code

**Step 2: Compare Files**

**If VS Code shows differences:**
- Review the changes
- Check for:
  - Missing fields
  - Different field types
  - Missing permissions
  - Different API names

**Step 3: Check What Was Retrieved**

**After retrieval, check:**
```
force-app/main/default/objects/ImportRecord__c/ImportRecord__c.object-meta.xml
→ Open file
→ Compare with what you expect
```

---

### Method 2: Manual Comparison via Setup

**Step 1: Check Object in Setup**

```
Setup → Object Manager → ImportRecord__c
→ Note:
   - API Name (should be exactly: ImportRecord__c)
   - Fields count
   - Field names
```

**Step 2: Compare with Local File**

**Check local file:**
```
force-app/main/default/objects/ImportRecord__c/ImportRecord__c.object-meta.xml
→ Count fields
→ List field names
→ Compare with Setup
```

**Step 3: Check for Missing Fields**

**Common fields that should exist:**
- `ShouldProcessImportRecord__c`
- `CreationErrors__c`
- `ConsumptionSettingType__c`
- `StartDate__c`
- `EndDate__c`
- `ConsumptionValue__c`
- `ConsumptionUnit__c`
- `SrcId__c`

**If fields are missing in org:**
- Object deployment was incomplete
- Redeploy object

---

### Method 3: Developer Console Comparison

**Step 1: Query Object Schema**

**Run in Developer Console:**
```apex
// Get all fields
Map<String, Schema.SObjectField> fieldMap = ImportRecord__c.sObjectType.getDescribe().fields.getMap();

System.debug('=== FIELD COUNT: ' + fieldMap.size() + ' ===');
for (String fieldName : fieldMap.keySet()) {
    Schema.DescribeFieldResult field = fieldMap.get(fieldName).getDescribe();
    System.debug('Field: ' + field.getName() + ' | Type: ' + field.getType() + ' | Accessible: ' + field.isAccessible());
}
```

**Step 2: Compare Field Count**

**Check local file field count:**
```
grep -c "<fullName>" force-app/main/default/objects/ImportRecord__c/ImportRecord__c.object-meta.xml
```

**Compare:**
- Developer Console field count
- Local file field count
- Should match (or org should have more)

---

## Common Discrepancies to Look For

### 1. Missing Fields

**Symptom:** Local file has fields that org doesn't have

**Fix:**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ This will add missing fields
```

### 2. Different Field Types

**Symptom:** Field exists but type is different

**Fix:**
- Check if field type change is intentional
- If not, update local file to match org
- OR redeploy to change org to match local

### 3. Missing Permissions

**Symptom:** Fields exist but FLS not configured

**Fix:**
```
Setup → Object Manager → ImportRecord__c → Fields & Relationships
→ Set Field-Level Security for each field
```

### 4. Different API Names

**Symptom:** Object has namespace in org but not in local

**Fix:**
- Check actual API name in Object Manager
- Update code to use namespaced name if needed
- OR remove namespace from org (if possible)

### 5. Object Not Deployed

**Symptom:** Retrieve fails or returns empty

**Fix:**
```
Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Then retrieve to verify
```

---

## Quick Comparison Checklist

**After retrieving, check:**

- [ ] Object exists in org ✅
- [ ] API name matches (ImportRecord__c) ✅
- [ ] Field count matches ✅
- [ ] All required fields exist ✅
- [ ] Field types match ✅
- [ ] Field labels match ✅
- [ ] Object-Level Security configured ✅
- [ ] Field-Level Security configured ✅

---

## If Retrieve Fails

**Error: "No results found"**

**Possible causes:**
1. Object doesn't exist in org
2. Wrong default org
3. Object has different name/namespace

**Fix:**
```
1. Verify default org: Command Palette → SFDX: Show Default Org
2. Check Object Manager: Setup → Object Manager → Search "Import Record"
3. If object doesn't exist, deploy it first:
   Right-click: force-app/main/default/objects/ImportRecord__c
   → SFDX: Deploy Source to Org
```

---

## After Comparison

### If Objects Match:
- Object is deployed correctly
- Issue is likely with:
  - Default org
  - Metadata cache
  - Compilation order

### If Objects Don't Match:
- Redeploy object to sync org with local
- OR update local file to match org
- Then redeploy classes

---

**Next Steps:**
1. Retrieve object from org
2. Compare with local file
3. Note any discrepancies
4. Fix discrepancies
5. Redeploy classes
