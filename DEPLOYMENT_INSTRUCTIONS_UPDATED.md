# Deployment Instructions: Option 5 + Option 8B
## UPDATED - All Fixes Applied & Remaining Items

**Target Org:** Connected Salesforce Org  
**Solution:** Import Management + v3.0 Minimal + Quarterly CFR Automation  
**Last Updated:** February 20, 2026

---

## ✅ Fixes Applied

### Object Metadata Fixes

1. ✅ **Quarterly_Reporting_Period__c**
   - Fixed: Removed `unique` and `externalId` from formula field `Period_Key__c`
   - Fixed: Added `TEXT()` function around picklist in formula
   - Status: Ready to deploy

2. ✅ **Quarterly_KPI_Summary__c**
   - Fixed: Created object metadata file (was missing)
   - Fixed: Removed `required` attribute from MasterDetail field
   - Status: Ready to deploy

3. ✅ **ImportRecord__c**
   - Fixed: Removed actionOverrides referencing flexipage (deploy flexipage separately)
   - Status: Ready to deploy

### Apex Code Fixes

4. ✅ **NZC_ImportRecordService.cls**
   - Fixed: Method signature - changed `getConsumptionMapping(setting.Id)` to `getConsumptionMapping(String.valueOf(setting.Id))`
   - Status: Ready to deploy (after prerequisites)

5. ✅ **NZC_QCFAutomationTest.cls**
   - Fixed: Renamed from `NZC_QuarterlyCarbonFootprintAutomationTest` (was 45 chars, max 40)
   - Status: Ready to deploy

### Prerequisites Copied

6. ✅ **Custom Metadata Types** (5 files copied)
   - ConsumptionSetting__mdt.object
   - ConsumptionMapping__mdt.object
   - ConsumptionGeneralMapping__mdt.object
   - ConsumptionUnitConversion__mdt.object
   - UnitConversionValue__mdt.object

7. ✅ **Custom Settings** (1 file copied)
   - NZCMasterSettings__c.object

8. ✅ **Custom Labels** (1 file copied)
   - CustomLabels.labels

---

## 📋 What's Left to Deploy

### Phase 0: Prerequisites (DEPLOY FIRST!)

**Status:** ✅ Files ready, need to deploy

#### 0.1: Custom Metadata Types
```
✅ Files Ready:
- force-app/main/default/objects/ConsumptionSetting__mdt.object
- force-app/main/default/objects/ConsumptionMapping__mdt.object
- force-app/main/default/objects/ConsumptionGeneralMapping__mdt.object
- force-app/main/default/objects/ConsumptionUnitConversion__mdt.object
- force-app/main/default/objects/UnitConversionValue__mdt.object

Deploy:
Right-click: force-app/main/default/objects (select all __mdt.object files)
→ SFDX: Deploy Source to Org
```

#### 0.2: Custom Settings
```
✅ File Ready:
- force-app/main/default/objects/NZCMasterSettings__c.object

Deploy:
Right-click: force-app/main/default/objects/NZCMasterSettings__c.object
→ SFDX: Deploy Source to Org
```

#### 0.3: Custom Labels
```
✅ File Ready:
- force-app/main/default/labels/CustomLabels.labels

Deploy:
Right-click: force-app/main/default/labels/CustomLabels.labels
→ SFDX: Deploy Source to Org
```

---

### Phase 1: Foundation Components

**Status:** ✅ Files ready, need to deploy

#### 1.1: Custom Objects
```
✅ Files Ready (Fixed):
- force-app/main/default/objects/Quarterly_Reporting_Period__c/Quarterly_Reporting_Period__c.object-meta.xml
- force-app/main/default/objects/Quarterly_KPI_Summary__c/Quarterly_KPI_Summary__c.object-meta.xml
- force-app/main/default/objects/ImportRecord__c/ImportRecord__c.object-meta.xml

Deploy Order:
1. First: Quarterly_Reporting_Period__c (parent object)
2. Second: Quarterly_KPI_Summary__c (child object)
3. Third: ImportRecord__c

Deploy:
Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
→ SFDX: Deploy Source to Org
→ Verify in Object Manager

Right-click: force-app/main/default/objects/Quarterly_KPI_Summary__c
→ SFDX: Deploy Source to Org
→ Verify in Object Manager

Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
→ Verify in Object Manager
```

---

### Phase 2: Apex Code

**Status:** ✅ Files ready, need to deploy (after prerequisites)

#### 2.1: Apex Classes
```
✅ Files Ready (Fixed):
- All Import Management classes (15+ classes)
- NZC_QuarterlyCarbonFootprintAutomation.cls
- NZC_QCFAutomationTest.cls (renamed)
- NZC_ImportRecordService.cls (method signature fixed)

Deploy:
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should compile without errors (if prerequisites deployed)
```

#### 2.2: Apex Triggers
```
✅ Files Ready:
- NZC_ImportRecordTrigger

Deploy:
Right-click: force-app/main/default/triggers
→ SFDX: Deploy Source to Org
```

---

### Phase 3: UI Components

**Status:** ✅ Files ready, need to deploy (after Apex)

#### 3.1: Lightning Web Components (LWC)
```
✅ Files Ready:
- force-app/main/default/lwc/nzc_ImportRecordBatchStart/

Deploy:
Right-click: force-app/main/default/lwc
→ SFDX: Deploy Source to Org
```

#### 3.2: Flexipages
```
✅ Files Ready:
- force-app/main/default/flexipages/Import_Record_Record_Page.flexipage
- force-app/main/default/flexipages/Import_Record_Record_Page.flexipage-meta.xml

Deploy:
Right-click: force-app/main/default/flexipages
→ SFDX: Deploy Source to Org
→ Must deploy AFTER LWC component
```

---

### Phase 4: Option 8B Components

**Status:** ⚠️ Need to create

#### 4.1: Formula Fields on Energy Use Objects
```
⚠️ Need to Create:
- Quarter__c formula on StnryAssetEnrgyUse
- Year__c formula on StnryAssetEnrgyUse
- Quarter__c formula on VehicleAssetEnrgyUse
- Year__c formula on VehicleAssetEnrgyUse

Create in Setup UI:
Setup → Object Manager → StnryAssetEnrgyUse
→ Fields & Relationships → New
→ Create Quarter__c formula:
  CASE(MONTH(EndDate), 
    1, "Q1", 2, "Q1", 3, "Q1",
    4, "Q2", 5, "Q2", 6, "Q2",
    7, "Q3", 8, "Q3", 9, "Q3",
    10, "Q4", 11, "Q4", 12, "Q4",
    "Unknown")
→ Create Year__c formula: YEAR(EndDate)
→ Repeat for VehicleAssetEnrgyUse
```

#### 4.2: Quarter Fields on CFR Objects (If Allowed)
```
⚠️ Test First:
- Try adding Quarter__c (Picklist) to StnryAssetCrbnFtprnt
- Try adding Quarterly_Reporting_Period__c (Lookup) to StnryAssetCrbnFtprnt
- Try adding Is_Quarterly_Record__c (Checkbox) to StnryAssetCrbnFtprnt
- Repeat for VehicleAssetCrbnFtprnt

If Allowed:
→ Create fields in Setup UI
→ Retrieve to force-app

If Not Allowed:
→ Document limitation
→ Use Account-based matching instead
```

#### 4.3: Flows
```
⚠️ Need to Create:
- Create_Quarterly_CFR_From_StnryAssetEnrgyUse
- Create_Quarterly_CFR_From_VehicleAssetEnrgyUse

Create in Setup UI:
Setup → Flows → New Flow
→ Record-Triggered Flow
→ Object: StnryAssetEnrgyUse
→ Trigger: After Create, After Update
→ Entry Condition: EndDate is not null
→ Add elements:
  - Assignment: Calculate Quarter and Year
  - Get Records: Get Quarterly_Reporting_Period__c
  - Get Records: Get emission source
  - Action: Call Apex (NZC_QuarterlyCarbonFootprintAutomation)
→ Activate flow
→ Repeat for VehicleAssetEnrgyUse
```

---

### Phase 5: Configuration (Manual)

**Status:** ⚠️ Need to configure after deployment

#### 5.1: Custom Metadata Records
```
⚠️ Create in Setup:
Setup → Custom Metadata Types
→ Create ConsumptionSetting__mdt records
→ Create ConsumptionMapping__mdt records
→ Create ConsumptionGeneralMapping__mdt records
→ Create ConsumptionUnitConversion__mdt records
```

#### 5.2: Custom Settings Values
```
⚠️ Configure in Setup:
Setup → Custom Settings
→ Configure NZCMasterSettings__c values
```

#### 5.3: Report Types & Reports
```
⚠️ Create in Setup:
Setup → Report Types
→ Create report types:
  - Quarterly KPI Summary with Period
  - Quarterly KPI Summary with Carbon Footprints
  - Quarterly Carbon Footprints (if Option 8B)
  - Platform Comparison
  - YoY Comparison

Setup → Reports
→ Create 5 pre-built reports
```

---

## 🚀 Complete Deployment Sequence

### Step-by-Step (Follow This Order!)

#### Step 1: Deploy Prerequisites (MUST BE FIRST!)
```
1. Custom Metadata Types (5 files)
   Right-click: force-app/main/default/objects (select all __mdt.object files)
   → SFDX: Deploy Source to Org

2. Custom Settings (1 file)
   Right-click: force-app/main/default/objects/NZCMasterSettings__c.object
   → SFDX: Deploy Source to Org

3. Custom Labels (1 file)
   Right-click: force-app/main/default/labels/CustomLabels.labels
   → SFDX: Deploy Source to Org
```

#### Step 2: Deploy Custom Objects
```
1. Quarterly_Reporting_Period__c (parent first)
   Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
   → SFDX: Deploy Source to Org
   → Verify in Object Manager ✅

2. Quarterly_KPI_Summary__c (child second)
   Right-click: force-app/main/default/objects/Quarterly_KPI_Summary__c
   → SFDX: Deploy Source to Org
   → Verify in Object Manager ✅

3. ImportRecord__c
   Right-click: force-app/main/default/objects/ImportRecord__c
   → SFDX: Deploy Source to Org
   → Verify in Object Manager ✅
```

#### Step 3: Deploy Apex Code
```
1. Apex Classes
   Right-click: force-app/main/default/classes
   → SFDX: Deploy Source to Org
   → Should compile without errors ✅

2. Apex Triggers
   Right-click: force-app/main/default/triggers
   → SFDX: Deploy Source to Org
```

#### Step 4: Deploy UI Components
```
1. Lightning Components (LWC)
   Right-click: force-app/main/default/lwc
   → SFDX: Deploy Source to Org

2. Flexipages (after LWC)
   Right-click: force-app/main/default/flexipages
   → SFDX: Deploy Source to Org
```

#### Step 5: Create Option 8B Components (Manual)
```
1. Formula Fields on Energy Use Objects (Setup UI)
2. Quarter Fields on CFR Objects (Setup UI - test first)
3. Flows (Flow Builder)
```

#### Step 6: Configure (Manual)
```
1. Custom Metadata Records (Setup)
2. Custom Settings Values (Setup)
3. Report Types & Reports (Setup)
```

---

## ✅ Deployment Status Checklist

### Prerequisites
- [ ] Custom Metadata Types deployed (5 files)
- [ ] Custom Settings deployed (1 file)
- [ ] Custom Labels deployed (1 file)

### Foundation
- [ ] Quarterly_Reporting_Period__c deployed ✅ (Fixed)
- [ ] Quarterly_KPI_Summary__c deployed ✅ (Fixed)
- [ ] ImportRecord__c deployed ✅ (Fixed)

### Apex Code
- [ ] Apex Classes deployed ✅ (Fixed)
- [ ] Apex Triggers deployed

### UI Components
- [ ] Lightning Components deployed
- [ ] Flexipages deployed ✅ (Fixed)

### Option 8B
- [ ] Formula fields on Energy Use objects created
- [ ] Quarter fields on CFR objects created (if allowed)
- [ ] Flows created and activated

### Configuration
- [ ] Custom Metadata Records created
- [ ] Custom Settings configured
- [ ] Report Types created
- [ ] Reports created

---

## 📊 Summary: What's Left

### ✅ Ready to Deploy (Just Need to Execute)
- Prerequisites (7 files)
- Custom Objects (3 objects - all fixed)
- Apex Classes (all fixed)
- Apex Triggers
- Lightning Components
- Flexipages (fixed)

### ⚠️ Need to Create (Manual)
- Formula fields on Energy Use objects
- Quarter fields on CFR objects (test first)
- Flows for Option 8B
- Custom Metadata Records
- Custom Settings Values
- Report Types & Reports

---

## 🎯 Quick Deploy Commands

### Deploy Everything Ready (Recommended Order)

**Phase 0: Prerequisites**
```
Right-click: force-app/main/default/objects (all __mdt.object + NZCMasterSettings__c.object)
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/labels
→ SFDX: Deploy Source to Org
```

**Phase 1: Objects**
```
Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/objects/Quarterly_KPI_Summary__c
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/objects/ImportRecord__c
→ SFDX: Deploy Source to Org
```

**Phase 2: Apex**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/triggers
→ SFDX: Deploy Source to Org
```

**Phase 3: UI**
```
Right-click: force-app/main/default/lwc
→ SFDX: Deploy Source to Org

Right-click: force-app/main/default/flexipages
→ SFDX: Deploy Source to Org
```

---

## 🆘 Troubleshooting

### Common Errors Fixed
- ✅ Formula field cannot be unique
- ✅ Picklist in formula needs TEXT()
- ✅ MasterDetail cannot have required attribute
- ✅ Method signature mismatch (Id vs String)
- ✅ Test class name too long
- ✅ Missing prerequisites

### If Deployment Fails
1. Check Output panel for specific errors
2. Verify prerequisites are deployed first
3. Deploy in correct order (prerequisites → objects → Apex → UI)
4. Check for missing dependencies

---

## Next Steps After Deployment

1. **Create Option 8B Components** (formula fields, flows)
2. **Configure Custom Metadata** (create records)
3. **Configure Custom Settings** (set values)
4. **Create Reports** (report types and reports)
5. **Run Tests** (verify everything works)
6. **Create Sample Data** (test end-to-end)

---

*All fixes have been applied. Follow the deployment sequence above to deploy successfully!* 🚀
