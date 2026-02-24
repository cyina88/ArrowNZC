# Alternative Architecture Analysis
## Master-Detail Child Approach vs. Current Standalone Design

**Date:** February 11, 2026  
**Proposed Change:** Make Quarterly_KPI_Summary__c a child of NZC standard objects instead of standalone

---

## Proposed Alternative Architecture

### Key Changes

1. **Quarterly_KPI_Summary__c becomes Master-Detail child** of:
   - EmployeeDevelopmentSum (for HR KPIs)
   - OrgIncidentSummary (for Governance KPIs)
   - Potentially other NZC objects

2. **Quarterly_Reporting_Period__c becomes a picklist field** on Quarterly_KPI_Summary__c:
   - Values: Q1, Q2, Q3, Q4
   - Year derived from Start_Date__c field on Quarterly_KPI_Summary__c

3. **Use Rollup Summary Fields** on parent objects to aggregate quarterly metrics

---

## Current Architecture (Baseline)

### Structure
```
Quarterly_Reporting_Period__c (Custom Object)
├── Quarter__c (Picklist: Q1-Q4)
├── Fiscal_Year__c (Number)
├── Start_Date__c (Date)
└── End_Date__c (Date)

Quarterly_KPI_Summary__c (Custom Object)
├── Quarterly_Reporting_Period__c (Master-Detail) → Links to period
├── Account__c (Lookup) → Links to Platform/Group
└── 60 KPI fields + 2 formula fields
```

### Relationships
- Quarterly_KPI_Summary__c → Quarterly_Reporting_Period__c (Master-Detail)
- Quarterly_KPI_Summary__c → Account (Lookup)
- Quarterly_KPI_Summary__c is **standalone** (not child of NZC objects)

---

## Proposed Alternative Architecture

### Structure
```
EmployeeDevelopmentSum (NZC Standard Object)
└── Quarterly_KPI_Summary__c (Master-Detail Child)
    ├── Quarter__c (Picklist: Q1, Q2, Q3, Q4)
    ├── Start_Date__c (Date) → Year extracted from this
    ├── Account__c (Lookup) → Platform
    └── HR KPI fields (10 fields)

OrgIncidentSummary (NZC Standard Object)
└── Quarterly_KPI_Summary__c (Master-Detail Child)
    ├── Quarter__c (Picklist: Q1, Q2, Q3, Q4)
    ├── Start_Date__c (Date) → Year extracted from this
    ├── Account__c (Lookup) → Platform
    └── Governance KPI fields (10 fields)

[Other NZC Objects]
└── Quarterly_KPI_Summary__c (Master-Detail Child)
    └── [Domain-specific KPIs]
```

### Rollup Summary Fields on Parents
- EmployeeDevelopmentSum: SUM(KPI_HR_01_Total_Headcount__c) grouped by Quarter
- OrgIncidentSummary: SUM(KPI_Gov_03_Compliance_Violations__c) grouped by Quarter

---

## Critical Analysis

### Issue #1: Multiple Parent Objects Required

**Problem:** The 60 KPIs span **6 different domains**:
- HR (10 KPIs) → Could link to EmployeeDevelopmentSum
- Finance (10 KPIs) → **No obvious NZC parent object**
- InfoSec (10 KPIs) → **No obvious NZC parent object**
- Investment (10 KPIs) → **No obvious NZC parent object**
- Environmental (10 KPIs) → Could link to AnnualEmssnInventory or StnryAssetCrbnFtprnt
- Governance (10 KPIs) → Could link to OrgIncidentSummary

**Impact:** You would need **multiple Master-Detail relationships**, which Salesforce **does not support**. A custom object can only have **one Master-Detail relationship**.

**Workaround Options:**
1. **Create separate child objects** for each domain:
   - Quarterly_KPI_HR__c (child of EmployeeDevelopmentSum)
   - Quarterly_KPI_Finance__c (child of ??? - no parent)
   - Quarterly_KPI_InfoSec__c (child of ??? - no parent)
   - Quarterly_KPI_Investment__c (child of ??? - no parent)
   - Quarterly_KPI_Environmental__c (child of AnnualEmssnInventory)
   - Quarterly_KPI_Governance__c (child of OrgIncidentSummary)

2. **Use Lookup relationships** instead of Master-Detail (loses rollup capability)

3. **Create a single parent object** that links to all domains (defeats the purpose)

---

### Issue #2: Cross-Domain KPIs Cannot Be Aggregated

**Problem:** Some KPIs require data from **multiple domains**:
- **Emissions_Intensity_Per_Revenue__c** = Environmental KPIs ÷ Finance KPIs
- **Energy_Intensity_Per_Employee__c** = Environmental KPIs ÷ HR KPIs

**Impact:** If HR KPIs are on EmployeeDevelopmentSum and Environmental KPIs are on AnnualEmssnInventory, you **cannot create formula fields** that reference both parent objects.

**Workaround:** Use reports or Apex to calculate cross-domain metrics (loses real-time calculation).

---

### Issue #3: Platform Identification Complexity

**Current Design:**
- Quarterly_KPI_Summary__c has direct Lookup to Account
- Platform is explicit and clear

**Proposed Design:**
- Platform comes from parent object's Account relationship
- EmployeeDevelopmentSum → SubsidiaryAccountId → Account
- OrgIncidentSummary → SubsidiaryAccountId → Account
- **But:** Finance, InfoSec, Investment KPIs have **no parent object** → **no Account link**

**Impact:** Platform identification becomes inconsistent across domains.

---

### Issue #4: Quarterly Period Management

**Current Design:**
- Quarterly_Reporting_Period__c is a **reusable object**
- Create once per quarter, link many KPI summaries
- Period dates are **centralized** and **consistent**

**Proposed Design:**
- Quarter is a picklist on each child record
- Year comes from Start_Date__c on each record
- **Risk:** Inconsistent dates across records
- **Risk:** No single source of truth for period boundaries

**Example Problem:**
```
Record 1: Start_Date__c = 2026-01-01, Quarter__c = Q1
Record 2: Start_Date__c = 2026-01-15, Quarter__c = Q1
Record 3: Start_Date__c = 2026-04-01, Quarter__c = Q2

Which date is the "official" Q1 start? No way to enforce consistency.
```

---

### Issue #5: Rollup Summary Limitations

**Salesforce Rollup Summary Field Constraints:**
1. **Only aggregates from child to parent** (not across siblings)
2. **Cannot group by formula fields** (Quarter__c + Year from Start_Date__c = formula)
3. **Cannot filter by date ranges** (Start_Date__c filtering not supported)
4. **Limited aggregation functions** (SUM, COUNT, MIN, MAX only)

**Impact:** You **cannot** create rollup summaries that:
- Group by Quarter (picklist) + Year (from Start_Date__c)
- Filter by date range (e.g., "Q1 2026" = Start_Date__c between Jan 1 and Mar 31)
- Calculate averages or percentages (requires COUNT + SUM, then formula)

**Workaround:** Use Apex or Flows to calculate quarterly aggregations (adds complexity).

---

## Pros of Alternative Approach

### ✅ Pro #1: Leverages Native Rollup Summary Fields

**Benefit:** 
- Rollup summary fields are **automatically calculated** by Salesforce
- **No Apex/Flow code needed** for basic aggregations
- **Real-time updates** when child records change

**Example:**
```
EmployeeDevelopmentSum
└── Rollup: SUM(Quarterly_KPI_Summary__c.KPI_HR_01_Total_Headcount__c)
    → Automatically sums all child records
```

**Reality Check:** 
- ⚠️ Only works if all KPIs map to a single parent object
- ⚠️ Cannot group by Quarter + Year (rollup limitation)
- ⚠️ Still need Apex/Flow for quarterly grouping

---

### ✅ Pro #2: Tighter Integration with NZC Objects

**Benefit:**
- KPIs are **directly linked** to source data (EmployeeDevelopmentSum, OrgIncidentSummary)
- **Easier to trace** KPI values back to source records
- **Better data lineage** and audit trail

**Example:**
```
EmployeeDevelopmentSum (Annual HR Summary)
└── Quarterly_KPI_Summary__c (Q1 HR KPIs)
    └── Can see which annual summary this quarter belongs to
```

**Reality Check:**
- ⚠️ Not all KPIs have source records (Finance, InfoSec, Investment)
- ⚠️ Some KPIs are **calculated** from multiple sources
- ⚠️ Annual summaries may not exist for all platforms/periods

---

### ✅ Pro #3: Fewer Custom Objects

**Benefit:**
- Eliminates Quarterly_Reporting_Period__c custom object
- **Simpler data model** (one less object to manage)
- **Lower maintenance** overhead

**Reality Check:**
- ⚠️ But may need **multiple child objects** (one per domain)
- ⚠️ Actually **increases** object count if using separate objects per domain

---

### ✅ Pro #4: Automatic Deletion Cascade

**Benefit:**
- Master-Detail relationship provides **automatic cascade delete**
- If parent record deleted, child records automatically deleted
- **Data integrity** enforced by Salesforce

**Reality Check:**
- ⚠️ This may be **undesirable** - you might want to keep quarterly KPIs even if annual summary is deleted
- ⚠️ Current design uses Lookup, giving **more control** over deletion behavior

---

## Cons of Alternative Approach

### ❌ Con #1: Cannot Support All 60 KPIs

**Problem:** 
- Finance KPIs (10) → **No NZC parent object**
- InfoSec KPIs (10) → **No NZC parent object**
- Investment KPIs (10) → **No NZC parent object**

**Impact:** 
- **30 out of 60 KPIs** (50%) cannot be stored as Master-Detail children
- Must use **separate object** or **Lookup relationships** (defeats purpose)

**Workaround:** Create a "dummy" parent object for Finance/InfoSec/Investment KPIs (adds complexity).

---

### ❌ Con #2: Cross-Domain Calculations Impossible

**Problem:**
- Formula fields **cannot reference** fields from multiple parent objects
- Intensity metrics require **Environmental KPIs ÷ Finance KPIs** or **Environmental KPIs ÷ HR KPIs**

**Impact:**
- **Cannot calculate** Emissions_Intensity_Per_Revenue__c as formula field
- **Cannot calculate** Energy_Intensity_Per_Employee__c as formula field
- Must use **reports or Apex** (loses real-time calculation)

**Example:**
```
❌ NOT POSSIBLE:
Emissions_Intensity_Per_Revenue__c = 
    AnnualEmssnInventory__r.Quarterly_KPI_Summary__r.KPI_Env_01__c /
    [Finance KPI Object].KPI_Finance_01__c

✅ CURRENT DESIGN WORKS:
Emissions_Intensity_Per_Revenue__c = 
    KPI_Env_01_Total_Scope1_Emissions_tCO2e__c /
    (KPI_Finance_01_Revenue_GBP__c / 1000000)
```

---

### ❌ Con #3: Rollup Summary Cannot Group by Quarter

**Problem:**
- Rollup summary fields **cannot group by** picklist + date-derived year
- Cannot create: "SUM of Q1 2026 KPIs" vs "SUM of Q2 2026 KPIs"

**Impact:**
- Rollup summaries would aggregate **all quarters together**
- Still need **Apex/Flow** to calculate quarterly totals
- **No benefit** over current design

**Example:**
```
❌ NOT POSSIBLE:
Rollup Summary: SUM(KPI_HR_01__c) WHERE Quarter__c = 'Q1' AND YEAR(Start_Date__c) = 2026

✅ ONLY POSSIBLE:
Rollup Summary: SUM(KPI_HR_01__c) → Sums ALL quarters, ALL years
```

---

### ❌ Con #4: Inconsistent Period Management

**Problem:**
- Quarter is a picklist on each record (Q1, Q2, Q3, Q4)
- Year comes from Start_Date__c on each record
- **No enforcement** of consistent period boundaries

**Impact:**
- Risk of **data quality issues**:
  - Record 1: Start_Date__c = 2026-01-01, Quarter__c = Q1
  - Record 2: Start_Date__c = 2026-01-15, Quarter__c = Q1
  - Record 3: Start_Date__c = 2026-03-31, Quarter__c = Q1
  - Record 4: Start_Date__c = 2026-04-01, Quarter__c = Q2
- **Which date is "official" Q1 start?** No single source of truth.

**Current Design Advantage:**
- Quarterly_Reporting_Period__c has **one record** per quarter
- All KPI summaries link to **same period record**
- **Guaranteed consistency** of period boundaries

---

### ❌ Con #5: Platform Identification Issues

**Problem:**
- Platform comes from parent object's Account relationship
- EmployeeDevelopmentSum → SubsidiaryAccountId → Account ✅
- OrgIncidentSummary → SubsidiaryAccountId → Account ✅
- **Finance/InfoSec/Investment KPIs** → **No parent object** → **No Account link** ❌

**Impact:**
- **Cannot identify platform** for 30 KPIs (50% of total)
- Must add **Account Lookup** anyway (same as current design)
- **No benefit** from Master-Detail relationship

---

### ❌ Con #6: Data Model Complexity Increases

**Problem:**
- If using **separate child objects** per domain:
  - Quarterly_KPI_HR__c (child of EmployeeDevelopmentSum)
  - Quarterly_KPI_Finance__c (standalone or dummy parent)
  - Quarterly_KPI_InfoSec__c (standalone or dummy parent)
  - Quarterly_KPI_Investment__c (standalone or dummy parent)
  - Quarterly_KPI_Environmental__c (child of AnnualEmssnInventory)
  - Quarterly_KPI_Governance__c (child of OrgIncidentSummary)

**Impact:**
- **6 custom objects** instead of 2
- **More complex** reporting (need to join 6 objects)
- **More complex** data entry (users must know which object to use)

**Current Design:**
- **2 custom objects** (Quarterly_Reporting_Period__c, Quarterly_KPI_Summary__c)
- **Single object** for all 60 KPIs
- **Simpler** reporting and data entry

---

### ❌ Con #7: Reporting Complexity

**Problem:**
- If KPIs are split across multiple objects, reports must **join multiple objects**
- Cannot create **single report** showing all 60 KPIs together

**Impact:**
- Need **6 separate reports** (one per domain)
- Or **complex report types** joining multiple objects
- **Poor user experience** compared to single object

**Current Design:**
- **Single report** shows all 60 KPIs
- **Simple report type** (Quarterly_KPI_Summary__c with Account)
- **Better user experience**

---

### ❌ Con #8: Data Entry Complexity

**Problem:**
- Users must **know which parent object** to create child records under
- Finance KPIs → Which parent? (No obvious choice)
- InfoSec KPIs → Which parent? (No obvious choice)

**Impact:**
- **Confusing user experience**
- **Risk of data entry errors** (wrong parent object)
- **Training overhead** increases

**Current Design:**
- **Single object** for all KPIs
- **Clear data entry process**
- **Easier training**

---

## Comparison Matrix

| Aspect | Current Design | Alternative Design | Winner |
|--------|---------------|-------------------|--------|
| **Supports All 60 KPIs** | ✅ Yes (single object) | ❌ No (30 KPIs have no parent) | Current |
| **Cross-Domain Formulas** | ✅ Yes (all fields on same object) | ❌ No (fields on different parents) | Current |
| **Rollup Summaries** | ⚠️ Manual (Apex/Flow) | ⚠️ Limited (cannot group by quarter) | Tie |
| **Period Consistency** | ✅ Yes (single period object) | ❌ No (period on each record) | Current |
| **Platform Identification** | ✅ Yes (direct Account lookup) | ⚠️ Partial (30 KPIs have no Account) | Current |
| **Data Model Simplicity** | ✅ Simple (2 objects) | ❌ Complex (6+ objects) | Current |
| **Reporting Simplicity** | ✅ Simple (single object) | ❌ Complex (multiple objects) | Current |
| **Data Entry Simplicity** | ✅ Simple (single object) | ❌ Complex (multiple objects) | Current |
| **Integration with NZC** | ⚠️ Indirect (via Account) | ✅ Direct (via Master-Detail) | Alternative |
| **Automatic Deletion** | ⚠️ Manual control | ✅ Automatic cascade | Alternative |
| **Custom Object Count** | 2 objects | 6+ objects | Current |

---

## Recommendation

### ❌ **DO NOT** Adopt Alternative Architecture

**Reasons:**
1. **Cannot support all 60 KPIs** - 50% have no parent object
2. **Cross-domain calculations impossible** - Intensity metrics require multiple domains
3. **Rollup summaries don't help** - Cannot group by quarter anyway
4. **Period management issues** - No single source of truth for period boundaries
5. **Increased complexity** - More objects, more complex reporting, more complex data entry

### ✅ **KEEP** Current Architecture

**Reasons:**
1. **Supports all 60 KPIs** in single object
2. **Cross-domain formulas work** - All fields on same object
3. **Period consistency** - Single period object ensures consistency
4. **Simpler data model** - 2 objects vs 6+ objects
5. **Better user experience** - Single object for all KPIs

---

## Hybrid Approach (If You Want Rollup Benefits)

If you **really want** rollup summary benefits, consider this **hybrid approach**:

### Option: Add Rollup Summary Fields to Account

**Structure:**
```
Account (Platform/Group)
├── Quarterly_KPI_Summary__c (Lookup - current design)
└── Rollup Summary Fields:
    ├── Q1_2026_Total_Headcount__c = SUM(Quarterly_KPI_Summary__c.KPI_HR_01__c) 
        WHERE Quarterly_Reporting_Period__r.Quarter__c = 'Q1' 
        AND Quarterly_Reporting_Period__r.Fiscal_Year__c = 2026
    └── ... (more rollups)
```

**Problem:** Rollup summaries **cannot filter** by related object fields (Quarterly_Reporting_Period__r.Quarter__c).

**Solution:** Use **Apex/Flow** to calculate quarterly rollups on Account (same as current design).

**Verdict:** No benefit over current design.

---

## Conclusion

The alternative architecture **does not solve** the core requirements and **introduces significant problems**:

1. ❌ Cannot support all 60 KPIs (50% have no parent)
2. ❌ Cannot calculate cross-domain formulas
3. ❌ Rollup summaries cannot group by quarter
4. ❌ Period management becomes inconsistent
5. ❌ Data model becomes more complex

**Recommendation:** **Stick with current architecture** (Quarterly_Reporting_Period__c as separate object, Quarterly_KPI_Summary__c as standalone with Lookup to Account).

---

*This analysis demonstrates why the current architecture is superior for the requirements.*
