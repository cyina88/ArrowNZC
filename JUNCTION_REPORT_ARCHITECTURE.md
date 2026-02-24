# Junction Report Architecture: Carbon Footprint → Quarterly KPI Summary

## ✅ **YES - You Can Build Junction Reports**

The current architecture **fully supports** creating reports that join Carbon Footprint records with Quarterly_KPI_Summary__c using the same Quarterly_Reporting_Period__c.

---

## 📊 Current Relationship Structure

### Object Relationships

```
Quarterly_Reporting_Period__c (Parent)
│
├── Quarterly_KPI_Summary__c (Master-Detail)
│   └── Master-Detail: Quarterly_Reporting_Period__c
│
└── Environmental_Social_Link__c (Junction Object)
    ├── Lookup: Quarterly_Reporting_Period__c ⭐
    ├── Lookup: Carbon_Footprint__c → StnryAssetCrbnFtprnt ⭐
    └── Lookup: Quarterly_KPI_Summary__c ⭐
```

**Key Point:** `Environmental_Social_Link__c` is the **junction object** that connects all three objects together!

---

## 🔍 Report Type Options

### Option 1: Report Based on Environmental_Social_Link__c (Recommended)

**Primary Object:** `Environmental_Social_Link__c`

**Related Objects Available:**
- ✅ `StnryAssetCrbnFtprnt` (via `Carbon_Footprint__c` lookup)
- ✅ `Quarterly_KPI_Summary__c` (via `Quarterly_KPI_Summary__c` lookup)
- ✅ `Quarterly_Reporting_Period__c` (via `Quarterly_Reporting_Period__c` lookup)

**Report Structure:**
```
Report Type: Environmental Social Link with Carbon Footprint and KPI Summary

Primary Object: Environmental_Social_Link__c
├── Related Objects:
│   ├── Carbon Footprint (StnryAssetCrbnFtprnt)
│   │   └── Fields: TotScope1EmissionsInTco2e, TotScope2LocBasedEmissions, etc.
│   │
│   ├── Quarterly KPI Summary (Quarterly_KPI_Summary__c)
│   │   └── Fields: Total_Scope1_Emissions_tCO2e__c, Total_Employee_Count__c, etc.
│   │
│   └── Quarterly Reporting Period (Quarterly_Reporting_Period__c)
│       └── Fields: Quarter__c, Fiscal_Year__c, Start_Date__c, End_Date__c
```

**Filter Example:**
```
Filter: Quarterly Reporting Period = "Q1 2026"
Result: Shows all Carbon Footprints and KPI Summaries linked to Q1 2026
```

---

### Option 2: Report Based on Quarterly_KPI_Summary__c

**Primary Object:** `Quarterly_KPI_Summary__c`

**Related Objects Available:**
- ✅ `Quarterly_Reporting_Period__c` (via Master-Detail)
- ✅ `Environmental_Social_Link__c` (via reverse lookup)
- ✅ `StnryAssetCrbnFtprnt` (via Environmental_Social_Link__c → Carbon_Footprint__c)

**Report Structure:**
```
Report Type: Quarterly KPI Summary with Environmental Social Links

Primary Object: Quarterly_KPI_Summary__c
├── Related Objects:
│   ├── Quarterly Reporting Period (Master-Detail)
│   │   └── Fields: Quarter__c, Fiscal_Year__c
│   │
│   └── Environmental Social Links (Related List)
│       └── Carbon Footprint (via Carbon_Footprint__c)
│           └── Fields: TotScope1EmissionsInTco2e, etc.
```

**Filter Example:**
```
Filter: Quarterly Reporting Period.Quarter__c = "Q1" AND Quarterly Reporting Period.Fiscal_Year__c = 2026
Result: Shows KPI Summaries for Q1 2026 with linked Carbon Footprints
```

---

### Option 3: Report Based on Quarterly_Reporting_Period__c

**Primary Object:** `Quarterly_Reporting_Period__c`

**Related Objects Available:**
- ✅ `Quarterly_KPI_Summary__c` (via Master-Detail)
- ✅ `Environmental_Social_Link__c` (via lookup)
- ✅ `StnryAssetCrbnFtprnt` (via Environmental_Social_Link__c → Carbon_Footprint__c)

**Report Structure:**
```
Report Type: Quarterly Reporting Period with KPI Summaries and Carbon Footprints

Primary Object: Quarterly_Reporting_Period__c
├── Related Objects:
│   ├── KPI Summaries (Master-Detail)
│   │   └── Fields: Total_Scope1_Emissions_tCO2e__c, etc.
│   │
│   └── Environmental Social Links (Related List)
│       └── Carbon Footprint (via Carbon_Footprint__c)
│           └── Fields: TotScope1EmissionsInTco2e, etc.
```

---

## 📋 Example Report: Carbon Footprint vs KPI Summary Comparison

### Report Purpose
Compare actual Carbon Footprint emissions with aggregated KPI Summary values for the same quarter.

### Report Configuration

**Report Type:** `Environmental Social Link with Carbon Footprint and KPI Summary`

**Columns:**
1. **Quarterly Reporting Period**
   - Quarter__c
   - Fiscal_Year__c
   - Start_Date__c
   - End_Date__c

2. **Carbon Footprint**
   - Name
   - TotScope1EmissionsInTco2e
   - TotScope2LocBasedEmissions
   - TotScope2MktBasedEmissions

3. **Quarterly KPI Summary**
   - Name
   - Total_Scope1_Emissions_tCO2e__c
   - Total_Scope2_Emissions_tCO2e__c
   - Account__c (Platform)

4. **Environmental Social Link**
   - Link_Type__c
   - Relationship_Strength__c
   - Allocation_Percentage__c

**Filters:**
- `Quarterly_Reporting_Period__c.Quarter__c = "Q1"`
- `Quarterly_Reporting_Period__c.Fiscal_Year__c = 2026`
- `Carbon_Footprint__c != null`
- `Quarterly_KPI_Summary__c != null`

**Grouping:**
- Group by: Quarterly Reporting Period
- Sub-group by: Account (Platform)

---

## ✅ What Works

### ✅ Direct Filtering by Quarterly_Reporting_Period__c

**Report Based on Environmental_Social_Link__c:**
```
Filter: Quarterly_Reporting_Period__c = [Select Q1 2026]
Result: Shows all Carbon Footprints and KPI Summaries for Q1 2026
```

### ✅ Cross-Object Field Access

**You can show fields from all three objects:**
- Carbon Footprint fields (emissions, energy consumption)
- Quarterly KPI Summary fields (aggregated KPIs)
- Quarterly Reporting Period fields (quarter, year, dates)
- Junction object fields (allocation percentage, link type)

### ✅ Related List Reports

**Report Based on Quarterly_KPI_Summary__c:**
- Shows KPI Summary records
- Related List: Environmental Social Links
- Related List: Carbon Footprints (via junction)

---

## ⚠️ Important Considerations

### 1. Junction Object Must Be Populated

**Requirement:** For Carbon Footprint and Quarterly_KPI_Summary__c to appear together in a report, there **must be** an `Environmental_Social_Link__c` record linking them.

**Example:**
```
❌ Without Junction Record:
Carbon Footprint (Q1 2026) exists
Quarterly_KPI_Summary__c (Q1 2026) exists
BUT: No Environmental_Social_Link__c linking them
Result: They won't appear together in a junction report

✅ With Junction Record:
Carbon Footprint (Q1 2026) exists
Quarterly_KPI_Summary__c (Q1 2026) exists
Environmental_Social_Link__c links both to Q1 2026
Result: They appear together in the report ✅
```

### 2. Filtering Strategy

**Best Practice:** Filter by `Quarterly_Reporting_Period__c` on the junction object:

```
Filter on Environmental_Social_Link__c:
- Quarterly_Reporting_Period__c.Quarter__c = "Q1"
- Quarterly_Reporting_Period__c.Fiscal_Year__c = 2026
```

**Alternative:** Filter on Quarterly_KPI_Summary__c (Master-Detail):

```
Filter on Quarterly_KPI_Summary__c:
- Quarterly_Reporting_Period__c.Quarter__c = "Q1"
- Quarterly_Reporting_Period__c.Fiscal_Year__c = 2026
```

### 3. Report Type Creation

**You may need to create a custom Report Type:**

1. **Setup → Report Types → New Custom Report Type**
2. **Primary Object:** `Environmental_Social_Link__c`
3. **Related Objects:**
   - `StnryAssetCrbnFtprnt` (via `Carbon_Footprint__c`)
   - `Quarterly_KPI_Summary__c` (via `Quarterly_KPI_Summary__c`)
   - `Quarterly_Reporting_Period__c` (via `Quarterly_Reporting_Period__c`)

---

## 🎯 Use Cases Enabled

### Use Case 1: Carbon Footprint vs KPI Summary Comparison

**Question:** "Do the Carbon Footprint emissions match the aggregated KPI Summary values?"

**Report:** Environmental Social Link with Carbon Footprint and KPI Summary
- Filter: Q1 2026
- Columns: Carbon Footprint emissions vs KPI Summary emissions
- Identify discrepancies

---

### Use Case 2: Platform-Level Quarterly Analysis

**Question:** "What Carbon Footprints contributed to each Platform's Q1 2026 KPI Summary?"

**Report:** Quarterly KPI Summary with Environmental Social Links
- Filter: Q1 2026
- Group by: Account (Platform)
- Show: Linked Carbon Footprints via Environmental_Social_Link__c

---

### Use Case 3: Allocation Analysis

**Question:** "How are Carbon Footprints allocated across multiple KPI Summaries?"

**Report:** Environmental Social Link with Carbon Footprint and KPI Summary
- Filter: Q1 2026
- Columns: Allocation_Percentage__c, Link_Type__c
- Show: Multiple KPI Summaries linked to same Carbon Footprint

---

## 📊 Report Type Configuration Steps

### Step 1: Create Custom Report Type

1. **Setup → Report Types → New Custom Report Type**
2. **Settings:**
   - Label: `Environmental Social Link with Carbon Footprint and KPI Summary`
   - Developer Name: `Environmental_Social_Link_with_Carbon_Footprint_and_KPI_Summary`
   - Primary Object: `Environmental Social Link`
   - Category: `Custom Reports`

### Step 2: Add Related Objects

1. **Add Related Object:**
   - Object: `Carbon Footprint`
   - Relationship: `Carbon_Footprint__c`
   - Type: `A-B`

2. **Add Related Object:**
   - Object: `Quarterly KPI Summary`
   - Relationship: `Quarterly_KPI_Summary__c`
   - Type: `A-B`

3. **Add Related Object:**
   - Object: `Quarterly Reporting Period`
   - Relationship: `Quarterly_Reporting_Period__c`
   - Type: `A-B`

### Step 3: Save and Deploy

1. **Save Report Type**
2. **Deploy to Production** (if needed)
3. **Grant Access** to profiles/permission sets

---

## ✅ Summary

**Can you build a junction report?** ✅ **YES**

**How?**
1. Use `Environmental_Social_Link__c` as the primary object (or base report on `Quarterly_KPI_Summary__c`)
2. Filter by `Quarterly_Reporting_Period__c` (same quarter)
3. Show fields from Carbon Footprint, KPI Summary, and Reporting Period
4. Create custom Report Type if needed

**Requirements:**
- ✅ Junction records (`Environmental_Social_Link__c`) must exist linking Carbon Footprints to KPI Summaries
- ✅ Both objects must reference the same `Quarterly_Reporting_Period__c`
- ✅ Custom Report Type may need to be created

**Result:** You can create comprehensive reports comparing Carbon Footprint data with Quarterly KPI Summary data for the same reporting period! 🎯

---

**Document Version:** 1.0  
**Date:** February 2026
