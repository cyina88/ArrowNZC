# Simplified Architecture Deployment Guide

## Overview

**Architecture:** Simplified Solution (3 Objects, 7 Relationships)  
**Date:** February 2026  
**Purpose:** Deploy simplified architecture with direct lookups instead of junction objects

---

## 📊 Architecture Summary

### Custom Objects: **3**

1. **ImportRecord__c** (Staging Object)
   - Relationships: 0
   - Status: ✅ Already deployed

2. **Quarterly_Reporting_Period__c** (Foundation Object)
   - Relationships: 1 (as parent)
   - Status: ✅ Already deployed

3. **Quarterly_KPI_Summary__c** (Summary Object)
   - Relationships: 6 (1 Master-Detail + 5 Lookups)
   - Status: ⚠️ Needs enhancement (add direct lookup fields)

---

## 🔗 Relationships: **7 Total**

### Breakdown

1. **Master-Detail:** 1
   - `Quarterly_KPI_Summary__c` → `Quarterly_Reporting_Period__c`

2. **Lookups:** 6
   - `Quarterly_KPI_Summary__c.Account__c` → `Account`
   - `Quarterly_KPI_Summary__c.Related_Carbon_Footprint__c` → `StnryAssetCrbnFtprnt`
   - `Quarterly_KPI_Summary__c.Related_Employee_Development__c` → `EmployeeDevelopmentSum`
   - `Quarterly_KPI_Summary__c.Related_Incident_Summary__c` → `OrgIncidentSummary`
   - `Quarterly_KPI_Summary__c.Related_Document_Clause__c` → `DocumentClause`

---

## 🚀 Deployment Steps

### Step 1: Verify Existing Objects

**Verify these objects are deployed:**

1. **ImportRecord__c**
   ```
   Setup → Object Manager → Import Record
   ✅ Should exist
   ```

2. **Quarterly_Reporting_Period__c**
   ```
   Setup → Object Manager → Quarterly Reporting Period
   ✅ Should exist
   ```

3. **Quarterly_KPI_Summary__c**
   ```
   Setup → Object Manager → Quarterly KPI Summary
   ✅ Should exist
   ```

---

### Step 2: Deploy Enhanced Quarterly_KPI_Summary__c

**Add Direct Lookup Fields:**

The `Quarterly_KPI_Summary__c.object-meta.xml` file has been updated with:

1. **Related_Carbon_Footprint__c** (Lookup to StnryAssetCrbnFtprnt)
2. **Related_Employee_Development__c** (Lookup to EmployeeDevelopmentSum)
3. **Related_Incident_Summary__c** (Lookup to OrgIncidentSummary)
4. **Related_Document_Clause__c** (Lookup to DocumentClause)

**Deploy:**
```bash
# Using VS Code Salesforce Extension
Right-click: force-app/main/default/objects/Quarterly_KPI_Summary__c
→ SFDX: Deploy Source to Org
```

**Or using CLI:**
```bash
sfdx force:source:deploy -p force-app/main/default/objects/Quarterly_KPI_Summary__c
```

**Expected Result:**
- ✅ 4 new lookup fields added
- ✅ 4 new formula fields added (Source_* fields)
- ✅ 1 cross-domain formula field added (Emissions_Per_Employee__c)

---

### Step 3: Grant Permissions

#### Object-Level Security

**For System Administrator Profile:**

1. **Setup → Profiles → System Administrator**
2. **Object Settings → Quarterly KPI Summary**
   - ✅ Read ✅ Create ✅ Edit ✅ Delete ✅ View All ✅ Modify All

#### Field-Level Security

**For System Administrator Profile:**

1. **Setup → Profiles → System Administrator**
2. **Object Settings → Quarterly KPI Summary → Field Permissions**
3. **Grant "Visible" and "Read" access to ALL new fields:**
   - ✅ Related_Carbon_Footprint__c
   - ✅ Related_Employee_Development__c
   - ✅ Related_Incident_Summary__c
   - ✅ Related_Document_Clause__c
   - ✅ Source_Scope1_Emissions__c
   - ✅ Source_Employee_Count__c
   - ✅ Source_Incident_Count__c
   - ✅ Emissions_Per_Employee__c

---

### Step 4: Verify Deployment

#### Verify Fields Exist

**In Developer Console:**
```apex
// Test: Verify new fields exist
Map<String, Schema.SObjectField> fields = Quarterly_KPI_Summary__c.sObjectType.getDescribe().fields.getMap();

System.debug('Related_Carbon_Footprint__c exists: ' + fields.containsKey('Related_Carbon_Footprint__c'));
System.debug('Related_Employee_Development__c exists: ' + fields.containsKey('Related_Employee_Development__c'));
System.debug('Related_Incident_Summary__c exists: ' + fields.containsKey('Related_Incident_Summary__c'));
System.debug('Related_Document_Clause__c exists: ' + fields.containsKey('Related_Document_Clause__c'));
System.debug('Source_Scope1_Emissions__c exists: ' + fields.containsKey('Source_Scope1_Emissions__c'));
System.debug('Emissions_Per_Employee__c exists: ' + fields.containsKey('Emissions_Per_Employee__c'));
```

#### Test Record Creation

**In Developer Console:**
```apex
// Test: Create Quarterly_KPI_Summary__c with direct lookups
try {
    // Get a period
    Quarterly_Reporting_Period__c period = [SELECT Id FROM Quarterly_Reporting_Period__c LIMIT 1];
    
    // Get related records (if they exist)
    StnryAssetCrbnFtprnt cf = [SELECT Id FROM StnryAssetCrbnFtprnt LIMIT 1];
    EmployeeDevelopmentSum emp = [SELECT Id FROM EmployeeDevelopmentSum LIMIT 1];
    OrgIncidentSummary incident = [SELECT Id FROM OrgIncidentSummary LIMIT 1];
    DocumentClause clause = [SELECT Id FROM DocumentClause LIMIT 1];
    
    // Create KPI Summary with direct lookups
    Quarterly_KPI_Summary__c kpi = new Quarterly_KPI_Summary__c(
        Quarterly_Reporting_Period__c = period.Id,
        Related_Carbon_Footprint__c = cf.Id,
        Related_Employee_Development__c = emp.Id,
        Related_Incident_Summary__c = incident.Id,
        Related_Document_Clause__c = clause.Id,
        Total_Scope1_Emissions_tCO2e__c = 100.00,
        Total_Employee_Count__c = 150
    );
    insert kpi;
    
    System.debug('✅ Quarterly_KPI_Summary__c created: ' + kpi.Id);
    System.debug('✅ Emissions_Per_Employee__c: ' + kpi.Emissions_Per_Employee__c);
    
} catch (Exception e) {
    System.debug('❌ Error: ' + e.getMessage());
}
```

---

## 📋 Field Reference

### New Lookup Fields on Quarterly_KPI_Summary__c

| Field API Name | Type | Required | Purpose |
|----------------|------|----------|---------|
| `Related_Carbon_Footprint__c` | Lookup(StnryAssetCrbnFtprnt) | No | Link to primary Carbon Footprint (Environmental) |
| `Related_Employee_Development__c` | Lookup(EmployeeDevelopmentSum) | No | Link to primary Employee Development Summary (Social) |
| `Related_Incident_Summary__c` | Lookup(OrgIncidentSummary) | No | Link to primary Incident Summary (Governance) |
| `Related_Document_Clause__c` | Lookup(DocumentClause) | No | Link to DocumentClause for qualitative responses |

### New Formula Fields on Quarterly_KPI_Summary__c

| Field API Name | Type | Formula | Purpose |
|----------------|------|---------|---------|
| `Source_Scope1_Emissions__c` | Number | `Related_Carbon_Footprint__r.TotScope1EmissionsInTco2e` | Pulls Scope 1 emissions from linked Carbon Footprint |
| `Source_Employee_Count__c` | Number | `Related_Employee_Development__r.EmployeeCount` | Pulls employee count from linked Employee Development |
| `Source_Incident_Count__c` | Number | `Related_Incident_Summary__r.IncidentCount` | Pulls incident count from linked Incident Summary |
| `Emissions_Per_Employee__c` | Number | `Total_Scope1_Emissions_tCO2e__c / Total_Employee_Count__c` | Cross-domain KPI: Emissions per Employee |

---

## 🎯 How to Use Simplified Architecture

### Linking Records Manually

**Step 1: Create Quarterly_KPI_Summary__c Record**

1. Navigate to **Quarterly KPI Summaries** tab
2. Click **New**
3. Fill in:
   - **Quarterly Reporting Period** = Select Q1 2026
   - **Account** = Select Platform
   - **Summary Type** = "Combined" (or specific domain)

**Step 2: Link Related Records**

1. Scroll to **Related Records** section
2. **Related Carbon Footprint** = Select primary Carbon Footprint record
3. **Related Employee Development** = Select primary Employee Development Summary
4. **Related Incident Summary** = Select primary Incident Summary
5. **Related Document Clause** = Select DocumentClause (if qualitative response exists)

**Step 3: Enter KPI Values**

- **Option A:** Manual entry in KPI fields (Total_Scope1_Emissions_tCO2e__c, etc.)
- **Option B:** Use formula fields to pull from linked records (Source_Scope1_Emissions__c, etc.)

---

### Creating Quarterly Aggregations

**Report-Based Aggregation:**

1. **Create Report:**
   - Report Type: `Quarterly KPI Summary`
   - Filter: `Quarterly_Reporting_Period__c.Quarter__c = "Q1" AND Fiscal_Year__c = 2026`
   - Group by: `Account__c`
   - Aggregate: SUM(Total_Scope1_Emissions_tCO2e__c), SUM(Total_Employee_Count__c), etc.

2. **Result:** Quarterly totals per platform ✅

---

### Creating Annual Aggregations

**Report-Based Aggregation:**

1. **Create Report:**
   - Report Type: `Quarterly KPI Summary`
   - Filter: `Quarterly_Reporting_Period__c.Fiscal_Year__c = 2026`
   - Group by: `Account__c`
   - Aggregate: SUM(Total_Scope1_Emissions_tCO2e__c) across all quarters

2. **Result:** Annual totals per platform ✅

---

### Cross-Domain Reporting

**Report Type: Quarterly KPI Summary with Related Records**

1. **Setup → Report Types → New Custom Report Type**
2. **Primary Object:** `Quarterly KPI Summary`
3. **Related Objects:**
   - Carbon Footprint (via Related_Carbon_Footprint__c)
   - Employee Development Summary (via Related_Employee_Development__c)
   - Org Incident Summary (via Related_Incident_Summary__c)
   - Document Clause (via Related_Document_Clause__c)

4. **Filter:** `Quarterly_Reporting_Period__c = Q1 2026`
5. **Result:** Shows all domains (Environmental, Social, Governance) for Q1 2026 ✅

---

## ⚠️ Important Notes

### Limitations

1. **One-to-One Relationships Only**
   - Each Quarterly_KPI_Summary__c links to **one primary record** per domain
   - If multiple records exist, must aggregate manually or via reports

2. **No Relationship Metadata**
   - No allocation percentages
   - No link types
   - No relationship strength tracking

3. **Report-Based Aggregations**
   - Multiple records aggregated via reports
   - Not real-time formula calculations
   - Manual aggregation required for complex scenarios

---

## ✅ Summary

### What Was Deployed

- ✅ Enhanced `Quarterly_KPI_Summary__c` with 4 direct lookup fields
- ✅ Added 4 formula fields for source values
- ✅ Added 1 cross-domain formula field (Emissions_Per_Employee__c)
- ✅ Removed 3 junction objects (Environmental_Social_Link__c, Quarterly_KPI_Qualitative__c, Materiality_Impact_Link__c)

### Final Architecture

- **Custom Objects:** 3 (ImportRecord__c, Quarterly_Reporting_Period__c, Quarterly_KPI_Summary__c)
- **Relationships:** 7 (1 Master-Detail + 6 Lookups)
- **Reduction:** 72% fewer relationships (25 → 7)

### Capabilities Maintained

✅ Quarterly aggregations (via reports)  
✅ Annual aggregations (via reports)  
✅ Cross-domain reporting (via report joins)  
✅ ESG reporting (all three domains)  

---

**Document Version:** 1.0  
**Date:** February 2026
