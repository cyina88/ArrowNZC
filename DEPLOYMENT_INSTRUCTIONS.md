# Deployment Instructions: Option 5 + Option 8B
## Step-by-Step Deployment Guide

**Target Org:** Connected Salesforce Org  
**Solution:** Import Management + v3.0 Minimal + Quarterly CFR Automation

---

## Quick Start: Three Deployment Options

### Option A: VS Code Salesforce Extension (Recommended)

**Prerequisites:**
- VS Code installed
- Salesforce Extension Pack installed
- Connected to target org

**Steps:**

1. **Authorize Org**
   ```
   Command Palette (Cmd+Shift+P / Ctrl+Shift+P)
   → SFDX: Authorize an Org
   → Select target org
   ```

2. **Deploy All Metadata**
   ```
   Right-click on "force-app" folder
   → SFDX: Deploy Source to Org
   → Select "Deploy Source to Org"
   → Monitor deployment in Output panel
   ```

3. **Run Tests**
   ```
   Command Palette
   → SFDX: Run Apex Tests
   → Select test classes to run
   ```

---

### Option B: Change Sets (For Production)

**Steps:**

1. **Create Outbound Change Set**
   - Setup → Deploy → Outbound Change Sets
   - Click "New"
   - Name: "Option 5 + 8B - Quarterly ESG KPI"
   - Description: "Complete solution with Import Management and CFR automation"

2. **Add Components**
   - Click "Add" → Select component type
   - Add all components from deployment checklist
   - Click "Upload" → Select target org

3. **Validate in Target Org**
   - Go to target org
   - Setup → Deploy → Inbound Change Sets
   - Find uploaded change set
   - Click "Validate" (test deployment)

4. **Deploy**
   - After validation succeeds, click "Deploy"
   - Monitor deployment status
   - Review any errors

---

### Option C: Workbench (Alternative)

**Steps:**

1. **Login to Workbench**
   - Go to https://workbench.developerforce.com
   - Login to target org

2. **Deploy Metadata**
   - Migration → Deploy
   - Select metadata zip file
   - Check "Run All Tests"
   - Click "Next" → "Deploy"

---

## ✅ Fixes Applied

### Object Metadata Fixes
- ✅ **Quarterly_Reporting_Period__c**: Fixed formula field (removed unique/externalId, added TEXT() around picklist)
- ✅ **Quarterly_KPI_Summary__c**: Created object file, removed `required` from MasterDetail field
- ✅ **ImportRecord__c**: Removed actionOverrides referencing flexipage

### Apex Code Fixes
- ✅ **NZC_ImportRecordService.cls**: Fixed method signature (Id → String conversion)
- ✅ **NZC_QCFAutomationTest.cls**: Renamed (was too long)

### Prerequisites Ready
- ✅ Custom Metadata Types (5 files copied)
- ✅ Custom Settings (1 file copied)
- ✅ Custom Labels (1 file copied)

---

## Deployment Order (Critical!)

### ⚠️ **MUST Deploy in This Order:**

**Phase 0: Prerequisites (DEPLOY FIRST!)**
1. **Custom Metadata Types** (5 __mdt.object files)
2. **Custom Settings** (NZCMasterSettings__c.object)
3. **Custom Labels** (CustomLabels.labels)

**Phase 1: Foundation**
4. **Custom Objects** (Quarterly_Reporting_Period__c → Quarterly_KPI_Summary__c → ImportRecord__c)

**Phase 2: Apex Code**
5. **Apex Classes** (after prerequisites and objects exist)
6. **Apex Triggers** (after Apex classes exist)

**Phase 3: UI Components**
7. **Lightning Components (LWC)** (after Apex classes exist)
8. **Flexipages** (after LWC components exist)

**Phase 4: Option 8B (Manual)**
9. **Formula Fields** on Energy Use objects (create in Setup UI)
10. **Quarter Fields** on CFR objects (test first, create if allowed)
11. **Flows** (create in Flow Builder)

**Phase 5: Configuration (Manual)**
12. **Custom Metadata Records** (create in Setup)
13. **Custom Settings Values** (configure in Setup)
14. **Report Types & Reports** (create in Setup)

---

## Step-by-Step Deployment

### Step 1: Verify Connection

**Check Org Connection:**
```
Command Palette → SFDX: Show Default Org
```

**If Not Connected:**
```
Command Palette → SFDX: Authorize an Org
→ Select org type (Production/Sandbox)
→ Complete browser login
```

---

### Step 0: Deploy Prerequisites (MUST BE FIRST!)

**⚠️ CRITICAL: Deploy these BEFORE everything else!**

#### 0.1: Custom Metadata Types
```
Right-click: force-app/main/default/objects (select all __mdt.object files)
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**Files:**
- ConsumptionSetting__mdt.object
- ConsumptionMapping__mdt.object
- ConsumptionGeneralMapping__mdt.object
- ConsumptionUnitConversion__mdt.object
- UnitConversionValue__mdt.object

#### 0.2: Custom Settings
```
Right-click: force-app/main/default/objects/NZCMasterSettings__c.object
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

#### 0.3: Custom Labels
```
Right-click: force-app/main/default/labels/CustomLabels.labels
→ SFDX: Deploy Source to Org
→ Wait for ✅ Success
```

**Verify:**
- [ ] Custom Metadata Types visible in Setup
- [ ] Custom Settings visible in Setup
- [ ] Custom Labels visible in Setup

---

### Step 1: Deploy Custom Objects

**✅ Files Ready (All Fixed):**
- `force-app/main/default/objects/Quarterly_Reporting_Period__c/Quarterly_Reporting_Period__c.object-meta.xml` ✅ Fixed
- `force-app/main/default/objects/Quarterly_KPI_Summary__c/Quarterly_KPI_Summary__c.object-meta.xml` ✅ Fixed
- `force-app/main/default/objects/ImportRecord__c/ImportRecord__c.object-meta.xml` ✅ Fixed

**Deploy Order (Important!):**
```
1. First: Quarterly_Reporting_Period__c (parent object)
   Right-click: force-app/main/default/objects/Quarterly_Reporting_Period__c
   → SFDX: Deploy Source to Org
   → Verify in Object Manager ✅

2. Second: Quarterly_KPI_Summary__c (child object - depends on parent)
   Right-click: force-app/main/default/objects/Quarterly_KPI_Summary__c
   → SFDX: Deploy Source to Org
   → Verify in Object Manager ✅

3. Third: ImportRecord__c
   Right-click: force-app/main/default/objects/ImportRecord__c
   → SFDX: Deploy Source to Org
   → Verify in Object Manager ✅
```

**Verify:**
- [ ] Objects visible in Setup → Object Manager
- [ ] No deployment errors
- [ ] Fields visible on objects

---

### Step 2: Deploy Apex Classes

**✅ Files Ready (All Fixed):**
- All Import Management classes (15+ classes)
- NZC_QuarterlyCarbonFootprintAutomation.cls
- NZC_QCFAutomationTest.cls (renamed from NZC_QuarterlyCarbonFootprintAutomationTest)
- NZC_ImportRecordService.cls (method signature fixed)

**Deploy:**
```
Right-click: force-app/main/default/classes
→ SFDX: Deploy Source to Org
→ Should compile without errors ✅ (if prerequisites deployed)
```

**Verify:**
- [ ] Apex classes deployed (no compilation errors)
- [ ] Check Output panel for any warnings

---

### Step 3: Deploy Apex Triggers

**✅ Files Ready:**
- NZC_ImportRecordTrigger

**Deploy:**
```
Right-click: force-app/main/default/triggers
→ SFDX: Deploy Source to Org
```

**Verify:**
- [ ] Trigger deployed successfully
- [ ] Trigger active

---

### Step 4: Deploy Lightning Components (LWC)

**✅ Files Ready:**
- nzc_ImportRecordBatchStart (LWC component)

**Deploy:**
```
Right-click: force-app/main/default/lwc
→ SFDX: Deploy Source to Org
→ Must deploy AFTER Apex classes
```

**Verify:**
- [ ] Lightning component deployed
- [ ] Component visible in Lightning App Builder

---

### Step 5: Deploy Flexipages

**✅ Files Ready (Fixed):**
- Import_Record_Record_Page.flexipage
- Import_Record_Record_Page.flexipage-meta.xml

**Deploy:**
```
Right-click: force-app/main/default/flexipages
→ SFDX: Deploy Source to Org
→ Must deploy AFTER LWC component
```

**Verify:**
- [ ] Flexipage deployed successfully
- [ ] Flexipage visible in Setup

---

### Step 6: Create Option 8B Components (Manual - Setup UI)

**⚠️ Need to Create:**

#### 6.1: Formula Fields on Energy Use Objects
```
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

#### 6.2: Quarter Fields on CFR Objects (Test First)
```
Test in Setup UI:
Setup → Object Manager → StnryAssetCrbnFtprnt
→ Try to create Quarter__c (Picklist: Q1, Q2, Q3, Q4)
→ If allowed: Create field
→ If not allowed: Document limitation, use Account-based matching
→ Repeat for VehicleAssetCrbnFtprnt
```

#### 6.3: Flows
```
Create in Flow Builder:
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

### Step 6: Deploy Reporting Components

**Deploy Report Types:**
- Create report types in Setup → Report Types

**Deploy Reports:**
- Create reports in Setup → Reports

**Deploy:**
- Report types and reports must be created manually in Setup
- Or use Metadata API with report XML files

---

### Step 7: Configure Import Management

**After Deployment:**

1. **Create Custom Metadata Records:**
   - Setup → Custom Metadata Types
   - Create ConsumptionSetting__mdt records
   - Create ConsumptionMapping__mdt records

2. **Configure Custom Settings:**
   - Setup → Custom Settings
   - Configure NZCMasterSettings__c

3. **Test Import Management:**
   - Create test ImportRecord__c record
   - Run batch job
   - Verify Energy Use records created

---

### Step 8: Run Tests

**Run Apex Tests:**
```
Command Palette
→ SFDX: Run Apex Tests
→ Select test classes:
  - NZC_ImportRecordBatchTest
  - NZC_QuarterlyCarbonFootprintAutomationTest
→ Click "Run Tests"
```

**Verify:**
- [ ] All tests pass
- [ ] Code coverage > 75%

---

### Step 9: Post-Deployment Configuration

**Configure Security:**
- Setup → Profiles
- Assign object permissions
- Configure field-level security

**Configure Page Layouts:**
- Assign layouts to profiles
- Verify field visibility

**Create Sample Data:**
- Create Quarterly_Reporting_Period__c records (Q1-Q4 2026)
- Test Quarterly_KPI_Summary__c creation
- Test Import Management

---

## 📋 What's Left to Deploy - Summary

### ✅ Ready to Deploy (Just Execute)
- **Prerequisites:** Custom Metadata Types (5), Custom Settings (1), Custom Labels (1)
- **Custom Objects:** Quarterly_Reporting_Period__c, Quarterly_KPI_Summary__c, ImportRecord__c (all fixed)
- **Apex Classes:** All classes (fixed)
- **Apex Triggers:** NZC_ImportRecordTrigger
- **Lightning Components:** nzc_ImportRecordBatchStart
- **Flexipages:** Import_Record_Record_Page (fixed)

### ⚠️ Need to Create (Manual)
- **Formula Fields:** On Energy Use objects (Setup UI)
- **Quarter Fields:** On CFR objects (test first, Setup UI)
- **Flows:** Option 8B automation flows (Flow Builder)
- **Custom Metadata Records:** Create records in Setup
- **Custom Settings Values:** Configure values in Setup
- **Report Types & Reports:** Create in Setup

---

## Troubleshooting

### ✅ Fixed Errors
- ✅ "Formula field cannot be unique" → Removed unique/externalId from Period_Key__c
- ✅ "Picklist in formula" → Added TEXT() around Quarter__c
- ✅ "MasterDetail cannot have required" → Removed required attribute
- ✅ "Method signature mismatch" → Fixed Id to String conversion
- ✅ "Test class name too long" → Renamed to NZC_QCFAutomationTest
- ✅ "Missing prerequisites" → Copied all Custom Metadata Types, Settings, Labels

### Common Errors
**Error: "Object does not exist"**
→ Deploy custom objects first, then fields

**Error: "Invalid type: ConsumptionMapping__mdt"**
→ Deploy Custom Metadata Types FIRST (Phase 0)

**Error: "Component not found"**
→ Deploy LWC before Flexipages

**Error: "Apex class compilation error"**
→ Deploy prerequisites (CMT, Settings, Labels) before Apex classes

**Error: "Managed package field cannot be modified"**
→ Cannot add fields to managed package objects - use Account-based matching instead

---

## Verification Checklist

### Phase 0: Prerequisites
- [ ] Custom Metadata Types deployed (5 files)
- [ ] Custom Settings deployed (1 file)
- [ ] Custom Labels deployed (1 file)

### Phase 1: Foundation
- [ ] Quarterly_Reporting_Period__c deployed ✅ (Fixed)
- [ ] Quarterly_KPI_Summary__c deployed ✅ (Fixed)
- [ ] ImportRecord__c deployed ✅ (Fixed)

### Phase 2: Apex Code
- [ ] Apex Classes deployed ✅ (Fixed)
- [ ] Apex Triggers deployed
- [ ] No compilation errors

### Phase 3: UI Components
- [ ] Lightning Components deployed
- [ ] Flexipages deployed ✅ (Fixed)

### Phase 4: Option 8B (Manual)
- [ ] Formula fields on Energy Use objects created
- [ ] Quarter fields on CFR objects created (if allowed)
- [ ] Flows created and activated

### Phase 5: Configuration (Manual)
- [ ] Custom Metadata Records created
- [ ] Custom Settings configured
- [ ] Report Types created
- [ ] Reports created

### Final Verification
- [ ] Security configured
- [ ] Tests passing
- [ ] Sample data created successfully

---

## Next Steps

1. **User Training** - Schedule training sessions
2. **Data Migration** - Import historical data
3. **Go-Live Support** - Monitor for issues
4. **Documentation** - Update user guides

---

*Follow these instructions to deploy Option 5 + Option 8B to your connected org. Use VS Code Extension for easiest deployment experience.*
