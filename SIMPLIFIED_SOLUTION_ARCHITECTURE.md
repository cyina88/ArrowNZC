# Simplified Solution Architecture
## Fewer Relationships, Same Quarterly/Annual Aggregations

**Date:** February 2026  
**Purpose:** Simplified version with reduced relationships while maintaining ESG reporting capabilities

---

## 🎯 Simplified Solution Overview

### Current Solution vs. Simplified Solution

| Metric | Current Solution | Simplified Solution | Reduction |
|--------|------------------|---------------------|-----------|
| **Custom Objects** | 6 | 3 | **-50%** |
| **Total Relationships** | 25 | 7 | **-72%** |
| **Master-Detail** | 2 | 1 | **-50%** |
| **Lookups** | 23 | 6 | **-74%** |
| **Junction Objects** | 3 | 0 | **-100%** |

---

## 📊 Simplified Architecture

### Custom Objects: **3** (Down from 6)

1. **ImportRecord__c** (Staging Object)
   - Purpose: Bulk data import
   - Relationships: 0 (unchanged)

2. **Quarterly_Reporting_Period__c** (Foundation Object)
   - Purpose: Define quarterly periods
   - Relationships: 1 (as parent)

3. **Quarterly_KPI_Summary__c** (Summary Object)
   - Purpose: Account-level quarterly KPI aggregation
   - Relationships: 6 (direct lookups, no junction objects)

**Removed Objects:**
- ❌ `Environmental_Social_Link__c` (Junction)
- ❌ `Quarterly_KPI_Qualitative__c` (Junction)
- ❌ `Materiality_Impact_Link__c` (Junction)

---

## 🔗 Simplified Relationships: **7** (Down from 25)

### Relationship Breakdown

#### 1. Quarterly_Reporting_Period__c (1 relationship as parent)

**Master-Detail (Parent):**
- ✅ `Quarterly_KPI_Summary__c` → `Quarterly_Reporting_Period__c` (Master-Detail)

**Total:** 1 relationship

---

#### 2. Quarterly_KPI_Summary__c (6 relationships)

**Master-Detail (Child):**
- ✅ `Quarterly_KPI_Summary__c` → `Quarterly_Reporting_Period__c` (Master-Detail)

**Direct Lookups (Replacing Junction Objects):**
- ✅ `Account__c` → `Account` (Platform/Group)
- ✅ `Related_Carbon_Footprint__c` → `StnryAssetCrbnFtprnt` (Environmental - Primary)
- ✅ `Related_Employee_Development__c` → `EmployeeDevelopmentSum` (Social - Primary)
- ✅ `Related_Incident_Summary__c` → `OrgIncidentSummary` (Governance - Primary)
- ✅ `Related_Document_Clause__c` → `DocumentClause` (Governance - Qualitative)

**Total:** 6 relationships

---

#### 3. ImportRecord__c (0 relationships)

**Unchanged:** No relationships defined

**Total:** 0 relationships

---

## 📋 How Simplified Solution Works

### Strategy: Direct Lookups + Formula Fields + Reports

**Instead of Junction Objects:**
- ❌ No `Environmental_Social_Link__c` (6 relationships saved)
- ❌ No `Quarterly_KPI_Qualitative__c` (7 relationships saved)
- ❌ No `Materiality_Impact_Link__c` (6 relationships saved)

**Use Direct Lookups:**
- ✅ `Quarterly_KPI_Summary__c` has direct lookups to key NZC objects
- ✅ One primary record per domain per quarter
- ✅ Formula fields pull values from linked records

**Use Reports for Aggregation:**
- ✅ Reports aggregate multiple records by Account + Period
- ✅ Cross-domain KPIs calculated in reports
- ✅ Annual aggregations via report grouping

---

## 🎯 Quarterly Aggregations

### How Quarterly Aggregations Work

#### Option 1: Direct Lookup + Formula Fields

**Structure:**
```
Quarterly_KPI_Summary__c (Q1 2026, Platform A)
├── Related_Carbon_Footprint__c → StnryAssetCrbnFtprnt (Primary record)
├── Related_Employee_Development__c → EmployeeDevelopmentSum (Primary record)
├── Related_Incident_Summary__c → OrgIncidentSummary (Primary record)
│
├── Formula Fields:
│   ├── Source_Scope1_Emissions__c = Related_Carbon_Footprint__r.TotScope1EmissionsInTco2e
│   ├── Source_Employee_Count__c = Related_Employee_Development__r.EmployeeCount
│   └── Source_Incident_Count__c = Related_Incident_Summary__r.IncidentCount
│
└── KPI Fields (Manual Entry or Formula):
    ├── Total_Scope1_Emissions_tCO2e__c (manual or formula)
    ├── Total_Employee_Count__c (manual or formula)
    └── Total_Incidents__c (manual or formula)
```

**Limitation:** Only links to **one primary record** per domain. If multiple records exist, must aggregate manually or via reports.

---

#### Option 2: Reports for Multi-Record Aggregation

**Report-Based Aggregation:**
```
Report: Quarterly KPI Summary by Period and Account

Group by:
- Quarterly_Reporting_Period__c
- Account__c

Aggregate:
- SUM(Total_Scope1_Emissions_tCO2e__c)
- SUM(Total_Employee_Count__c)
- SUM(Total_Incidents__c)

Result: Quarterly totals per platform ✅
```

**Annual Aggregation:**
```
Report: Annual KPI Summary

Group by:
- Fiscal_Year__c (from Quarterly_Reporting_Period__c)
- Account__c

Aggregate:
- SUM(Total_Scope1_Emissions_tCO2e__c) across all quarters
- SUM(Total_Employee_Count__c) across all quarters
- SUM(Total_Incidents__c) across all quarters

Result: Annual totals per platform ✅
```

---

## 🔗 Cross-Domain ESG Reporting

### How Cross-Domain Reporting Works Without Junction Objects

#### Method 1: Report Joins via Account + Period

**Report Structure:**
```
Report Type: Quarterly KPI Summary with Related Records

Primary Object: Quarterly_KPI_Summary__c

Related Objects:
- Quarterly Reporting Period (Master-Detail)
- Carbon Footprint (via Related_Carbon_Footprint__c)
- Employee Development Summary (via Related_Employee_Development__c)
- Org Incident Summary (via Related_Incident_Summary__c)
- Document Clause (via Related_Document_Clause__c)

Filter: Quarterly_Reporting_Period__c = Q1 2026

Result: Shows all domains for Q1 2026 ✅
```

---

#### Method 2: Cross-Domain KPIs via Formula Fields

**Formula Fields on Quarterly_KPI_Summary__c:**
```
Emissions_Per_Employee__c (Formula)
= IF(
    ISBLANK(Total_Employee_Count__c) || Total_Employee_Count__c = 0,
    NULL,
    Total_Scope1_Emissions_tCO2e__c / Total_Employee_Count__c
)

Incident_Rate_Per_Energy__c (Formula)
= IF(
    ISBLANK(Total_Energy_Consumption_kWh__c) || Total_Energy_Consumption_kWh__c = 0,
    NULL,
    Total_Incidents__c / (Total_Energy_Consumption_kWh__c / 1000000)
)
```

**Result:** Cross-domain KPIs calculated automatically ✅

---

## ⚠️ Trade-offs of Simplified Solution

### What You Lose

1. **Many-to-Many Relationships**
   - ❌ Cannot link one Carbon Footprint to multiple KPI Summaries
   - ❌ Cannot link one KPI Summary to multiple EmployeeDevelopmentSum records
   - ⚠️ **Workaround:** Link to primary/representative record only

2. **Relationship Metadata**
   - ❌ No allocation percentages
   - ❌ No link types (Carbon-Employee, Carbon-Incident)
   - ❌ No relationship strength tracking
   - ⚠️ **Workaround:** Use Notes field or DocumentClause for context

3. **Qualitative KPI Workflow**
   - ❌ No submission workflow (Draft → Submitted → Approved)
   - ❌ No reviewer tracking
   - ⚠️ **Workaround:** Use DocumentClause directly with standard fields

4. **Materiality Tracking**
   - ❌ No Materiality_Impact_Link__c
   - ❌ No target vs actual variance tracking
   - ⚠️ **Workaround:** Track materiality in reports or separate object

---

### What You Keep

1. **Quarterly Aggregations** ✅
   - Reports group by Quarterly_Reporting_Period__c
   - Formula fields calculate quarterly totals
   - Annual aggregations via report grouping

2. **Annual Aggregations** ✅
   - Reports group by Fiscal_Year__c
   - SUM aggregations across quarters
   - Platform-level and group-level reporting

3. **Cross-Domain Reporting** ✅
   - Reports join via Account + Period
   - Formula fields calculate cross-domain KPIs
   - All domains visible in same report

4. **ESG Reporting** ✅
   - Environmental KPIs (via Carbon Footprint lookup)
   - Social KPIs (via Employee Development lookup)
   - Governance KPIs (via Incident Summary + DocumentClause lookups)

---

## 📊 Comparison Matrix

| Feature | Current Solution | Simplified Solution | Impact |
|---------|------------------|-------------------|--------|
| **Custom Objects** | 6 | 3 | ✅ Simpler |
| **Relationships** | 25 | 7 | ✅ Much simpler |
| **Quarterly Aggregations** | ✅ Yes | ✅ Yes | ✅ Same |
| **Annual Aggregations** | ✅ Yes | ✅ Yes | ✅ Same |
| **Cross-Domain Reporting** | ✅ Yes (via junctions) | ✅ Yes (via reports) | ✅ Same |
| **Many-to-Many Support** | ✅ Yes | ❌ No | ⚠️ Limited |
| **Relationship Metadata** | ✅ Yes | ❌ No | ⚠️ Lost |
| **Qualitative Workflow** | ✅ Yes | ⚠️ Basic | ⚠️ Reduced |
| **Materiality Tracking** | ✅ Yes | ❌ No | ⚠️ Lost |

---

## 🎯 When to Use Simplified Solution

### ✅ Use Simplified Solution When:

1. **Simple Data Model**
   - One primary record per domain per quarter
   - No need for many-to-many relationships
   - No allocation tracking required

2. **Report-Based Aggregations**
   - Comfortable using reports for aggregations
   - Don't need real-time formula calculations
   - Manual aggregation acceptable

3. **Budget Constraints**
   - Want to minimize customizations
   - Lower maintenance overhead
   - Faster deployment

4. **MVP/Pilot Phase**
   - Testing the concept
   - Can add complexity later
   - Quick time-to-market

---

### ❌ Don't Use Simplified Solution When:

1. **Complex Relationships**
   - Need many-to-many (multiple Carbon Footprints per KPI Summary)
   - Need allocation percentages
   - Need relationship metadata

2. **Real-Time Calculations**
   - Need formula fields pulling from multiple sources
   - Need automatic cross-domain KPI calculations
   - Need rollup summaries

3. **Workflow Requirements**
   - Need submission workflows
   - Need approval processes
   - Need reviewer tracking

4. **Materiality Tracking**
   - Need MaterialityTopic performance tracking
   - Need target vs actual variance
   - Need disclosure requirements

---

## 📋 Implementation Steps

### Step 1: Deploy Core Objects (3 objects)

1. **ImportRecord__c** (unchanged)
2. **Quarterly_Reporting_Period__c** (unchanged)
3. **Quarterly_KPI_Summary__c** (enhanced with direct lookups)

---

### Step 2: Add Direct Lookup Fields to Quarterly_KPI_Summary__c

**New Fields:**
```xml
<!-- Environmental Domain -->
<fields>
    <fullName>Related_Carbon_Footprint__c</fullName>
    <label>Related Carbon Footprint</label>
    <type>Lookup</type>
    <referenceTo>StnryAssetCrbnFtprnt</referenceTo>
</fields>

<!-- Social Domain -->
<fields>
    <fullName>Related_Employee_Development__c</fullName>
    <label>Related Employee Development</label>
    <type>Lookup</type>
    <referenceTo>EmployeeDevelopmentSum</referenceTo>
</fields>

<!-- Governance Domain -->
<fields>
    <fullName>Related_Incident_Summary__c</fullName>
    <label>Related Incident Summary</label>
    <type>Lookup</type>
    <referenceTo>OrgIncidentSummary</referenceTo>
</fields>

<fields>
    <fullName>Related_Document_Clause__c</fullName>
    <label>Related Document Clause</label>
    <type>Lookup</type>
    <referenceTo>DocumentClause</referenceTo>
</fields>
```

**Total New Fields:** 4 lookup fields

---

### Step 3: Add Formula Fields for Source Values

**Formula Fields:**
```xml
<!-- Pull from Carbon Footprint -->
<fields>
    <fullName>Source_Scope1_Emissions__c</fullName>
    <label>Source Scope 1 Emissions</label>
    <type>Number</type>
    <formula>Related_Carbon_Footprint__r.TotScope1EmissionsInTco2e</formula>
</fields>

<!-- Pull from Employee Development -->
<fields>
    <fullName>Source_Employee_Count__c</fullName>
    <label>Source Employee Count</label>
    <type>Number</type>
    <formula>Related_Employee_Development__r.EmployeeCount</formula>
</fields>

<!-- Pull from Incident Summary -->
<fields>
    <fullName>Source_Incident_Count__c</fullName>
    <label>Source Incident Count</label>
    <type>Number</type>
    <formula>Related_Incident_Summary__r.IncidentCount</formula>
</fields>
```

**Total New Fields:** 3+ formula fields

---

### Step 4: Create Report Types

**Report Type 1: Quarterly KPI Summary with Related Records**
- Primary: Quarterly_KPI_Summary__c
- Related: Carbon Footprint, Employee Development, Incident Summary, Document Clause

**Report Type 2: Quarterly Aggregation Report**
- Primary: Quarterly_KPI_Summary__c
- Group by: Quarterly_Reporting_Period__c, Account__c
- Aggregate: SUM of KPI fields

**Report Type 3: Annual Aggregation Report**
- Primary: Quarterly_KPI_Summary__c
- Group by: Fiscal_Year__c (from Period), Account__c
- Aggregate: SUM of KPI fields across quarters

---

## ✅ Summary

### Simplified Solution: **3 Objects, 7 Relationships**

**Custom Objects:**
1. ImportRecord__c (0 relationships)
2. Quarterly_Reporting_Period__c (1 relationship as parent)
3. Quarterly_KPI_Summary__c (6 relationships: 1 MD + 5 lookups)

**Relationships:**
- **Master-Detail:** 1 (Quarterly_KPI_Summary__c → Quarterly_Reporting_Period__c)
- **Lookups:** 6 (Account + 4 NZC objects + DocumentClause)

**Reduction:** 72% fewer relationships (25 → 7)

---

### Capabilities Maintained

✅ **Quarterly Aggregations:** Via reports grouping by period  
✅ **Annual Aggregations:** Via reports grouping by fiscal year  
✅ **Cross-Domain Reporting:** Via report joins and formula fields  
✅ **ESG Reporting:** All three domains supported  

### Capabilities Lost

❌ **Many-to-Many Relationships:** Only one-to-one via direct lookups  
❌ **Relationship Metadata:** No allocation percentages or link types  
❌ **Qualitative Workflow:** Basic DocumentClause linking only  
❌ **Materiality Tracking:** Not included  

---

**Recommendation:** Use simplified solution if you have simple data relationships and can accept report-based aggregations. Use current solution if you need many-to-many relationships, relationship metadata, or complex workflows.

---

**Document Version:** 1.0  
**Date:** February 2026
