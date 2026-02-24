# Manual Steps: Linking DocumentClause & EmployeeDevelopmentSum to Quarterly_KPI_Summary__c

## Overview

**Current State:** The solution includes junction objects (`Environmental_Social_Link__c` and `Quarterly_KPI_Qualitative__c`) but **NO automation** to create these links automatically. Users must manually create junction records.

**Question:** What manual steps would users have to take between DocumentClause and EmployeeDevelopmentSum records from Quarterly_KPI_Summary__c?

---

## 🔗 Linking EmployeeDevelopmentSum to Quarterly_KPI_Summary__c

### Junction Object: `Environmental_Social_Link__c`

**Relationship Path:**
```
EmployeeDevelopmentSum
  ← Environmental_Social_Link__c →
Quarterly_KPI_Summary__c
```

---

### Manual Steps Required

#### Step 1: Identify the Quarterly_KPI_Summary__c Record

**User Action:**
1. Navigate to **Quarterly KPI Summaries** tab
2. Find the KPI Summary for the desired:
   - **Quarter** (Q1, Q2, Q3, Q4)
   - **Fiscal Year** (e.g., 2026)
   - **Account** (Platform)
3. **Note the Record ID** or keep the record open

**Example:**
```
Quarterly_KPI_Summary__c: QKPI-00001
├── Quarterly_Reporting_Period__c: QRP-0001 (Q1 2026)
├── Account__c: Investment Platform
└── Total_Employee_Count__c: 150
```

---

#### Step 2: Identify the EmployeeDevelopmentSum Record(s)

**User Action:**
1. Navigate to **Employee Development Summary** records
2. Find EmployeeDevelopmentSum records for:
   - **Same Account** (SubsidiaryAccountId matches Account__c from Step 1)
   - **Same Period** (DisclsReportingPeriodId maps to Quarterly_Reporting_Period__c)
3. **Note the Record ID(s)** or keep records open

**Example:**
```
EmployeeDevelopmentSum: [Record ID: 001XX000003ABC]
├── SubsidiaryAccountId: Investment Platform (matches)
├── DisclsReportingPeriodId: [Annual Period that overlaps Q1 2026]
└── EmployeeCount: 150
```

**Challenge:** EmployeeDevelopmentSum uses `DisclsReportingPeriodId` (annual period), not quarterly period. User must manually determine which annual period overlaps with the quarterly period.

---

#### Step 3: Create Environmental_Social_Link__c Record

**User Action:**
1. Navigate to **Environmental Social Links** tab
2. Click **New**
3. Fill in fields:
   - **Employee Development Summary** = [Select from Step 2]
   - **Quarterly KPI Summary** = [Select from Step 1]
   - **Quarterly Reporting Period** = [Select the period from Step 1]
   - **Link Type** = "Carbon-Employee" (or appropriate type)
   - **Relationship Strength** = "Direct" (or "Indirect", "Allocated")
   - **Allocation Percentage** = 100% (or appropriate percentage)
   - **Notes** = [Optional: Add context about the relationship]
4. Click **Save**

**Required Fields:**
- ✅ At least one of: `Carbon_Footprint__c`, `Annual_Emissions_Inventory__c`, `Employee_Development_Summary__c`, or `Org_Incident_Summary__c`
- ⚠️ `Quarterly_KPI_Summary__c` is optional but needed for linking

**Example Record:**
```
Environmental_Social_Link__c: ESL-00001
├── Employee_Development_Summary__c: 001XX000003ABC ✅
├── Quarterly_KPI_Summary__c: QKPI-00001 ✅
├── Quarterly_Reporting_Period__c: QRP-0001 ✅
├── Link_Type__c: "Carbon-Employee"
├── Relationship_Strength__c: "Direct"
├── Allocation_Percentage__c: 100.00%
└── Notes__c: "Linked for Q1 2026 employee count aggregation"
```

---

### ⚠️ Challenges & Complexity

#### Challenge 1: Period Mapping

**Problem:** EmployeeDevelopmentSum uses `DisclsReportingPeriodId` (annual), while Quarterly_KPI_Summary__c uses `Quarterly_Reporting_Period__c` (quarterly).

**Manual Work Required:**
- User must determine which annual period overlaps with the quarterly period
- Example: Q1 2026 (Jan-Mar) overlaps with Annual Period 2026 (Jan-Dec)
- No automatic mapping exists

**Time Impact:** +2-3 minutes per link

---

#### Challenge 2: Multiple EmployeeDevelopmentSum Records

**Problem:** One Quarterly_KPI_Summary__c may need to link to multiple EmployeeDevelopmentSum records (different departments, locations, etc.).

**Manual Work Required:**
- User must identify ALL relevant EmployeeDevelopmentSum records
- Create separate Environmental_Social_Link__c record for each
- Calculate Allocation_Percentage__c for each (if splitting)

**Time Impact:** +5-10 minutes per additional record

---

#### Challenge 3: No Validation of Correctness

**Problem:** No validation ensures:
- EmployeeDevelopmentSum Account matches Quarterly_KPI_Summary__c Account
- Periods overlap correctly
- Allocation percentages sum to 100%

**Manual Work Required:**
- User must manually verify correctness
- Risk of data quality issues

**Time Impact:** +2-3 minutes per link (verification)

---

## 📝 Linking DocumentClause to Quarterly_KPI_Summary__c

### Junction Object: `Quarterly_KPI_Qualitative__c`

**Relationship Path:**
```
DocumentClause
  ← Quarterly_KPI_Qualitative__c →
Quarterly_Reporting_Period__c
  ← (Master-Detail) →
Quarterly_KPI_Summary__c
```

**Note:** `Quarterly_KPI_Qualitative__c` links to `Quarterly_Reporting_Period__c` (Master-Detail), not directly to `Quarterly_KPI_Summary__c`. The link to Quarterly_KPI_Summary__c is indirect via the period.

---

### Manual Steps Required

#### Step 1: Create or Identify DocumentClause Record

**User Action:**
1. Navigate to **Document Clauses** tab
2. **Create New** DocumentClause OR find existing one
3. Fill in:
   - **Name** = "KPI Response - HR_01 - Q1 2026"
   - **ClauseText** = [Enter qualitative response text]
   - **ClauseType** = "KPI Qualitative Response"
4. Click **Save**
5. **Note the Record ID**

**Example:**
```
DocumentClause: [Record ID: 00aXX000004XYZ]
├── Name: "KPI Response - HR_01 - Q1 2026"
├── ClauseText: "Headcount increased by 15% due to acquisition..."
└── ClauseType: "KPI Qualitative Response"
```

---

#### Step 2: Identify the Quarterly_Reporting_Period__c

**User Action:**
1. Navigate to **Quarterly Reporting Periods** tab
2. Find the period for:
   - **Quarter** = Q1 (or Q2, Q3, Q4)
   - **Fiscal Year** = 2026
3. **Note the Record ID**

**Example:**
```
Quarterly_Reporting_Period__c: QRP-0001
├── Quarter__c: "Q1"
├── Fiscal_Year__c: 2026
├── Start_Date__c: 2026-01-01
└── End_Date__c: 2026-03-31
```

**Alternative:** If you already have the Quarterly_KPI_Summary__c record, you can use its `Quarterly_Reporting_Period__c` field (Master-Detail).

---

#### Step 3: Create Quarterly_KPI_Qualitative__c Record

**User Action:**
1. Navigate to **Quarterly KPI Qualitative Responses** tab
2. Click **New**
3. Fill in fields:
   - **Quarterly Reporting Period** = [Select from Step 2] ⚠️ **Required (Master-Detail)**
   - **Document Clause** = [Select from Step 1] ⚠️ **Required**
   - **Platform** = [Select Account if platform-level, leave blank for group-level]
   - **Reporting Level** = "Group" or "Platform"
   - **Submission Status** = "Draft" (default)
   - **KPI Definition** = [Optional: Link to KPI_Definition__c if exists]
   - **Include In External Report** = [Checkbox]
4. Click **Save**

**Required Fields:**
- ✅ `Quarterly_Reporting_Period__c` (Master-Detail) - **Required**
- ✅ `Document_Clause__c` (Lookup) - **Required**
- ⚠️ `Platform__c` - Required if `Reporting_Level__c` = "Platform"

**Example Record:**
```
Quarterly_KPI_Qualitative__c: QKPIQ-00001
├── Quarterly_Reporting_Period__c: QRP-0001 ✅ (Master-Detail)
├── Document_Clause__c: 00aXX000004XYZ ✅
├── Platform__c: Investment Platform
├── Reporting_Level__c: "Platform"
├── Submission_Status__c: "Draft"
└── Include_In_External_Report__c: false
```

---

#### Step 4: Link to Quarterly_KPI_Summary__c (Indirect)

**How the Link Works:**
```
Quarterly_KPI_Qualitative__c
├── Quarterly_Reporting_Period__c (Master-Detail) → QRP-0001
│
Quarterly_KPI_Summary__c
├── Quarterly_Reporting_Period__c (Master-Detail) → QRP-0001 (same period)
│
Result: Both records linked via same Quarterly_Reporting_Period__c ✅
```

**User Action:**
- ✅ **No additional step needed** - Link is automatic via shared period
- User can view DocumentClause responses on Quarterly_KPI_Summary__c via related list

**To View on Quarterly_KPI_Summary__c:**
1. Navigate to Quarterly_KPI_Summary__c record
2. Scroll to **Related** section
3. Click **Qualitative KPI Responses** related list
4. See all Quarterly_KPI_Qualitative__c records for that period

---

### ⚠️ Challenges & Complexity

#### Challenge 1: Indirect Link

**Problem:** DocumentClause is not directly linked to Quarterly_KPI_Summary__c. Link is via Quarterly_Reporting_Period__c.

**Impact:**
- Cannot filter DocumentClause by Quarterly_KPI_Summary__c directly
- Must filter by period, then find matching KPI Summary
- More complex reporting

**Workaround:** Add formula field or custom report type

---

#### Challenge 2: Multiple DocumentClause Records Per Period

**Problem:** One Quarterly_Reporting_Period__c can have multiple DocumentClause records (different KPIs, platforms).

**Manual Work Required:**
- User must create separate Quarterly_KPI_Qualitative__c for each DocumentClause
- Must specify Platform and Reporting Level correctly
- Must link to correct KPI_Definition__c (if applicable)

**Time Impact:** +5-10 minutes per additional DocumentClause

---

#### Challenge 3: Platform vs Group Level

**Problem:** Quarterly_KPI_Qualitative__c can be platform-level or group-level.

**Manual Work Required:**
- User must determine correct Reporting Level
- If Platform level, must select correct Platform__c
- If Group level, Platform__c must be blank

**Time Impact:** +1-2 minutes per record (decision time)

---

## 📊 Complete Manual Workflow Example

### Scenario: Link EmployeeDevelopmentSum and DocumentClause to Q1 2026 KPI Summary

**Starting Point:**
- Quarterly_KPI_Summary__c exists: QKPI-00001 (Q1 2026, Investment Platform)
- EmployeeDevelopmentSum exists: 001XX000003ABC (Investment Platform, Annual Period 2026)
- DocumentClause exists: 00aXX000004XYZ ("Headcount increased...")

---

### Workflow Steps

#### Part 1: Link EmployeeDevelopmentSum (5-8 minutes)

1. **Navigate to Environmental Social Links** (30 seconds)
2. **Click New** (10 seconds)
3. **Fill in fields:**
   - Employee Development Summary: Search and select `001XX000003ABC` (1 minute)
   - Quarterly KPI Summary: Search and select `QKPI-00001` (1 minute)
   - Quarterly Reporting Period: Search and select `QRP-0001` (1 minute)
   - Link Type: Select "Carbon-Employee" (30 seconds)
   - Relationship Strength: Select "Direct" (30 seconds)
   - Allocation Percentage: Enter `100.00` (30 seconds)
   - Notes: Enter "Linked for Q1 2026 employee count" (1 minute)
4. **Click Save** (10 seconds)
5. **Verify record created** (30 seconds)

**Total Time:** 5-8 minutes

---

#### Part 2: Link DocumentClause (3-5 minutes)

1. **Navigate to Quarterly KPI Qualitative Responses** (30 seconds)
2. **Click New** (10 seconds)
3. **Fill in fields:**
   - Quarterly Reporting Period: Search and select `QRP-0001` (1 minute)
   - Document Clause: Search and select `00aXX000004XYZ` (1 minute)
   - Platform: Search and select "Investment Platform" (30 seconds)
   - Reporting Level: Select "Platform" (30 seconds)
   - Submission Status: Leave as "Draft" (10 seconds)
   - Include In External Report: Unchecked (10 seconds)
4. **Click Save** (10 seconds)
5. **Verify record created** (30 seconds)

**Total Time:** 3-5 minutes

---

### Total Manual Effort Per Quarter

**For One Platform, One Quarter:**

| Task | Time | Frequency |
|------|------|-----------|
| Link EmployeeDevelopmentSum | 5-8 min | 1-5 links (if multiple records) |
| Link DocumentClause | 3-5 min | 1-10 links (if multiple KPIs) |
| **Total** | **8-13 min** | **Per platform per quarter** |

**For Multiple Platforms:**

- 5 Platforms × 4 Quarters = 20 platform-quarters
- 20 × 8-13 minutes = **160-260 minutes (2.7-4.3 hours)** per year

**For Multiple DocumentClause Records:**

- If 10 qualitative KPIs per platform per quarter:
- 5 Platforms × 4 Quarters × 10 KPIs = 200 links
- 200 × 3-5 minutes = **600-1000 minutes (10-16.7 hours)** per year

---

## 🎯 Summary of Manual Steps

### EmployeeDevelopmentSum → Quarterly_KPI_Summary__c

**Steps:** 3 steps
1. Identify Quarterly_KPI_Summary__c record
2. Identify EmployeeDevelopmentSum record(s)
3. Create Environmental_Social_Link__c record

**Time:** 5-8 minutes per link
**Challenges:** Period mapping, multiple records, no validation

---

### DocumentClause → Quarterly_KPI_Summary__c

**Steps:** 3 steps
1. Create/Identify DocumentClause record
2. Identify Quarterly_Reporting_Period__c
3. Create Quarterly_KPI_Qualitative__c record

**Time:** 3-5 minutes per link
**Challenges:** Indirect link, multiple records, platform vs group level

---

## ✅ Recommendations to Reduce Manual Effort

### Option 1: Add Automation Flows (Recommended)

**Create Flow:** Auto-Link EmployeeDevelopmentSum to Quarterly_KPI_Summary__c

**Trigger:** When Quarterly_KPI_Summary__c is created/updated

**Logic:**
1. Find EmployeeDevelopmentSum records matching Account + Period
2. Create Environmental_Social_Link__c records automatically
3. Set Allocation_Percentage__c based on employee count

**Effort:** 8-10 hours development
**Benefit:** Eliminates 5-8 minutes per link

---

### Option 2: Add Quick Action Buttons

**Create Quick Action:** "Link Employee Development Data"

**On:** Quarterly_KPI_Summary__c record page

**Logic:**
- Pre-populate Quarterly_KPI_Summary__c and Period
- User selects EmployeeDevelopmentSum
- Creates Environmental_Social_Link__c

**Effort:** 4-6 hours development
**Benefit:** Reduces time from 5-8 min to 1-2 min

---

### Option 3: Bulk Import Template

**Create:** Excel template for bulk creating junction records

**Fields:**
- Quarterly_KPI_Summary__c (External ID)
- Employee_Development_Summary__c (External ID)
- Link_Type__c
- Allocation_Percentage__c

**Effort:** 2-3 hours development
**Benefit:** Bulk create 100+ links in 10 minutes

---

## 📋 Final Answer

**Manual Steps Required:**

1. **EmployeeDevelopmentSum → Quarterly_KPI_Summary__c:**
   - 3 steps, 5-8 minutes per link
   - Create Environmental_Social_Link__c record manually

2. **DocumentClause → Quarterly_KPI_Summary__c:**
   - 3 steps, 3-5 minutes per link
   - Create Quarterly_KPI_Qualitative__c record manually
   - Link is indirect via Quarterly_Reporting_Period__c

**Total Annual Effort:** 2.7-4.3 hours (EmployeeDevelopmentSum) + 10-16.7 hours (DocumentClause) = **12.7-21 hours per year**

**Recommendation:** Implement automation flows to reduce manual effort by 80-90%.

---

**Document Version:** 1.0  
**Date:** February 2026
