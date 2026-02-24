# Next Steps After Deploying Apex Classes

## ✅ What's Next: Phase 3 - UI Components

After successfully deploying Apex classes, continue with the following components in order:

---

## Step 1: Deploy Apex Triggers

**Why:** Triggers may reference Apex classes, so deploy them after classes are deployed.

**Deploy:**
```
Right-click: force-app/main/default/triggers
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**Verify:**
- Setup → Apex Triggers
- Should see `NZC_ImportRecordTrigger` (or other triggers)
- No compilation errors

---

## Step 2: Deploy Lightning Web Components (LWC)

**Why:** LWC components reference Apex classes (e.g., `NZC_ImportRecordProcessingController`), so they must be deployed AFTER Apex classes exist.

**Deploy:**
```
Right-click: force-app/main/default/lwc
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**Components to deploy:**
- `nzc_ImportRecordBatchStart` (references `NZC_ImportRecordProcessingController`)

**Verify:**
- Setup → Lightning Components → Lightning Web Components
- Should see `nzc_ImportRecordBatchStart`
- No errors

---

## Step 3: Deploy Flexipages

**Why:** Flexipages reference Lightning Web Components, so they must be deployed AFTER LWC components exist.

**Deploy:**
```
Right-click: force-app/main/default/flexipages
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**Flexipages to deploy:**
- `Import_Record_Record_Page` (references `nzc_ImportRecordBatchStart`)

**Verify:**
- Setup → Object Manager → ImportRecord__c
- Click "Lightning Record Pages"
- Should see `Import Record Record Page`
- Assign to App/Profile as needed

---

## Step 4: Option 8B Components (Manual Creation)

**Status:** ⚠️ These need to be created manually in Salesforce Setup

### 4.1: Formula Fields on Energy Use Objects

**Create formula fields on:**
- `StnryAssetEnrgyUse` → `Quarter__c` (formula)
- `VehicleAssetEnrgyUse` → `Quarter__c` (formula)

**Formula:** Extract quarter from date field
```
CASE(
  MONTH(StartDate__c),
  1, "Q1", 2, "Q1", 3, "Q1",
  4, "Q2", 5, "Q2", 6, "Q2",
  7, "Q3", 8, "Q3", 9, "Q3",
  10, "Q4", 11, "Q4", 12, "Q4",
  ""
)
```

**Steps:**
1. Setup → Object Manager → `StnryAssetEnrgyUse`
2. Fields & Relationships → New
3. Field Type: Formula
4. Return Type: Text
5. Enter formula above
6. Save

### 4.2: Quarter Fields on CFR Objects (If Allowed)

**Test first:** Check if you can add fields to:
- `StnryAssetCrbnFtprnt`
- `VehicleAssetCrbnFtprnt`

**If allowed, create:**
- `Quarter__c` (Picklist: Q1, Q2, Q3, Q4)

**Steps:**
1. Setup → Object Manager → `StnryAssetCrbnFtprnt`
2. Fields & Relationships → New
3. Field Type: Picklist
4. Values: Q1, Q2, Q3, Q4
5. Save

### 4.3: Create Flows

**Create record-triggered flows:**

**Flow 1: Create Quarterly CFR from Stationary Asset Energy Use**
- Object: `StnryAssetEnrgyUse`
- Trigger: After Create, After Update
- Action: Invoke `NZC_QuarterlyCarbonFootprintAutomation.processEnergyUseRecords`

**Flow 2: Create Quarterly CFR from Vehicle Asset Energy Use**
- Object: `VehicleAssetEnrgyUse`
- Trigger: After Create, After Update
- Action: Invoke `NZC_QuarterlyCarbonFootprintAutomation.processEnergyUseRecords`

**Steps:**
1. Setup → Flows → New Flow
2. Choose "Record-Triggered Flow"
3. Configure trigger conditions
4. Add Action → Apex
5. Select `NZC_QuarterlyCarbonFootprintAutomation.processEnergyUseRecords`
6. Map input variables
7. Activate flow

---

## Step 5: Configuration (Manual Setup)

### 5.1: Custom Metadata Records

**Create records for:**
- `ConsumptionSetting__mdt`
- `ConsumptionMapping__mdt`
- `ConsumptionGeneralMapping__mdt`
- `ConsumptionUnitConversion__mdt`
- `UnitConversionValue__mdt`

**Steps:**
1. Setup → Custom Metadata Types
2. Click "Manage Records" for each type
3. Create records as needed for your configuration

### 5.2: Custom Settings Values

**Configure:**
- `NZCMasterSettings__c`

**Steps:**
1. Setup → Custom Settings
2. Click "Manage" next to `NZCMasterSettings__c`
3. Click "New" to create records
4. Set values:
   - `BatchSize__c` (e.g., 200)
   - `EnableLogging__c` (true/false)
   - Other settings as needed

### 5.3: Report Types & Reports

**Create report types:**
- Quarterly KPI Summary reports
- Import Record reports

**Steps:**
1. Setup → Report Types
2. New Custom Report Type
3. Configure relationships
4. Create reports based on report types

---

## 📋 Complete Deployment Checklist

### ✅ Phase 0: Prerequisites (COMPLETED)
- [x] Custom Metadata Types
- [x] Custom Settings
- [x] Custom Labels

### ✅ Phase 1: Objects (COMPLETED)
- [x] Quarterly_Reporting_Period__c
- [x] Quarterly_KPI_Summary__c
- [x] ImportRecord__c
- [x] Energy Use object fields (ImportRecord__c lookups)

### ✅ Phase 2: Apex Code (COMPLETED)
- [x] Apex Classes
- [ ] Apex Triggers ← **NEXT**

### ⏳ Phase 3: UI Components (NEXT)
- [ ] Lightning Web Components (LWC)
- [ ] Flexipages

### ⏳ Phase 4: Option 8B (MANUAL)
- [ ] Formula fields on Energy Use objects
- [ ] Quarter fields on CFR objects (if allowed)
- [ ] Flows (record-triggered)

### ⏳ Phase 5: Configuration (MANUAL)
- [ ] Custom Metadata Records
- [ ] Custom Settings Values
- [ ] Report Types & Reports

---

## 🚀 Quick Command Reference

**Deploy Triggers:**
```
Right-click: force-app/main/default/triggers → SFDX: Deploy Source to Org
```

**Deploy LWC:**
```
Right-click: force-app/main/default/lwc → SFDX: Deploy Source to Org
```

**Deploy Flexipages:**
```
Right-click: force-app/main/default/flexipages → SFDX: Deploy Source to Org
```

---

## ⚠️ Important Notes

1. **Deploy in Order:** Triggers → LWC → Flexipages (each depends on the previous)
2. **Manual Steps:** Option 8B components and Configuration must be done manually in Setup UI
3. **Test After Each Phase:** Verify components work before moving to next phase
4. **Flows Last:** Create flows after all Apex classes and objects are deployed

---

**Next Action: Deploy Apex Triggers!** 🚀
