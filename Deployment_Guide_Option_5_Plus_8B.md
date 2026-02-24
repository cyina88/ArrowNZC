# Deployment Guide: Option 5 + Option 8B
## Import Management + v3.0 Minimal + Quarterly CFR Automation

**Date:** February 11, 2026  
**Target Org:** Connected Salesforce Org  
**Solution:** Complete Automated Quarterly ESG KPI Reporting

---

## Pre-Deployment Checklist

### Environment Verification

- [ ] **Connected to target org** - Verify org connection
- [ ] **Org type confirmed** - Sandbox or Production?
- [ ] **Backup created** - Full org backup before deployment
- [ ] **Deployment window scheduled** - Off-hours preferred
- [ ] **Rollback plan prepared** - Know how to revert if needed

### Prerequisites Verification

- [ ] **Net Zero Cloud installed** - Verify NZC package installed
- [ ] **Import Management package available** - Verify package or source code
- [ ] **User permissions** - Admin access to deploy
- [ ] **API access enabled** - For metadata deployment
- [ ] **Test data available** - Sample data for validation

---

## Deployment Components

### Component 1: v3.0 Minimal Base Architecture

**Custom Objects:**
- [ ] `Quarterly_Reporting_Period__c`
- [ ] `Quarterly_KPI_Summary__c`

**Custom Fields:**
- [ ] 5 fields on Quarterly_Reporting_Period__c
- [ ] 66 fields on Quarterly_KPI_Summary__c
- [ ] 3 Is_Estimated__c fields on NZC objects

**Other Components:**
- [ ] Page layouts
- [ ] Validation rules
- [ ] Security settings (profiles/permission sets)

---

### Component 2: Import Management Solution

**Custom Objects:**
- [ ] `ImportRecord__c`

**Custom Metadata Types:**
- [ ] `ConsumptionSetting__mdt`
- [ ] `ConsumptionMapping__mdt`
- [ ] `ConsumptionGeneralMapping__mdt`

**Custom Settings:**
- [ ] `NZCMasterSettings__c`

**Apex Classes:**
- [ ] `NZC_ImportRecordBatch`
- [ ] `NZC_ImportRecordScheduler`
- [ ] `NZC_ImportRecordManager`
- [ ] `NZC_ImportRecordService`
- [ ] `NZC_ImportRecordDataGateway`
- [ ] `NZC_ImportRecordConstants`
- [ ] `NZC_ImportRecordProcessingController`
- [ ] `NZC_ImportRecord_DataFactory` (test)
- [ ] All test classes

**Apex Triggers:**
- [ ] `NZC_ImportRecordTrigger`

**Lightning Components:**
- [ ] `nzc_ImportRecordBatchStart` (LWC)

**Other:**
- [ ] Custom Lightning page
- [ ] Custom tabs
- [ ] List views

---

### Component 3: Option 8B - Quarterly CFR Automation

**Custom Fields:**
- [ ] Quarter__c formula on StnryAssetEnrgyUse
- [ ] Year__c formula on StnryAssetEnrgyUse
- [ ] Quarter__c formula on VehicleAssetEnrgyUse
- [ ] Year__c formula on VehicleAssetEnrgyUse
- [ ] Quarter__c picklist on StnryAssetCrbnFtprnt (if allowed)
- [ ] Quarterly_Reporting_Period__c lookup on StnryAssetCrbnFtprnt (if allowed)
- [ ] Is_Quarterly_Record__c checkbox on StnryAssetCrbnFtprnt (if allowed)
- [ ] Quarter__c picklist on VehicleAssetCrbnFtprnt (if allowed)
- [ ] Quarterly_Reporting_Period__c lookup on VehicleAssetCrbnFtprnt (if allowed)
- [ ] Is_Quarterly_Record__c checkbox on VehicleAssetCrbnFtprnt (if allowed)

**Flows:**
- [ ] `Create_Quarterly_CFR_From_StnryAssetEnrgyUse`
- [ ] `Create_Quarterly_CFR_From_VehicleAssetEnrgyUse`

**Apex Classes:**
- [ ] `NZC_QuarterlyCarbonFootprintAutomation`
- [ ] `NZC_QuarterlyCarbonFootprintAutomationTest` (test class)

**Invocable Actions:**
- [ ] Apex action for aggregation (in Apex class)

---

### Component 4: Reporting Components

**Report Types:**
- [ ] Quarterly KPI Summary with Period
- [ ] Quarterly KPI Summary with Carbon Footprints
- [ ] Quarterly Carbon Footprints (if Option 8B)
- [ ] Platform Comparison Report
- [ ] YoY Comparison Report

**Reports:**
- [ ] 5 pre-built reports

**Dashboards:**
- [ ] Optional dashboard (if included)

---

## Deployment Methods

### Method 1: Change Sets (Recommended for Production)

**Steps:**

1. **Create Outbound Change Set**
   - Setup → Deploy → Outbound Change Sets
   - Create new change set
   - Name: "Option 5 + 8B - Quarterly ESG KPI Solution"
   - Add all components listed above

2. **Add Components**
   - Add each component type:
     - Custom Objects
     - Custom Fields
     - Apex Classes
     - Apex Triggers
     - Flows
     - Lightning Components
     - Custom Metadata Types
     - Custom Settings
     - Report Types
     - Reports
     - Page Layouts
     - Validation Rules

3. **Validate Dependencies**
   - Check for missing dependencies
   - Add required components
   - Verify all relationships

4. **Upload Change Set**
   - Upload to target org
   - Validate in target org first

5. **Deploy**
   - Deploy to target org
   - Monitor deployment status

---

### Method 2: Salesforce CLI (Recommended for Sandbox)

**Steps:**

1. **Authenticate to Org**
   ```bash
   sf org login web --alias target-org
   ```

2. **Retrieve Metadata**
   ```bash
   sf project retrieve start --source-dir force-app
   ```

3. **Deploy Metadata**
   ```bash
   sf project deploy start --source-dir force-app --target-org target-org
   ```

4. **Run Tests**
   ```bash
   sf apex run test --class-names NZC_ImportRecordBatchTest,NZC_QuarterlyCarbonFootprintAutomationTest --target-org target-org
   ```

---

### Method 3: VS Code / Salesforce Extension

**Steps:**

1. **Authorize Org**
   - Command Palette → SFDX: Authorize an Org
   - Select target org

2. **Deploy Source**
   - Right-click `force-app` folder
   - Select "SFDX: Deploy Source to Org"

3. **Monitor Deployment**
   - Check Output panel for status
   - Review any errors

---

## Deployment Steps

### Phase 1: Deploy Base Architecture (v3.0 Minimal)

**Step 1.1: Deploy Custom Objects**
```
1. Deploy Quarterly_Reporting_Period__c object
2. Deploy Quarterly_KPI_Summary__c object
3. Verify objects created successfully
```

**Step 1.2: Deploy Custom Fields**
```
1. Deploy all fields on Quarterly_Reporting_Period__c
2. Deploy all fields on Quarterly_KPI_Summary__c
3. Deploy Is_Estimated__c fields on NZC objects
4. Verify fields created successfully
```

**Step 1.3: Deploy Page Layouts**
```
1. Deploy Quarterly_Reporting_Period__c layout
2. Deploy Quarterly_KPI_Summary__c layout
3. Assign layouts to profiles
```

**Step 1.4: Deploy Security**
```
1. Create/update profiles
2. Create/update permission sets
3. Configure field-level security
4. Configure object permissions
```

**Step 1.5: Deploy Validation Rules**
```
1. Deploy validation rule on Quarterly_Reporting_Period__c
2. Test validation rule
```

**Verification:**
- [ ] Objects visible in Setup
- [ ] Fields visible on objects
- [ ] Page layouts assigned
- [ ] Security configured
- [ ] Validation rules active

---

### Phase 2: Deploy Import Management

**Step 2.1: Deploy Import Management Package**
```
Option A: Install Managed Package (if available)
- Setup → Installed Packages → Install Package
- Enter package ID or namespace

Option B: Deploy Source Code
- Deploy ImportRecord__c object
- Deploy all Apex classes
- Deploy Apex trigger
- Deploy Lightning component
```

**Step 2.2: Deploy Custom Metadata**
```
1. Deploy ConsumptionSetting__mdt records
2. Deploy ConsumptionMapping__mdt records
3. Deploy ConsumptionGeneralMapping__mdt records
4. Verify metadata records created
```

**Step 2.3: Configure Custom Settings**
```
1. Deploy NZCMasterSettings__c custom setting
2. Configure default values
3. Set up hierarchy (if needed)
```

**Step 2.4: Deploy Lightning Components**
```
1. Deploy nzc_ImportRecordBatchStart LWC
2. Deploy custom Lightning page
3. Add to Lightning App
```

**Step 2.5: Configure Import Management**
```
1. Create ConsumptionSetting__mdt for Quarterly_KPI_Summary__c
2. Create ConsumptionMapping__mdt records
3. Test Import Management batch processing
```

**Verification:**
- [ ] ImportRecord__c object visible
- [ ] Apex classes deployed (no errors)
- [ ] Custom metadata records created
- [ ] Lightning component visible
- [ ] Import Management processes test data

---

### Phase 3: Deploy Option 8B Automation

**Step 3.1: Deploy Formula Fields on Energy Use Objects**
```
1. Add Quarter__c formula to StnryAssetEnrgyUse
2. Add Year__c formula to StnryAssetEnrgyUse
3. Add Quarter__c formula to VehicleAssetEnrgyUse
4. Add Year__c formula to VehicleAssetEnrgyUse
5. Test formulas with sample data
```

**Step 3.2: Deploy Quarter Fields on CFR Objects (If Allowed)**
```
1. Test adding Quarter__c to StnryAssetCrbnFtprnt
   - If allowed: Add field
   - If not allowed: Document limitation, use Account-based matching
2. Test adding Quarterly_Reporting_Period__c lookup
   - If allowed: Add field
   - If not allowed: Skip
3. Repeat for VehicleAssetCrbnFtprnt
```

**Step 3.3: Deploy Apex Classes**
```
1. Deploy NZC_QuarterlyCarbonFootprintAutomation class
2. Deploy test class
3. Run tests (achieve 75%+ coverage)
4. Verify no compilation errors
```

**Step 3.4: Deploy Flows**
```
1. Deploy Create_Quarterly_CFR_From_StnryAssetEnrgyUse flow
2. Deploy Create_Quarterly_CFR_From_VehicleAssetEnrgyUse flow
3. Activate flows
4. Test flows with sample data
```

**Step 3.5: Configure Apex Actions**
```
1. Create invocable action in Apex class
2. Configure flow to call Apex action
3. Test end-to-end automation
```

**Verification:**
- [ ] Formula fields calculate correctly
- [ ] Quarter fields added (or documented if not allowed)
- [ ] Apex classes deployed and tested
- [ ] Flows active and working
- [ ] End-to-end automation tested

---

### Phase 4: Deploy Reporting Components

**Step 4.1: Deploy Report Types**
```
1. Create report type: Quarterly KPI Summary with Period
2. Create report type: Quarterly KPI Summary with Carbon Footprints
3. Create report type: Quarterly Carbon Footprints (if Option 8B)
4. Create report type: Platform Comparison
5. Create report type: YoY Comparison
```

**Step 4.2: Deploy Pre-Built Reports**
```
1. Create Report 1: Quarterly KPI Summary
2. Create Report 2: Intensity Metrics Report
3. Create Report 3: Platform Comparison Report
4. Create Report 4: Quarterly CFR Summary
5. Create Report 5: YoY Comparison Report
```

**Step 4.3: Deploy Lightning Report Formulas**
```
1. Create Emission_Per_FTE__c formula
2. Create Emission_Per_kWh__c formula
3. Create QoQ_Intensity_Variance__c formula
4. Create YoY_Intensity_Variance__c formula
```

**Verification:**
- [ ] Report types visible
- [ ] Reports run successfully
- [ ] Formulas calculate correctly
- [ ] Data displays correctly

---

## Post-Deployment Validation

### Functional Testing

**Test 1: Base Architecture**
- [ ] Create Quarterly_Reporting_Period__c record
- [ ] Create Quarterly_KPI_Summary__c record
- [ ] Verify Master-Detail relationship works
- [ ] Verify validation rules work

**Test 2: Import Management**
- [ ] Create ImportRecord__c record
- [ ] Run Import Management batch
- [ ] Verify Energy Use records created
- [ ] Verify dates split correctly

**Test 3: Option 8B Automation**
- [ ] Create StnryAssetEnrgyUse record with EndDate
- [ ] Verify flow triggers
- [ ] Verify quarterly CFR record created
- [ ] Verify quarter matching works
- [ ] Test with multiple EUR records per quarter

**Test 4: Reporting**
- [ ] Run Quarterly KPI Summary report
- [ ] Run Intensity Metrics report
- [ ] Verify formulas calculate correctly
- [ ] Verify cross-object joins work

---

### Data Validation

**Check 1: Sample Data Creation**
- [ ] Create sample Quarterly_Reporting_Period__c records (Q1-Q4 2026)
- [ ] Create sample Quarterly_KPI_Summary__c records
- [ ] Create sample ImportRecord__c records
- [ ] Run Import Management to create EUR records
- [ ] Verify CFR records created automatically

**Check 2: Quarter Matching**
- [ ] Verify CFR Quarter__c matches KPI Quarter
- [ ] Verify aggregation works correctly
- [ ] Verify multiple EUR records aggregate properly

**Check 3: Reporting**
- [ ] Verify reports show correct data
- [ ] Verify formulas calculate correctly
- [ ] Verify filtering by quarter works

---

## Troubleshooting

### Common Issues

**Issue 1: Managed Package Restrictions**
- **Symptom:** Cannot add Quarter__c field to CFR objects
- **Solution:** Use Account-based matching instead
- **Workaround:** Filter by Account + ReportingYear, match manually

**Issue 2: Apex Deployment Errors**
- **Symptom:** Compilation errors or test failures
- **Solution:** Check for missing dependencies
- **Fix:** Deploy dependencies first, then retry

**Issue 3: Flow Activation Errors**
- **Symptom:** Flow won't activate
- **Solution:** Check for invalid field references
- **Fix:** Update flow to use correct field API names

**Issue 4: Report Type Errors**
- **Symptom:** Cannot create report type
- **Solution:** Verify lookup relationships exist
- **Fix:** Deploy lookup fields first, then report type

---

## Rollback Plan

### If Deployment Fails

**Step 1: Document Current State**
- [ ] Note which components deployed successfully
- [ ] Note which components failed
- [ ] Document error messages

**Step 2: Rollback Options**

**Option A: Delete Deployed Components**
- Delete custom objects (if no data)
- Delete custom fields
- Delete Apex classes
- Delete flows

**Option B: Deactivate Components**
- Deactivate flows
- Deactivate triggers
- Keep objects/fields for data preservation

**Step 3: Fix Issues**
- Address deployment errors
- Fix missing dependencies
- Retry deployment

---

## Deployment Checklist Summary

### Pre-Deployment
- [ ] Environment verified
- [ ] Backup created
- [ ] Prerequisites checked
- [ ] Deployment window scheduled

### Deployment
- [ ] Phase 1: Base Architecture deployed
- [ ] Phase 2: Import Management deployed
- [ ] Phase 3: Option 8B Automation deployed
- [ ] Phase 4: Reporting Components deployed

### Post-Deployment
- [ ] Functional testing completed
- [ ] Data validation completed
- [ ] User training scheduled
- [ ] Documentation updated

---

## Next Steps After Deployment

1. **User Training**
   - Schedule training sessions
   - Provide user guides
   - Create training videos

2. **Data Migration**
   - Import historical data (if needed)
   - Create initial Quarterly_Reporting_Period__c records
   - Set up initial Quarterly_KPI_Summary__c records

3. **Go-Live Support**
   - Monitor for issues
   - Provide on-site support
   - Collect user feedback

4. **Documentation**
   - Update user guides
   - Document any customizations
   - Create troubleshooting guide

---

*Use this deployment guide to systematically deploy Option 5 + Option 8B to your connected org. Follow each phase sequentially and verify success before proceeding to the next phase.*
