# Deployment Fix: Missing Prerequisites

## Issue
**270+ compilation errors** due to missing Custom Metadata Types, Custom Settings, and Custom Labels.

**Root Cause:** Apex classes reference components that must be deployed BEFORE the Apex code.

---

## Missing Components Found

### ✅ Custom Metadata Types (Found & Ready to Copy)
- `ConsumptionSetting__mdt`
- `ConsumptionMapping__mdt`
- `ConsumptionGeneralMapping__mdt`
- `ConsumptionUnitConversion__mdt`
- `UnitConversionValue__mdt`

**Location:** `ImportManagementSolution-main/base/objects/*__mdt.object`

### ✅ Custom Settings (Found & Ready to Copy)
- `NZCMasterSettings__c`

**Location:** `ImportManagementSolution-main/base/objects/NZCMasterSettings__c.object`

### ⚠️ Custom Labels (Need to Find)
- `StagingBatchEmails`

**Location:** Need to check `ImportManagementSolution-main/base/labels/`

---

## Solution: Deploy Prerequisites First

### Step 1: Copy Custom Metadata Types

**Copy from Import Management Solution:**
```bash
cp ImportManagementSolution-main/base/objects/*__mdt.object force-app/main/default/objects/
```

**Files to Copy:**
- `ConsumptionSetting__mdt.object`
- `ConsumptionMapping__mdt.object`
- `ConsumptionGeneralMapping__mdt.object`
- `ConsumptionUnitConversion__mdt.object`
- `UnitConversionValue__mdt.object`

### Step 2: Copy Custom Settings

```bash
cp ImportManagementSolution-main/base/objects/NZCMasterSettings__c.object force-app/main/default/objects/
```

### Step 3: Copy Custom Labels

```bash
cp ImportManagementSolution-main/base/labels/CustomLabels.labels force-app/main/default/labels/
```

### Step 4: Fix Test Class Name

✅ **Fixed:** Renamed `NZC_QuarterlyCarbonFootprintAutomationTest` to `NZC_QCFAutomationTest` (was 45 chars, max is 40)

---

## Correct Deployment Order

### Phase 0: Prerequisites (MUST DEPLOY FIRST)

**1. Custom Metadata Types**
```
Right-click: force-app/main/default/objects/*__mdt.object files
→ SFDX: Deploy Source to Org
```

**2. Custom Settings**
```
Right-click: force-app/main/default/objects/NZCMasterSettings__c.object
→ SFDX: Deploy Source to Org
```

**3. Custom Labels**
```
Right-click: force-app/main/default/labels/CustomLabels.labels
→ SFDX: Deploy Source to Org
```

### Phase 1: Foundation

**4. Custom Objects**
```
force-app/main/default/objects/ImportRecord__c
force-app/main/default/objects/Quarterly_Reporting_Period__c
```

### Phase 2: Apex Code

**5. Apex Classes** (Now they can compile!)
```
force-app/main/default/classes
```

**6. Apex Triggers**
```
force-app/main/default/triggers
```

### Phase 3: UI Components

**7. Lightning Components**
```
force-app/main/default/lwc
```

**8. Flexipages**
```
force-app/main/default/flexipages
```

---

## Quick Fix Commands

### Copy All Prerequisites:

```bash
# Custom Metadata Types
cp ImportManagementSolution-main/base/objects/*__mdt.object force-app/main/default/objects/

# Custom Settings
cp ImportManagementSolution-main/base/objects/NZCMasterSettings__c.object force-app/main/default/objects/

# Custom Labels
cp ImportManagementSolution-main/base/labels/CustomLabels.labels force-app/main/default/labels/
```

### Deploy Prerequisites:

```
Right-click: force-app/main/default/objects (all .object files)
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/labels
→ SFDX: Deploy Source to Org
```

---

## Status

✅ **Test Class Fixed:** Renamed to `NZC_QCFAutomationTest`

⚠️ **Action Required:** Copy Custom Metadata Types, Custom Settings, and Custom Labels before deploying Apex classes

---

## Why This Happens

- Apex code references Custom Metadata Types, Custom Settings, and Custom Labels
- Salesforce validates these references during compilation
- Solution: Deploy prerequisites BEFORE Apex code

---

*Deploy prerequisites first to resolve all 270+ compilation errors!*
