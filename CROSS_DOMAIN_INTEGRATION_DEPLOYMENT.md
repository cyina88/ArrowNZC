# Cross-Domain Integration Deployment Guide

## Overview

This guide covers the deployment of junction objects that enable cross-domain integration between environmental, social, and governance data in your Salesforce Net Zero Cloud org.

**Date:** February 2026  
**Purpose:** Deploy junction objects for linking Quarterly_KPI_Summary__c to EmployeeDevelopmentSum, DocumentClause, and other NZC objects

---

## 🎯 What's Being Deployed

### Junction Objects

1. **Environmental_Social_Link__c**
   - Links environmental data (Carbon Footprints, Emissions Inventory) to social/governance data (Employee Development, Incidents)
   - Enables many-to-many relationships
   - Stores relationship metadata (allocation percentages, link types)

2. **Quarterly_KPI_Qualitative__c**
   - Links DocumentClause (qualitative KPI responses) to quarterly periods
   - Supports platform-level and group-level qualitative responses
   - Includes submission workflow (Draft → Submitted → Under Review → Approved/Rejected)

3. **Materiality_Impact_Link__c**
   - Links MaterialityTopic to actual performance data
   - Tracks target vs actual values
   - Calculates variance percentages
   - Supports disclosure requirements

---

## 📋 Prerequisites

Before deploying junction objects, ensure:

✅ **Core Objects Deployed:**
- `Quarterly_Reporting_Period__c` ✅ (Already deployed)
- `Quarterly_KPI_Summary__c` ✅ (Already deployed)
- `ImportRecord__c` ✅ (Already deployed)

✅ **NZC Standard Objects Exist:**
- `StnryAssetCrbnFtprnt` (Stationary Asset Carbon Footprint)
- `AnnualEmssnInventory` (Annual Emissions Inventory)
- `EmployeeDevelopmentSum` (Employee Development Summary)
- `OrgIncidentSummary` (Organization Incident Summary)
- `DocumentClause` (Document Clause)
- `MaterialityTopic` (Materiality Topic)

✅ **Permissions:**
- System Administrator profile has access to all objects
- Field-Level Security (FLS) granted for all fields
- Object-Level Security (OLS) granted (Read, Create, Edit, Delete)

---

## 🚀 Deployment Order

### Step 1: Deploy Junction Objects

**Deploy all three junction objects together:**

```bash
# Using VS Code Salesforce Extension
Right-click: force-app/main/default/objects
→ SFDX: Deploy Source to Org
→ Select:
   - Environmental_Social_Link__c
   - Quarterly_KPI_Qualitative__c
   - Materiality_Impact_Link__c
```

**Or using CLI:**
```bash
sfdx force:source:deploy -p force-app/main/default/objects/Environmental_Social_Link__c,force-app/main/default/objects/Quarterly_KPI_Qualitative__c,force-app/main/default/objects/Materiality_Impact_Link__c
```

**Expected Result:**
- ✅ All three objects deployed successfully
- ✅ All fields created
- ✅ Validation rules active
- ✅ Sharing model configured

---

### Step 2: Grant Permissions

#### Object-Level Security

**For System Administrator Profile:**

1. **Setup → Profiles → System Administrator**
2. **Object Settings → Environmental Social Link**
   - ✅ Read ✅ Create ✅ Edit ✅ Delete ✅ View All ✅ Modify All
3. **Object Settings → Quarterly KPI Qualitative Response**
   - ✅ Read ✅ Create ✅ Edit ✅ Delete ✅ View All ✅ Modify All
4. **Object Settings → Materiality Impact Link**
   - ✅ Read ✅ Create ✅ Edit ✅ Delete ✅ View All ✅ Modify All

#### Field-Level Security

**For System Administrator Profile:**

1. **Setup → Profiles → System Administrator**
2. **Object Settings → [Each Junction Object] → Field Permissions**
3. **Grant "Visible" and "Read" access to ALL fields**

**Or deploy Permission Set:**

```bash
# Create permission set metadata (if needed)
# Deploy permission set granting access to all fields
```

---

### Step 3: Verify Deployment

#### Verify Objects Exist

**In Developer Console:**
```apex
// Test 1: Verify objects exist
Schema.DescribeSObjectResult eslDescribe = Environmental_Social_Link__c.sObjectType.getDescribe();
System.debug('Environmental_Social_Link__c exists: ' + eslDescribe.isAccessible());

Schema.DescribeSObjectResult qkpiqDescribe = Quarterly_KPI_Qualitative__c.sObjectType.getDescribe();
System.debug('Quarterly_KPI_Qualitative__c exists: ' + qkpiqDescribe.isAccessible());

Schema.DescribeSObjectResult milDescribe = Materiality_Impact_Link__c.sObjectType.getDescribe();
System.debug('Materiality_Impact_Link__c exists: ' + milDescribe.isAccessible());
```

#### Verify Fields Exist

**In Developer Console:**
```apex
// Test 2: Verify key fields exist
Map<String, Schema.SObjectField> eslFields = Environmental_Social_Link__c.sObjectType.getDescribe().fields.getMap();
System.debug('Carbon_Footprint__c exists: ' + eslFields.containsKey('Carbon_Footprint__c'));
System.debug('Employee_Development_Summary__c exists: ' + eslFields.containsKey('Employee_Development_Summary__c'));
System.debug('Quarterly_KPI_Summary__c exists: ' + eslFields.containsKey('Quarterly_KPI_Summary__c'));
```

#### Test Record Creation

**In Developer Console:**
```apex
// Test 3: Create test records
try {
    // Create Environmental_Social_Link__c
    Environmental_Social_Link__c esl = new Environmental_Social_Link__c(
        Link_Type__c = 'Carbon-Employee',
        Relationship_Strength__c = 'Direct',
        Allocation_Percentage__c = 100.00
    );
    insert esl;
    System.debug('✅ Environmental_Social_Link__c created: ' + esl.Id);
    
    // Create Quarterly_KPI_Qualitative__c (requires Quarterly_Reporting_Period__c)
    // First, get a period
    Quarterly_Reporting_Period__c period = [SELECT Id FROM Quarterly_Reporting_Period__c LIMIT 1];
    
    Quarterly_KPI_Qualitative__c qkpiq = new Quarterly_KPI_Qualitative__c(
        Quarterly_Reporting_Period__c = period.Id,
        Reporting_Level__c = 'Group',
        Submission_Status__c = 'Draft'
    );
    insert qkpiq;
    System.debug('✅ Quarterly_KPI_Qualitative__c created: ' + qkpiq.Id);
    
    // Create Materiality_Impact_Link__c (requires MaterialityTopic)
    // First, get a materiality topic
    MaterialityTopic topic = [SELECT Id FROM MaterialityTopic LIMIT 1];
    
    Materiality_Impact_Link__c mil = new Materiality_Impact_Link__c(
        Materiality_Topic__c = topic.Id,
        Impact_Level__c = 'High',
        Disclosure_Required__c = true,
        Target_Value__c = 100.00,
        Actual_Value__c = 95.00,
        Status__c = 'On Track'
    );
    insert mil;
    System.debug('✅ Materiality_Impact_Link__c created: ' + mil.Id);
    
} catch (Exception e) {
    System.debug('❌ Error: ' + e.getMessage());
}
```

---

## 📊 Object Structure Summary

### Environmental_Social_Link__c

**Purpose:** Link environmental and social/governance data

**Key Fields:**
- `Carbon_Footprint__c` (Lookup: StnryAssetCrbnFtprnt)
- `Annual_Emissions_Inventory__c` (Lookup: AnnualEmssnInventory)
- `Employee_Development_Summary__c` (Lookup: EmployeeDevelopmentSum)
- `Org_Incident_Summary__c` (Lookup: OrgIncidentSummary)
- `Quarterly_Reporting_Period__c` (Lookup: Quarterly_Reporting_Period__c)
- `Quarterly_KPI_Summary__c` (Lookup: Quarterly_KPI_Summary__c)
- `Link_Type__c` (Picklist: Carbon-Employee, Carbon-Incident, Allocation)
- `Relationship_Strength__c` (Picklist: Direct, Indirect, Allocated)
- `Allocation_Percentage__c` (Percent)
- `Notes__c` (Long Text Area)

**Validation Rules:**
- ✅ At least one data object must be populated

---

### Quarterly_KPI_Qualitative__c

**Purpose:** Link DocumentClause to quarterly periods for qualitative KPI responses

**Key Fields:**
- `Quarterly_Reporting_Period__c` (Master-Detail: Quarterly_Reporting_Period__c) *Required*
- `Document_Clause__c` (Lookup: DocumentClause) *Required*
- `KPI_Definition__c` (Lookup: KPI_Definition__c) [Optional - Note: KPI_Definition__c object not yet deployed. This field can be populated after KPI_Definition__c is created.]
- `Platform__c` (Lookup: Account)
- `Reporting_Level__c` (Picklist: Group, Platform)
- `Submission_Status__c` (Picklist: Draft, Submitted, Under Review, Approved, Rejected)
- `Submitted_By__c` (Lookup: User)
- `Submission_Date__c` (DateTime)
- `Reviewer__c` (Lookup: User)
- `Review_Date__c` (Date)
- `Review_Comments__c` (Long Text Area)
- `Include_In_External_Report__c` (Checkbox)

**Validation Rules:**
- ✅ Platform required when Reporting Level = Platform

---

### Materiality_Impact_Link__c

**Purpose:** Link MaterialityTopic to performance data

**Key Fields:**
- `Materiality_Topic__c` (Lookup: MaterialityTopic) *Required*
- `Carbon_Footprint__c` (Lookup: StnryAssetCrbnFtprnt)
- `Annual_Emissions_Inventory__c` (Lookup: AnnualEmssnInventory)
- `Employee_Development_Summary__c` (Lookup: EmployeeDevelopmentSum)
- `Org_Incident_Summary__c` (Lookup: OrgIncidentSummary)
- `Quarterly_KPI_Summary__c` (Lookup: Quarterly_KPI_Summary__c)
- `Impact_Level__c` (Picklist: High, Medium, Low)
- `Disclosure_Required__c` (Checkbox)
- `Target_Value__c` (Number)
- `Actual_Value__c` (Number)
- `Variance_Percent__c` (Formula: (Actual - Target) / Target * 100)
- `Status__c` (Picklist: On Track, At Risk, Off Track)
- `Notes__c` (Long Text Area)

**Validation Rules:**
- ✅ At least one data object must be populated
- ✅ Target Value required when Disclosure Required = true

---

## 🔗 How Junction Objects Enable Cross-Domain Integration

### Example: Linking Employee Development to Quarterly KPIs

**Scenario:** Calculate Total_Employee_Count__c for Q1 2026 from multiple EmployeeDevelopmentSum records

**Without Junction Object:**
- ❌ Cannot link multiple EmployeeDevelopmentSum records to one Quarterly_KPI_Summary__c
- ❌ Cannot aggregate from multiple sources
- ❌ Cannot track which records contribute to which KPIs

**With Environmental_Social_Link__c:**
```
Quarterly_KPI_Summary__c (Q1 2026, Account A)
├── Environmental_Social_Link__c (Link 1)
│   └── Employee_Development_Summary__c → EmployeeDevelopmentSum (IT, Full-Time, Male)
│       └── Allocation_Percentage__c = 12% (150 employees)
├── Environmental_Social_Link__c (Link 2)
│   └── Employee_Development_Summary__c → EmployeeDevelopmentSum (IT, Full-Time, Female)
│       └── Allocation_Percentage__c = 9.6% (120 employees)
├── Environmental_Social_Link__c (Link 3)
│   └── Employee_Development_Summary__c → EmployeeDevelopmentSum (Finance, Full-Time, Male)
│       └── Allocation_Percentage__c = 6.4% (80 employees)
└── ... (many more links)

Total_Employee_Count__c = SUM(All linked EmployeeDevelopmentSum.EmployeeCount) = 1,250 ✅
```

---

### Example: Linking DocumentClause to Quarterly Periods

**Scenario:** Store qualitative response for "Why did headcount increase?" for Q1 2026

**With Quarterly_KPI_Qualitative__c:**
```
Quarterly_Reporting_Period__c (Q1 2026)
├── Quarterly_KPI_Qualitative__c (Response 1)
│   ├── Document_Clause__c → DocumentClause ("Headcount increased due to acquisition")
│   ├── KPI_Definition__c → KPI_Definition__c (HR_01_Total_Headcount)
│   ├── Platform__c → Account (Platform A)
│   ├── Reporting_Level__c = "Platform"
│   └── Submission_Status__c = "Approved"
└── Quarterly_KPI_Qualitative__c (Response 2)
    ├── Document_Clause__c → DocumentClause ("Training hours increased due to new program")
    ├── KPI_Definition__c → KPI_Definition__c (HR_02_Average_Training_Hours)
    ├── Platform__c → Account (Platform A)
    └── Submission_Status__c = "Draft"
```

---

### Example: Linking Materiality Topics to Performance

**Scenario:** Track performance against "Employee Health & Safety" materiality topic

**With Materiality_Impact_Link__c:**
```
MaterialityTopic ("Employee Health & Safety")
├── Materiality_Impact_Link__c (Link 1)
│   ├── Quarterly_KPI_Summary__c → Quarterly_KPI_Summary__c (Q1 2026)
│   ├── Impact_Level__c = "High"
│   ├── Disclosure_Required__c = true
│   ├── Target_Value__c = 0 (zero incidents)
│   ├── Actual_Value__c = 2
│   ├── Variance_Percent__c = -200% (formula)
│   └── Status__c = "Off Track"
└── Materiality_Impact_Link__c (Link 2)
    ├── Org_Incident_Summary__c → OrgIncidentSummary (Q1 2026)
    ├── Impact_Level__c = "High"
    └── Notes__c = "Two minor incidents, both resolved"
```

---

## 🎯 Next Steps After Deployment

### 1. Create Sample Records

**Create test links to verify relationships:**

```apex
// Example: Link EmployeeDevelopmentSum to Quarterly_KPI_Summary__c
Quarterly_Reporting_Period__c period = [SELECT Id FROM Quarterly_Reporting_Period__c WHERE Quarter__c = 'Q1' AND Fiscal_Year__c = 2026 LIMIT 1];
Quarterly_KPI_Summary__c kpiSummary = [SELECT Id FROM Quarterly_KPI_Summary__c WHERE Quarterly_Reporting_Period__c = :period.Id LIMIT 1];
EmployeeDevelopmentSum empDev = [SELECT Id FROM EmployeeDevelopmentSum LIMIT 1];

Environmental_Social_Link__c link = new Environmental_Social_Link__c(
    Quarterly_Reporting_Period__c = period.Id,
    Quarterly_KPI_Summary__c = kpiSummary.Id,
    Employee_Development_Summary__c = empDev.Id,
    Link_Type__c = 'Carbon-Employee',
    Relationship_Strength__c = 'Direct',
    Allocation_Percentage__c = 100.00
);
insert link;
```

---

### 2. Build Flows for Auto-Linking

**Create Flow to automatically create Environmental_Social_Link__c records:**

**Trigger:** When Quarterly_KPI_Summary__c is created or updated

**Logic:**
1. Find related EmployeeDevelopmentSum records (matching Account + Period)
2. Create Environmental_Social_Link__c records for each match
3. Set Allocation_Percentage__c based on employee count

**Estimated Effort:** 8-10 hours

---

### 3. Create Reports

**Standard Reports to Create:**

1. **Cross-Domain KPI Summary Report**
   - Object: Quarterly_KPI_Summary__c
   - Related Lists: Environmental Social Links, Materiality Impact Links
   - Group by: Account, Period

2. **Qualitative Response Status Report**
   - Object: Quarterly_KPI_Qualitative__c
   - Filter: Submission_Status__c = "Draft" or "Under Review"
   - Group by: Platform, Period

3. **Materiality Performance Report**
   - Object: Materiality_Impact_Link__c
   - Filter: Disclosure_Required__c = true
   - Show: Target_Value__c, Actual_Value__c, Variance_Percent__c, Status__c

---

### 4. Update SOLUTION_SUMMARY_ARCHITECTURE.md

**Add section on Cross-Domain Integration:**

- Document junction objects
- Explain many-to-many relationships
- Provide examples of linking patterns
- Update architecture diagrams

---

## ⚠️ Troubleshooting

### Error: "Variable does not exist: Environmental_Social_Link__c"

**Cause:** Object not deployed or permissions not granted

**Fix:**
1. Verify object is deployed: `Setup → Object Manager → Environmental Social Link`
2. Grant Object-Level Security: `Setup → Profiles → System Administrator → Object Settings`
3. Grant Field-Level Security: `Setup → Profiles → System Administrator → Field Permissions`
4. Refresh SObject Definitions: `Command Palette → SFDX: Refresh SObject Definitions`

---

### Error: "No such column 'Carbon_Footprint__c' on entity 'Environmental_Social_Link__c'"

**Cause:** Field not deployed or FLS not granted

**Fix:**
1. Verify field exists: `Setup → Object Manager → Environmental Social Link → Fields & Relationships`
2. Grant FLS: `Setup → Profiles → System Administrator → Field Permissions → Carbon_Footprint__c`
3. Redeploy object if field is missing

---

### Error: Validation Rule Failing

**Cause:** Validation rule requires at least one data object

**Fix:**
- Ensure at least one of these fields is populated:
  - `Carbon_Footprint__c`
  - `Annual_Emissions_Inventory__c`
  - `Employee_Development_Summary__c`
  - `Org_Incident_Summary__c`
  - `Quarterly_KPI_Summary__c` (for Materiality_Impact_Link__c)

---

## 📝 Summary

**What Was Deployed:**
- ✅ Environmental_Social_Link__c (10 fields, 1 validation rule)
- ✅ Quarterly_KPI_Qualitative__c (13 fields, 1 validation rule)
- ✅ Materiality_Impact_Link__c (12 fields, 2 validation rules)

**Total Fields:** 35 fields across 3 objects

**What This Enables:**
- ✅ Many-to-many relationships between Quarterly_KPI_Summary__c and NZC objects
- ✅ Cross-domain integration (Environmental + Social + Governance)
- ✅ Qualitative KPI responses via DocumentClause
- ✅ Materiality topic performance tracking
- ✅ Relationship metadata (allocation percentages, link types, notes)

**Next Steps:**
1. Deploy junction objects ✅
2. Grant permissions ✅
3. Create sample records
4. Build flows for auto-linking
5. Create reports
6. Update documentation

---

**Document Version:** 1.0  
**Date:** February 2026
