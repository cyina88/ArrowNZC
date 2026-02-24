# ⚠️ CRITICAL: Deployment Order - Fix Compilation Errors

## Issue
**Error:** `Invalid type: ConsumptionMapping__mdt`

**Root Cause:** Custom Metadata Types must be deployed BEFORE Apex classes that reference them.

---

## ✅ Solution: Deploy Prerequisites FIRST

### Step 1: Deploy Custom Metadata Types (MUST BE FIRST!)

**Deploy ALL Custom Metadata Type object files:**

```
Right-click on: force-app/main/default/objects/ConsumptionSetting__mdt.object
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success

Right-click on: force-app/main/default/objects/ConsumptionMapping__mdt.object
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success

Right-click on: force-app/main/default/objects/ConsumptionGeneralMapping__mdt.object
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success

Right-click on: force-app/main/default/objects/ConsumptionUnitConversion__mdt.object
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success

Right-click on: force-app/main/default/objects/UnitConversionValue__mdt.object
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**OR Deploy All at Once:**
```
Right-click on: force-app/main/default/objects folder
→ Select all files ending in __mdt.object
→ SFDX: Deploy Source to Org
```

### Step 2: Deploy Custom Settings

```
Right-click on: force-app/main/default/objects/NZCMasterSettings__c.object
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

### Step 3: Deploy Custom Labels

```
Right-click on: force-app/main/default/labels/CustomLabels.labels
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

### Step 4: NOW Deploy Apex Classes

**After Prerequisites are deployed:**
```
Right-click on: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should now compile without errors ✅
```

---

## ⚡ Quick Fix: Deploy Prerequisites First

**One-Command Approach:**

1. **Select Multiple Files in VS Code:**
   - Hold `Cmd` (Mac) or `Ctrl` (Windows)
   - Click on all `*__mdt.object` files
   - Click on `NZCMasterSettings__c.object`
   - Right-click → SFDX: Deploy Source to Org

2. **Or Deploy Folder:**
   ```
   Right-click: force-app/main/default/objects
   → SFDX: Deploy Source to Org
   → This will deploy ALL object files including Custom Metadata Types
   ```

3. **Then Deploy Labels:**
   ```
   Right-click: force-app/main/default/labels
   → SFDX: Deploy Source to Org
   ```

4. **Then Deploy Classes:**
   ```
   Right-click: force-app/main/default/classes
   → SFDX: Deploy Source to Org
   → Should now work ✅
   ```

---

## Why This Happens

- **Custom Metadata Types** are metadata objects that must exist in the org before Apex code can reference them
- Salesforce validates type references during Apex compilation
- **Solution:** Deploy Custom Metadata Types BEFORE Apex classes

---

## Verification

After deploying Custom Metadata Types, verify they exist:

1. Go to Setup → Custom Metadata Types
2. Verify these exist:
   - ✅ ConsumptionSetting
   - ✅ ConsumptionMapping
   - ✅ ConsumptionGeneralMapping
   - ✅ ConsumptionUnitConversion
   - ✅ UnitConversionValue

Then deploy Apex classes - they should compile successfully.

---

## Complete Order

1. ✅ **Custom Metadata Types** (5 files)
2. ✅ **Custom Settings** (1 file)
3. ✅ **Custom Labels** (1 file)
4. ✅ **Custom Objects** (ImportRecord__c, Quarterly_Reporting_Period__c)
5. ✅ **Apex Classes** (should compile now)
6. ✅ **Apex Triggers**
7. ✅ **Lightning Components**
8. ✅ **Flexipages**

---

**Deploy prerequisites FIRST to fix all compilation errors!** 🚀
