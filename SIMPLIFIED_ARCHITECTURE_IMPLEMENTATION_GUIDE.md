# Simplified Architecture Implementation Guide

## 📋 Document Overview

**Architecture:** Simplified Solution (3 Objects, 7 Relationships)  
**Date:** February 2026  
**Purpose:** Complete step-by-step implementation guide for deploying the simplified architecture  
**Estimated Time:** 8-12 hours

---

## 🎯 Implementation Overview

### Architecture Summary

- **Custom Objects:** 3
  - `ImportRecord__c` (Staging)
  - `Quarterly_Reporting_Period__c` (Foundation)
  - `Quarterly_KPI_Summary__c` (Summary - Enhanced)

- **Relationships:** 7
  - 1 Master-Detail
  - 6 Lookups

- **Key Features:**
  - Direct lookups replace junction objects
  - Formula fields for source values
  - Cross-domain KPIs via formulas
  - Report-based aggregations

---

## 📊 Prerequisites

### Required Components

✅ **Salesforce Net Zero Cloud** installed and configured  
✅ **VS Code** with Salesforce Extension Pack  
✅ **SFDX CLI** installed and authenticated  
✅ **System Administrator** access  
✅ **Customize Application** permission  

### Existing Objects (Verify)

- ✅ `ImportRecord__c` - Should already exist
- ✅ `Quarterly_Reporting_Period__c` - Should already exist
- ✅ `Quarterly_KPI_Summary__c` - Should already exist (will be enhanced)

### Standard NZC Objects (Required)

- ✅ `StnryAssetCrbnFtprnt` (Carbon Footprint)
- ✅ `EmployeeDevelopmentSum` (Employee Development Summary)
- ✅ `OrgIncidentSummary` (Organization Incident Summary)
- ✅ `DocumentClause` (Document Clause)
- ✅ `Account` (Platform/Group Accounts)

---

## 🚀 Phase 1: Pre-Deployment Verification

### Step 1.1: Verify Existing Objects

**Action:** Confirm all base objects exist

1. Navigate to **Setup → Object Manager**
2. Search for each object:
   - ✅ `Import Record` (`ImportRecord__c`)
   - ✅ `Quarterly Reporting Period` (`Quarterly_Reporting_Period__c`)
   - ✅ `Quarterly KPI Summary` (`Quarterly_KPI_Summary__c`)

**Expected Result:** All three objects exist

**If Missing:** Deploy base objects first (see `SOLUTION_SUMMARY_ARCHITECTURE.md`)

---

### Step 1.2: Verify Standard NZC Objects

**Action:** Confirm NZC objects are accessible

1. Navigate to **Setup → Object Manager**
2. Search for:
   - ✅ `Carbon Footprint` (`StnryAssetCrbnFtprnt`)
   - ✅ `Employee Development Summary` (`EmployeeDevelopmentSum`)
   - ✅ `Organization Incident Summary` (`OrgIncidentSummary`)
   - ✅ `Document Clause` (`DocumentClause`)

**Expected Result:** All NZC objects exist and are accessible

**If Missing:** Install/configure Net Zero Cloud

---

### Step 1.3: Check Current Quarterly_KPI_Summary__c Fields

**Action:** Document existing fields before enhancement

1. Navigate to **Setup → Object Manager → Quarterly KPI Summary → Fields & Relationships**
2. Note existing fields:
   - `Quarterly_Reporting_Period__c` (Master-Detail)
   - `Account__c` (Lookup)
   - `Summary_Type__c` (Picklist)
   - KPI fields (Total_Scope1_Emissions_tCO2e__c, etc.)

**Expected Result:** Base fields exist

**Documentation:** Take screenshots or notes for reference

---

## 🚀 Phase 2: Deploy Enhanced Quarterly_KPI_Summary__c

### Step 2.1: Review Metadata File

**Action:** Verify the enhanced object metadata

1. Open `force-app/main/default/objects/Quarterly_KPI_Summary__c/Quarterly_KPI_Summary__c.object-meta.xml`
2. Verify new fields are present:
   - `Related_Carbon_Footprint__c` (Lookup)
   - `Related_Employee_Development__c` (Lookup)
   - `Related_Incident_Summary__c` (Lookup)
   - `Related_Document_Clause__c` (Lookup)
   - `Source_Scope1_Emissions__c` (Formula)
   - `Source_Employee_Count__c` (Formula)
   - `Source_Incident_Count__c` (Formula)
   - `Emissions_Per_Employee__c` (Formula)

**Expected Result:** All 8 new fields are in the metadata file

---

### Step 2.2: Deploy Object Metadata

**Action:** Deploy enhanced Quarterly_KPI_Summary__c

**Option A: Using VS Code**

1. Right-click on `force-app/main/default/objects/Quarterly_KPI_Summary__c`
2. Select **SFDX: Deploy Source to Org**
3. Select target org
4. Monitor deployment progress

**Option B: Using CLI**

```bash
# Navigate to project root
cd /Users/ychun/Arrow

# Deploy object
sfdx force:source:deploy \
  -p force-app/main/default/objects/Quarterly_KPI_Summary__c \
  -u <your-org-alias>
```

**Expected Result:**
- ✅ Deployment successful
- ✅ 4 lookup fields created
- ✅ 4 formula fields created

**If Errors:** Check deployment logs and resolve field-level errors

---

### Step 2.3: Verify Deployment

**Action:** Confirm fields were created

1. Navigate to **Setup → Object Manager → Quarterly KPI Summary → Fields & Relationships**
2. Verify new fields exist:
   - ✅ `Related Carbon Footprint` (`Related_Carbon_Footprint__c`)
   - ✅ `Related Employee Development` (`Related_Employee_Development__c`)
   - ✅ `Related Incident Summary` (`Related_Incident_Summary__c`)
   - ✅ `Related Document Clause` (`Related_Document_Clause__c`)
   - ✅ `Source Scope 1 Emissions` (`Source_Scope1_Emissions__c`)
   - ✅ `Source Employee Count` (`Source_Employee_Count__c`)
   - ✅ `Source Incident Count` (`Source_Incident_Count__c`)
   - ✅ `Emissions per Employee` (`Emissions_Per_Employee__c`)

**Expected Result:** All 8 fields visible in Object Manager

---

## 🚀 Phase 3: Configure Permissions

### Step 3.1: Object-Level Permissions

**Action:** Grant access to Quarterly KPI Summary

1. Navigate to **Setup → Profiles → System Administrator**
2. Click **Object Settings**
3. Find **Quarterly KPI Summary**
4. Enable:
   - ✅ Read
   - ✅ Create
   - ✅ Edit
   - ✅ Delete
   - ✅ View All
   - ✅ Modify All

**Repeat for:** All user profiles that need access

---

### Step 3.2: Field-Level Permissions

**Action:** Grant field access

1. In **System Administrator Profile → Object Settings → Quarterly KPI Summary**
2. Click **Field Permissions**
3. For each new field, enable:
   - ✅ Visible
   - ✅ Read Access

**New Fields to Configure:**
- `Related_Carbon_Footprint__c`
- `Related_Employee_Development__c`
- `Related_Incident_Summary__c`
- `Related_Document_Clause__c`
- `Source_Scope1_Emissions__c`
- `Source_Employee_Count__c`
- `Source_Incident_Count__c`
- `Emissions_Per_Employee__c`

**Repeat for:** All user profiles

---

### Step 3.3: Permission Sets (Optional)

**Action:** Create permission sets for specific roles

1. Navigate to **Setup → Permission Sets → New**
2. Create permission sets:
   - `Quarterly_KPI_Viewer` (Read-only)
   - `Quarterly_KPI_Editor` (Read/Write)
   - `Quarterly_KPI_Admin` (Full access)

3. Assign object and field permissions

**Use Case:** Granular access control for different user roles

---

## 🚀 Phase 4: Create Test Data

### Step 4.1: Create Quarterly Reporting Period

**Action:** Create test period

1. Navigate to **Quarterly Reporting Periods** tab
2. Click **New**
3. Fill in:
   - **Fiscal Year:** 2026
   - **Quarter:** Q1
   - **Start Date:** 2026-01-01
   - **End Date:** 2026-03-31
4. Click **Save**

**Expected Result:** Period created with ID

**Note:** Save the Period ID for next steps

---

### Step 4.2: Create Test NZC Records

**Action:** Create test records in NZC objects

**Carbon Footprint:**
1. Navigate to **Carbon Footprints** tab
2. Create record with:
   - **Account:** Test Platform
   - **Total Scope 1 Emissions:** 100.00 tCO2e
3. Save and note ID

**Employee Development Summary:**
1. Navigate to **Employee Development Summaries** tab
2. Create record with:
   - **Account:** Test Platform
   - **Employee Count:** 150
3. Save and note ID

**Incident Summary:**
1. Navigate to **Organization Incident Summaries** tab
2. Create record with:
   - **Account:** Test Platform
   - **Incident Count:** 2
3. Save and note ID

**Document Clause:**
1. Navigate to **Document Clauses** tab
2. Create record with:
   - **Clause Text:** "Test qualitative response"
3. Save and note ID

---

### Step 4.3: Create Quarterly KPI Summary with Links

**Action:** Create test KPI Summary with direct lookups

1. Navigate to **Quarterly KPI Summaries** tab
2. Click **New**
3. Fill in:
   - **Quarterly Reporting Period:** Q1 2026 (from Step 4.1)
   - **Account:** Test Platform
   - **Summary Type:** Combined
   - **Related Carbon Footprint:** [Select from Step 4.2]
   - **Related Employee Development:** [Select from Step 4.2]
   - **Related Incident Summary:** [Select from Step 4.2]
   - **Related Document Clause:** [Select from Step 4.2]
   - **Total Scope 1 Emissions:** 100.00
   - **Total Employee Count:** 150
   - **Total Incidents:** 2
4. Click **Save**

**Expected Result:**
- ✅ Record created
- ✅ Formula fields populated:
  - `Source_Scope1_Emissions__c` = 100.00
  - `Source_Employee_Count__c` = 150
  - `Source_Incident_Count__c` = 2
  - `Emissions_Per_Employee__c` = 0.67 (100/150)

---

## 🚀 Phase 5: Create Report Types

### Step 5.1: Create Cross-Domain Report Type

**Action:** Create report type for cross-domain reporting

1. Navigate to **Setup → Report Types → New Custom Report Type**
2. Configure:
   - **Report Type Label:** Quarterly KPI Summary with Related Records
   - **Report Type Name:** Quarterly_KPI_Summary_With_Related
   - **Primary Object:** Quarterly KPI Summary
   - **Report Type Category:** Other
3. Click **Next**
4. Add Related Objects:
   - ✅ Carbon Footprint (via Related_Carbon_Footprint__c)
   - ✅ Employee Development Summary (via Related_Employee_Development__c)
   - ✅ Organization Incident Summary (via Related_Incident_Summary__c)
   - ✅ Document Clause (via Related_Document_Clause__c)
5. Click **Save**

**Expected Result:** Report type created

---

### Step 5.2: Create Quarterly Aggregation Report

**Action:** Create report for quarterly aggregations

1. Navigate to **Reports & Dashboards → New Report**
2. Select report type: **Quarterly KPI Summary**
3. Configure:
   - **Filter:** `Quarterly Reporting Period.Quarter = Q1 AND Fiscal Year = 2026`
   - **Group by:** `Account`
   - **Columns:**
     - Total Scope 1 Emissions (tCO2e)
     - Total Employee Count
     - Total Incidents
     - Emissions per Employee
   - **Summary:** SUM for numeric fields
4. Click **Run Report**

**Expected Result:** Report shows quarterly totals per platform

---

### Step 5.3: Create Annual Aggregation Report

**Action:** Create report for annual aggregations

1. Navigate to **Reports & Dashboards → New Report**
2. Select report type: **Quarterly KPI Summary**
3. Configure:
   - **Filter:** `Quarterly Reporting Period.Fiscal Year = 2026`
   - **Group by:** `Account`, then `Quarterly Reporting Period.Quarter`
   - **Columns:** Same as Step 5.2
   - **Summary:** SUM for numeric fields
4. Click **Run Report**

**Expected Result:** Report shows annual totals with quarterly breakdown

---

## 🚀 Phase 6: Validation & Testing

### Step 6.1: Test Direct Lookups

**Action:** Verify lookup relationships work

1. Navigate to **Quarterly KPI Summaries** tab
2. Open test record from Step 4.3
3. Verify:
   - ✅ Related records are linked correctly
   - ✅ Related list shows linked records
   - ✅ Can navigate to related records

**Expected Result:** All lookups functional

---

### Step 6.2: Test Formula Fields

**Action:** Verify formula fields calculate correctly

1. Open test Quarterly KPI Summary record
2. Verify formula fields:
   - ✅ `Source_Scope1_Emissions__c` = Value from Carbon Footprint
   - ✅ `Source_Employee_Count__c` = Value from Employee Development
   - ✅ `Source_Incident_Count__c` = Value from Incident Summary
   - ✅ `Emissions_Per_Employee__c` = Calculated correctly

**Expected Result:** All formulas working

**If Errors:** Check formula syntax and field references

---

### Step 6.3: Test Quarterly Aggregation

**Action:** Verify quarterly aggregation works

1. Create multiple Quarterly KPI Summary records for Q1 2026:
   - Platform A: 100 tCO2e, 150 employees
   - Platform B: 200 tCO2e, 200 employees
2. Run quarterly report from Step 5.2
3. Verify:
   - ✅ Report groups by Account
   - ✅ Totals are correct (300 tCO2e, 350 employees)
   - ✅ Cross-domain KPI calculated (Emissions per Employee)

**Expected Result:** Aggregations work correctly

---

### Step 6.4: Test Annual Aggregation

**Action:** Verify annual aggregation works

1. Create Quarterly KPI Summary records for all quarters:
   - Q1 2026: 100 tCO2e
   - Q2 2026: 120 tCO2e
   - Q3 2026: 110 tCO2e
   - Q4 2026: 130 tCO2e
2. Run annual report from Step 5.3
3. Verify:
   - ✅ Report groups by Account and Quarter
   - ✅ Annual totals correct (460 tCO2e)
   - ✅ Quarterly breakdown visible

**Expected Result:** Annual aggregations work correctly

---

## 🚀 Phase 7: User Training & Documentation

### Step 7.1: Create User Guide

**Action:** Document user procedures

Create document covering:
- How to create Quarterly Reporting Periods
- How to link NZC records to Quarterly KPI Summary
- How to enter KPI values
- How to run quarterly/annual reports
- How to interpret cross-domain KPIs

**Location:** Save as `USER_GUIDE_SIMPLIFIED_ARCHITECTURE.md`

---

### Step 7.2: Create Admin Guide

**Action:** Document admin procedures

Create document covering:
- How to deploy updates
- How to add new KPI fields
- How to modify formula fields
- How to troubleshoot common issues

**Location:** Save as `ADMIN_GUIDE_SIMPLIFIED_ARCHITECTURE.md`

---

### Step 7.3: Train Users

**Action:** Conduct user training sessions

1. Schedule training sessions
2. Cover:
   - Architecture overview
   - How to use direct lookups
   - How to create reports
   - Common use cases
3. Provide user guide

**Expected Result:** Users understand simplified architecture

---

## ✅ Post-Implementation Checklist

### Verification Items

- [ ] All 3 custom objects exist
- [ ] All 7 relationships configured
- [ ] All 8 new fields deployed
- [ ] Permissions granted to all profiles
- [ ] Test data created successfully
- [ ] Formula fields working correctly
- [ ] Quarterly reports working
- [ ] Annual reports working
- [ ] Cross-domain KPIs calculating correctly
- [ ] User training completed
- [ ] Documentation created

---

## 🐛 Troubleshooting

### Common Issues

**Issue:** Formula fields not calculating  
**Solution:** Check field references, verify related records exist

**Issue:** Lookup fields not showing related records  
**Solution:** Verify object permissions, check relationship configuration

**Issue:** Reports not grouping correctly  
**Solution:** Verify report type configuration, check filter criteria

**Issue:** Annual aggregation incorrect  
**Solution:** Verify Fiscal Year field, check grouping configuration

---

## 📚 Related Documentation

- `SIMPLIFIED_ARCHITECTURE_DEPLOYMENT.md` - Deployment guide
- `SIMPLIFIED_SOLUTION_ARCHITECTURE.md` - Architecture details
- `SOLUTION_SUMMARY_ARCHITECTURE.md` - Full solution overview
- `CUSTOM_OBJECTS_AND_RELATIONSHIPS_INVENTORY.md` - Object inventory

---

**Document Version:** 1.0  
**Last Updated:** February 2026  
**Estimated Implementation Time:** 8-12 hours
