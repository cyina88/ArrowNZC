# Complete Deployment Sequence - All Prerequisites

## 🚀 FINAL Deployment Order for Option 5 + Option 8B

**Follow this EXACT order to avoid all dependency errors:**

---

## Phase 0: Prerequisites (DEPLOY FIRST!)

### 0.1: Custom Metadata Types
```
✅ Deploy: force-app/main/default/objects/*__mdt.object files
   - ConsumptionSetting__mdt.object
   - ConsumptionMapping__mdt.object
   - ConsumptionGeneralMapping__mdt.object
   - ConsumptionUnitConversion__mdt.object
   - UnitConversionValue__mdt.object
```

**Why First:** Apex classes reference these types.

**Deploy:**
```
Right-click: force-app/main/default/objects (select all __mdt.object files)
→ SFDX: Deploy Source to Org
```

### 0.2: Custom Settings
```
✅ Deploy: force-app/main/default/objects/NZCMasterSettings__c.object
```

**Why First:** Apex classes reference this custom setting.

**Deploy:**
```
Right-click: force-app/main/default/objects/NZCMasterSettings__c.object
→ SFDX: Deploy Source to Org
```

### 0.3: Custom Labels
```
✅ Deploy: force-app/main/default/labels/CustomLabels.labels
```

**Why First:** Apex classes reference labels (e.g., StagingBatchEmails).

**Deploy:**
```
Right-click: force-app/main/default/labels/CustomLabels.labels
→ SFDX: Deploy Source to Org
```

---

## Phase 1: Foundation Components

### 1. Custom Objects
```
✅ Deploy: force-app/main/default/objects/Quarterly_Reporting_Period__c
✅ Deploy: force-app/main/default/objects/ImportRecord__c
```

**Why After Prerequisites:** Objects may reference Custom Settings.

---

## Phase 2: Apex Code

### 2. Apex Classes
```
✅ Deploy: force-app/main/default/classes
```

**Why After Prerequisites:** Classes reference Custom Metadata Types, Custom Settings, and Labels.

**Includes:**
- Import Management classes
- Option 8B classes (NZC_QuarterlyCarbonFootprintAutomation)
- Test classes (including renamed NZC_QCFAutomationTest)

### 3. Apex Triggers
```
✅ Deploy: force-app/main/default/triggers
```

**Why After Classes:** Triggers may reference Apex classes.

---

## Phase 3: UI Components

### 4. Lightning Web Components (LWC)
```
✅ Deploy: force-app/main/default/lwc
```

**Why After Apex:** LWC components reference Apex classes.

### 5. Flexipages
```
✅ Deploy: force-app/main/default/flexipages
```

**Why After LWC:** Flexipages reference Lightning components.

---

## Phase 4: Configuration (Manual)

### 6. Custom Metadata Records
```
Setup → Custom Metadata Types
→ Create ConsumptionSetting__mdt records
→ Create ConsumptionMapping__mdt records
→ Create ConsumptionGeneralMapping__mdt records
→ Create ConsumptionUnitConversion__mdt records
```

### 7. Custom Settings Values
```
Setup → Custom Settings
→ Configure NZCMasterSettings__c values
```

### 8. Report Types & Reports
```
Setup → Report Types
→ Create report types
→ Create reports
```

---

## ⚡ Quick Deploy Commands

### Step 1: Deploy Prerequisites
```
Right-click: force-app/main/default/objects (all __mdt.object and NZCMasterSettings__c.object)
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/labels/CustomLabels.labels
→ SFDX: Deploy Source to Org
```

### Step 2: Deploy Foundation
```
Right-click: force-app/main/default/objects (ImportRecord__c, Quarterly_Reporting_Period__c)
→ SFDX: Deploy Source to Org
```

### Step 3: Deploy Apex
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should now compile without errors ✅
```

### Step 4: Deploy Triggers
```
Right-click: force-app/main/default/triggers
→ SFDX: Deploy Source to Org
```

### Step 5: Deploy UI
```
Right-click: force-app/main/default/lwc
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/flexipages
→ SFDX: Deploy Source to Org
```

---

## ✅ Verification Checklist

After each phase:

- [ ] Phase 0: Custom Metadata Types deployed
- [ ] Phase 0: Custom Settings deployed
- [ ] Phase 0: Custom Labels deployed
- [ ] Phase 1: Objects deployed
- [ ] Phase 2: Apex classes compile (no errors)
- [ ] Phase 2: Triggers deployed
- [ ] Phase 3: LWC deployed
- [ ] Phase 3: Flexipages deployed

---

## 🆘 Common Errors Fixed

### ✅ Fixed: "Invalid type: ConsumptionSetting__mdt"
→ Deploy Custom Metadata Types first (Phase 0.1)

### ✅ Fixed: "Invalid type: NZCMasterSettings__c"
→ Deploy Custom Settings first (Phase 0.2)

### ✅ Fixed: "External string does not exist: StagingBatchEmails"
→ Deploy Custom Labels first (Phase 0.3)

### ✅ Fixed: "Identifier name is too long"
→ Test class renamed to `NZC_QCFAutomationTest`

### ✅ Fixed: "Unable to find Apex action class"
→ Deploy Apex classes before LWC (Phase 2 before Phase 3)

### ✅ Fixed: "Component not found"
→ Deploy LWC before Flexipages (Phase 3.4 before Phase 3.5)

---

## 📋 Complete Checklist

- [ ] **Phase 0.1:** Custom Metadata Types deployed
- [ ] **Phase 0.2:** Custom Settings deployed
- [ ] **Phase 0.3:** Custom Labels deployed
- [ ] **Phase 1:** Custom Objects deployed
- [ ] **Phase 2:** Apex Classes deployed (no compilation errors)
- [ ] **Phase 2:** Apex Triggers deployed
- [ ] **Phase 3:** Lightning Components deployed
- [ ] **Phase 3:** Flexipages deployed
- [ ] **Phase 4:** Custom Metadata Records created
- [ ] **Phase 4:** Custom Settings configured
- [ ] **Phase 4:** Reports created
- [ ] **Tests:** All tests passing
- [ ] **Data:** Sample data created

---

**Follow this sequence to deploy successfully without errors!** 🚀

*All prerequisites have been copied to force-app/main/default/ - ready to deploy!*
