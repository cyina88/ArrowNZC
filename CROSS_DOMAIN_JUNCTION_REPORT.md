# Cross-Domain Junction Report: Carbon Footprint → Quarterly KPI Summary → DocumentClause

## Question

**Will the current carbon footprint to quarterly KPI summary to document clause proposed relationship allow me to build a junction object report across KPI domains using the same quarterly reporting period?**

---

## ✅ **YES - Cross-Domain Junction Reports Are Supported**

The current architecture **fully supports** building junction reports across Environmental, Social, and Governance KPI domains using the same `Quarterly_Reporting_Period__c`.

---

## 📊 Relationship Architecture

### Complete Relationship Chain

```
Quarterly_Reporting_Period__c (Q1 2026) ⭐ Common Anchor
│
├── Quarterly_KPI_Summary__c (Master-Detail)
│   ├── Summary_Type__c: "Environmental" | "Social" | "Governance" | "Combined"
│   └── Account__c: Platform
│
├── Environmental_Social_Link__c (Junction Object)
│   ├── Quarterly_Reporting_Period__c (Lookup) ⭐
│   ├── Quarterly_KPI_Summary__c (Lookup) ⭐
│   ├── Carbon_Footprint__c → StnryAssetCrbnFtprnt (Environmental Domain)
│   ├── Employee_Development_Summary__c → EmployeeDevelopmentSum (Social Domain)
│   └── Org_Incident_Summary__c → OrgIncidentSummary (Governance Domain)
│
└── Quarterly_KPI_Qualitative__c (Junction Object)
    ├── Quarterly_Reporting_Period__c (Master-Detail) ⭐
    ├── Document_Clause__c → DocumentClause (Governance Domain)
    └── Platform__c → Account
```

**Key Point:** All objects link to the **same `Quarterly_Reporting_Period__c`**, enabling cross-domain reporting! ✅

---

## 🎯 Cross-Domain Report Options

### Option 1: Report Based on Quarterly_Reporting_Period__c (Best for Cross-Domain)

**Primary Object:** `Quarterly_Reporting_Period__c`

**Related Objects Available:**
- ✅ `Quarterly_KPI_Summary__c` (Master-Detail) - Filter by `Summary_Type__c`
- ✅ `Environmental_Social_Link__c` (via lookup)
- ✅ `Quarterly_KPI_Qualitative__c` (Master-Detail)
- ✅ `StnryAssetCrbnFtprnt` (via Environmental_Social_Link__c)
- ✅ `EmployeeDevelopmentSum` (via Environmental_Social_Link__c)
- ✅ `DocumentClause` (via Quarterly_KPI_Qualitative__c)

**Report Structure:**
```
Report Type: Quarterly Reporting Period with All KPI Domains

Primary Object: Quarterly_Reporting_Period__c
├── Filter: Quarter__c = "Q1" AND Fiscal_Year__c = 2026
│
├── Related Objects:
│   ├── KPI Summaries (Master-Detail)
│   │   ├── Filter: Summary_Type__c = "Environmental"
│   │   ├── Filter: Summary_Type__c = "Social"
│   │   └── Filter: Summary_Type__c = "Governance"
│   │
│   ├── Environmental Social Links (Related List)
│   │   ├── Carbon Footprint (Environmental)
│   │   ├── Employee Development Summary (Social)
│   │   └── Org Incident Summary (Governance)
│   │
│   └── Qualitative KPI Responses (Master-Detail)
│       └── Document Clause (Governance)
```

**Filter Example:**
```
Filter: Quarterly_Reporting_Period__c.Quarter__c = "Q1"
AND Quarterly_Reporting_Period__c.Fiscal_Year__c = 2026

Result: Shows ALL domains (Environmental, Social, Governance) for Q1 2026 ✅
```

---

### Option 2: Report Based on Quarterly_KPI_Summary__c (Filter by Domain)

**Primary Object:** `Quarterly_KPI_Summary__c`

**Filter by Domain:**
- `Summary_Type__c = "Environmental"` - Shows Carbon Footprint data
- `Summary_Type__c = "Social"` - Shows Employee Development data
- `Summary_Type__c = "Governance"` - Shows DocumentClause data
- `Summary_Type__c = "Combined"` - Shows all domains

**Related Objects Available:**
- ✅ `Quarterly_Reporting_Period__c` (Master-Detail)
- ✅ `Environmental_Social_Link__c` (via reverse lookup)
- ✅ `Quarterly_KPI_Qualitative__c` (via shared period)

**Report Structure:**
```
Report Type: Quarterly KPI Summary with Cross-Domain Links

Primary Object: Quarterly_KPI_Summary__c
├── Filter: Quarterly_Reporting_Period__c.Quarter__c = "Q1"
├── Filter: Summary_Type__c = "Combined" (or specific domain)
│
└── Related Objects:
    ├── Quarterly Reporting Period (Master-Detail)
    ├── Environmental Social Links (Related List)
    │   ├── Carbon Footprint (Environmental)
    │   └── Employee Development Summary (Social)
    └── Qualitative Responses (via Period)
        └── Document Clause (Governance)
```

---

### Option 3: Report Based on Environmental_Social_Link__c (Junction Object)

**Primary Object:** `Environmental_Social_Link__c`

**Related Objects Available:**
- ✅ `Quarterly_Reporting_Period__c` (Lookup)
- ✅ `Quarterly_KPI_Summary__c` (Lookup)
- ✅ `StnryAssetCrbnFtprnt` (via `Carbon_Footprint__c`)
- ✅ `EmployeeDevelopmentSum` (via `Employee_Development_Summary__c`)
- ✅ `OrgIncidentSummary` (via `Org_Incident_Summary__c`)

**Limitation:** This report type does NOT include DocumentClause directly (must join via Quarterly_Reporting_Period__c).

---

## 📋 Example: Cross-Domain KPI Report

### Report Purpose
Show Environmental, Social, and Governance KPIs for Q1 2026 across all platforms.

### Report Configuration

**Report Type:** `Quarterly Reporting Period with KPI Summaries and Links`

**Primary Object:** `Quarterly_Reporting_Period__c`

**Filters:**
- `Quarter__c = "Q1"`
- `Fiscal_Year__c = 2026`

**Columns:**

#### 1. Quarterly Reporting Period
- Quarter__c
- Fiscal_Year__c
- Start_Date__c
- End_Date__c

#### 2. Environmental Domain (via Quarterly_KPI_Summary__c)
- **KPI Summary Name** (where Summary_Type__c = "Environmental")
- Total_Scope1_Emissions_tCO2e__c
- Total_Scope2_Emissions_tCO2e__c
- Account__c (Platform)

#### 3. Environmental Domain (via Environmental_Social_Link__c)
- **Carbon Footprint Name** (via Carbon_Footprint__c)
- TotScope1EmissionsInTco2e
- TotScope2LocBasedEmissions
- Link_Type__c
- Allocation_Percentage__c

#### 4. Social Domain (via Quarterly_KPI_Summary__c)
- **KPI Summary Name** (where Summary_Type__c = "Social")
- Total_Employee_Count__c
- Average_Training_Hours__c
- Account__c (Platform)

#### 5. Social Domain (via Environmental_Social_Link__c)
- **Employee Development Summary** (via Employee_Development_Summary__c)
- EmployeeCount
- Link_Type__c = "Carbon-Employee"
- Allocation_Percentage__c

#### 6. Governance Domain (via Quarterly_KPI_Summary__c)
- **KPI Summary Name** (where Summary_Type__c = "Governance")
- Total_Incidents__c
- Account__c (Platform)

#### 7. Governance Domain (via Quarterly_KPI_Qualitative__c)
- **Document Clause Name** (via Document_Clause__c)
- ClauseText (qualitative response)
- Submission_Status__c
- Platform__c

**Grouping:**
- Group by: Quarterly Reporting Period
- Sub-group by: Account (Platform)
- Sub-group by: Summary_Type__c (Domain)

---

## ✅ What Works Across Domains

### ✅ Environmental Domain Reporting

**Via Environmental_Social_Link__c:**
- Carbon Footprint records linked to Quarterly_KPI_Summary__c
- Filter by: `Carbon_Footprint__c != null`
- Show: Emissions data, energy consumption

**Via Quarterly_KPI_Summary__c:**
- Filter by: `Summary_Type__c = "Environmental"`
- Show: Aggregated environmental KPIs

---

### ✅ Social Domain Reporting

**Via Environmental_Social_Link__c:**
- EmployeeDevelopmentSum records linked to Quarterly_KPI_Summary__c
- Filter by: `Employee_Development_Summary__c != null`
- Show: Employee count, training hours, diversity metrics

**Via Quarterly_KPI_Summary__c:**
- Filter by: `Summary_Type__c = "Social"`
- Show: Aggregated social KPIs

---

### ✅ Governance Domain Reporting

**Via Quarterly_KPI_Qualitative__c:**
- DocumentClause records linked to Quarterly_Reporting_Period__c
- Filter by: `Document_Clause__c != null`
- Show: Qualitative responses, narrative explanations

**Via Quarterly_KPI_Summary__c:**
- Filter by: `Summary_Type__c = "Governance"`
- Show: Aggregated governance KPIs (incidents, compliance)

---

### ✅ Cross-Domain KPIs

**Example: "Emissions per Employee" (Environmental + Social)**

**Report Based on Environmental_Social_Link__c:**
```
Filter: Quarterly_Reporting_Period__c = Q1 2026
AND Carbon_Footprint__c != null
AND Employee_Development_Summary__c != null

Columns:
- Carbon Footprint: TotScope1EmissionsInTco2e
- Employee Development: EmployeeCount
- Formula: Emissions / Employee Count
```

**Example: "Incident Rate per Energy Unit" (Social + Environmental)**

**Report Based on Environmental_Social_Link__c:**
```
Filter: Quarterly_Reporting_Period__c = Q1 2026
AND Carbon_Footprint__c != null
AND Org_Incident_Summary__c != null

Columns:
- Carbon Footprint: TotEnergyConsumptionInKwh
- Org Incident Summary: IncidentCount
- Formula: Incidents / Energy Consumption
```

---

## ⚠️ Important Considerations

### 1. Junction Records Must Exist

**Requirement:** For objects to appear together in cross-domain reports, junction records must exist:

**Environmental Domain:**
- ✅ `Environmental_Social_Link__c` with `Carbon_Footprint__c` populated

**Social Domain:**
- ✅ `Environmental_Social_Link__c` with `Employee_Development_Summary__c` populated

**Governance Domain:**
- ✅ `Quarterly_KPI_Qualitative__c` with `Document_Clause__c` populated

**All Domains:**
- ✅ All junction records must reference the **same `Quarterly_Reporting_Period__c`**

---

### 2. DocumentClause Link is Indirect

**Relationship Path:**
```
DocumentClause
  ← Quarterly_KPI_Qualitative__c (Master-Detail) →
Quarterly_Reporting_Period__c
  ← (Master-Detail) →
Quarterly_KPI_Summary__c
```

**Impact:**
- DocumentClause links to Quarterly_Reporting_Period__c, not directly to Quarterly_KPI_Summary__c
- To join DocumentClause with Quarterly_KPI_Summary__c, filter by shared period
- Report must use Quarterly_Reporting_Period__c as primary object OR join via period

---

### 3. Report Type Configuration

**You may need to create custom Report Types:**

**Option A: Quarterly Reporting Period as Primary**
```
Primary Object: Quarterly_Reporting_Period__c
Related Objects:
- Quarterly KPI Summary (Master-Detail)
- Environmental Social Link (A-B)
- Quarterly KPI Qualitative Response (Master-Detail)
```

**Option B: Quarterly KPI Summary as Primary**
```
Primary Object: Quarterly_KPI_Summary__c
Related Objects:
- Quarterly Reporting Period (Master-Detail)
- Environmental Social Links (A-B)
- Qualitative Responses (via Period - requires custom report type)
```

---

## 🎯 Use Cases Enabled

### Use Case 1: Complete ESG Dashboard for Q1 2026

**Question:** "Show me Environmental, Social, and Governance KPIs for Q1 2026"

**Report:** Quarterly Reporting Period with All Domains
- Filter: Q1 2026
- Show: All three domains side-by-side
- Group by: Platform

**Result:** ✅ Comprehensive ESG view across all domains

---

### Use Case 2: Cross-Domain KPI Calculation

**Question:** "Calculate Emissions per Employee for Q1 2026"

**Report:** Environmental Social Link with Carbon Footprint and Employee Development
- Filter: Q1 2026
- Filter: Carbon_Footprint__c != null AND Employee_Development_Summary__c != null
- Formula: Emissions / Employee Count

**Result:** ✅ Cross-domain KPI calculated automatically

---

### Use Case 3: Governance Explanations with Environmental Data

**Question:** "Show DocumentClause explanations alongside Carbon Footprint data for Q1 2026"

**Report:** Quarterly Reporting Period with Qualitative Responses and Environmental Links
- Filter: Q1 2026
- Show: DocumentClause (qualitative) + Carbon Footprint (quantitative)

**Result:** ✅ Narrative explanations alongside quantitative data

---

## 📊 Report Type Configuration Steps

### Step 1: Create Custom Report Type for Cross-Domain Reporting

1. **Setup → Report Types → New Custom Report Type**
2. **Settings:**
   - Label: `Quarterly Reporting Period with All KPI Domains`
   - Developer Name: `Quarterly_Reporting_Period_with_All_KPI_Domains`
   - Primary Object: `Quarterly Reporting Period`
   - Category: `Custom Reports`

### Step 2: Add Related Objects

1. **Add Related Object:**
   - Object: `Quarterly KPI Summary`
   - Relationship: `KPI Summaries` (Master-Detail)
   - Type: `A-B`

2. **Add Related Object:**
   - Object: `Environmental Social Link`
   - Relationship: `Quarterly_Reporting_Period__c`
   - Type: `A-B`

3. **Add Related Object:**
   - Object: `Quarterly KPI Qualitative Response`
   - Relationship: `Qualitative_KPI_Responses` (Master-Detail)
   - Type: `A-B`

4. **Add Related Object (via Environmental_Social_Link__c):**
   - Object: `Carbon Footprint`
   - Relationship: `Carbon_Footprint__c`
   - Type: `A-B-C` (through Environmental Social Link)

5. **Add Related Object (via Environmental_Social_Link__c):**
   - Object: `Employee Development Summary`
   - Relationship: `Employee_Development_Summary__c`
   - Type: `A-B-C` (through Environmental Social Link)

6. **Add Related Object (via Quarterly_KPI_Qualitative__c):**
   - Object: `Document Clause`
   - Relationship: `Document_Clause__c`
   - Type: `A-B-C` (through Quarterly KPI Qualitative Response)

### Step 3: Save and Deploy

1. **Save Report Type**
2. **Deploy to Production** (if needed)
3. **Grant Access** to profiles/permission sets

---

## ✅ Summary

### **Can you build cross-domain junction reports?** ✅ **YES**

**How?**
1. Use `Quarterly_Reporting_Period__c` as primary object (best option)
2. Filter by same period (Q1 2026, Q2 2026, etc.)
3. Show fields from all domains:
   - **Environmental:** Carbon Footprint via Environmental_Social_Link__c
   - **Social:** EmployeeDevelopmentSum via Environmental_Social_Link__c
   - **Governance:** DocumentClause via Quarterly_KPI_Qualitative__c
4. Filter Quarterly_KPI_Summary__c by `Summary_Type__c` to show domain-specific summaries

**Requirements:**
- ✅ Junction records must exist (`Environmental_Social_Link__c`, `Quarterly_KPI_Qualitative__c`)
- ✅ All records must reference the **same `Quarterly_Reporting_Period__c`**
- ✅ Custom Report Type may need to be created
- ⚠️ DocumentClause link is indirect (via period, not direct to KPI Summary)

**Result:** You can create comprehensive cross-domain ESG reports showing Environmental, Social, and Governance KPIs for the same quarterly reporting period! 🎯

---

**Document Version:** 1.0  
**Date:** February 2026
