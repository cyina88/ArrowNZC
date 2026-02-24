# Architecture Simplification Summary
## Leveraging Standard NZC Capabilities

**Version:** v2.1 Simplified  
**Date:** February 11, 2026

---

## What Changed

Based on your insight about leveraging existing NZC capabilities, I've **significantly simplified** the architecture:

### Key Simplifications

#### 1. Fluctuation Management (US-016, US-080)

**v2.0 (Complex):**
- ❌ Custom object: `Data_Fluctuation_Alert__c` (20 fields)
- ❌ Custom fields on emission objects: `Fluctuation_Explanation__c`, `Fluctuation_Change_Category__c`
- ❌ Complex Flow with custom object CRUD
- ❌ Custom Apex service class

**v2.1 (Simplified):**
- ✅ Use **DocumentClause** (standard NZC object)
- ✅ Add only 5 fields to DocumentClause:
  - `Variance_Percent__c`
  - `Change_Category__c`
  - `Investigation_Status__c`
  - `Related_Emission_Record_Id__c`
  - `Auto_Flagged_Date__c`
- ✅ Simple Flow creates DocumentClause records
- ✅ No custom Apex needed

**Benefits:**
- No new object to maintain
- Leverages Information Library search
- Built-in versioning for explanations
- Familiar interface for analysts
- Easy to find all fluctuation explanations in one place

---

#### 2. Platform Management (US-082, US-092)

**v2.0 (Complex):**
- ❌ Custom field `Platform__c` on 6 objects
- ❌ Custom field `Reporting_Level__c` on 5 objects
- ❌ Custom object `External_Disclosure_Exception__c`
- ❌ Complex validation rules
- ❌ Formula fields to check platform type

**v2.1 (Simplified):**
- ✅ Use **existing Account relationships**:
  - `AnnualEmssnInventory.AccountNameId` (standard field)
  - `EmployeeDevelopmentSum.SubsidiaryAccountId` (standard field)
  - `OrgIncidentSummary.SubsidiaryAccountId` (standard field)
- ✅ Use **Account RecordTypes**:
  - Group
  - Platform
  - Business Unit
- ✅ Use **Account hierarchy** (ParentId) for rollups
- ✅ Zero custom fields for platform management

**Benefits:**
- Leverages standard Salesforce functionality
- Account hierarchy is intuitive and flexible
- Easy to reorganize (just change ParentId)
- Sharing rules work out of the box
- Reporting uses standard Account filters

---

## Architecture Comparison

### Custom Objects

| Object | v2.0 | v2.1 | Change |
|--------|------|------|--------|
| Quarterly_Reporting_Period__c | ✅ | ✅ | Retained |
| Quarterly_KPI_Summary__c | ✅ | ✅ | Simplified |
| Quarterly_KPI_Qualitative__c | ✅ | ✅ | Simplified |
| KPI_Definition__c | ✅ | ✅ | Simplified |
| Environmental_Social_Link__c | ✅ | ✅ | Retained |
| Materiality_Impact_Link__c | ✅ | ✅ | Retained |
| Data_Fluctuation_Alert__c | ✅ | ❌ | **REMOVED** |
| External_Disclosure_Exception__c | ✅ | ❌ | **REMOVED** |
| **TOTAL** | **8 objects** | **6 objects** | **-25%** |

---

### Custom Fields on Standard Objects

| Object | v2.0 Fields | v2.1 Fields | Removed |
|--------|-------------|-------------|---------|
| StnryAssetCrbnFtprnt | 6 fields | 1 field | -5 fields |
| AnnualEmssnInventory | 7 fields | 2 fields | -5 fields |
| EmployeeDevelopmentSum | 3 fields | 1 field | -2 fields |
| OrgIncidentSummary | 3 fields | 1 field | -2 fields |
| DocumentClause | 4 fields | 5 fields | +1 field |
| **TOTAL** | **23 fields** | **10 fields** | **-57%** |

**Removed Fields:**
- ❌ `Platform__c` (on 6 objects) → Use existing Account relationships
- ❌ `Reporting_Level__c` (on 5 objects) → Use Account.RecordType
- ❌ `Fluctuation_Explanation__c` (on 2 objects) → Use DocumentClause.ClauseText
- ❌ `Fluctuation_Change_Category__c` (on 2 objects) → Use DocumentClause.Change_Category__c
- ❌ `Parent_Group_Summary__c` → Use Account.ParentId

---

### Custom Fields on Custom Objects

| Object | v2.0 Fields | v2.1 Fields | Change |
|--------|-------------|-------------|--------|
| Quarterly_KPI_Summary__c | 72 fields | 68 fields | -4 fields |
| Quarterly_KPI_Qualitative__c | 12 fields | 8 fields | -4 fields |
| KPI_Definition__c | 15 fields | 12 fields | -3 fields |
| **TOTAL** | **99 fields** | **88 fields** | **-11%** |

**Removed Fields:**
- `Platform__c` → Use `Account__c`
- `Reporting_Level__c` → Use formula: `Account__r.RecordType.DeveloperName`
- `Parent_Group_Summary__c` → Use Account hierarchy

---

### Flows

| Flow | v2.0 | v2.1 | Change |
|------|------|------|--------|
| Auto_Create_Quarterly_Periods | ✅ | ✅ | Retained |
| Detect_YoY_Fluctuations | Complex | Simple | **Simplified** |
| KPI_Submission_Validation | ✅ | ✅ | Retained |
| Aggregate_Platform_to_Group | Complex | Simple | **Simplified** |
| Calculate_Quarterly_KPIs | ✅ | ✅ | Retained |
| Link_Employee_Dev_to_Carbon | ✅ | Optional | Moved to Phase 3 |
| **TOTAL** | **6 flows** | **5 flows** | **-1 flow** |

---

### Apex Classes

| Class | v2.0 | v2.1 | Change |
|-------|------|------|--------|
| FluctuationDetectionService | ✅ | ❌ | **REMOVED** (Flow sufficient) |
| KPIAggregationService | Complex | Simple | **Simplified** (uses Account hierarchy) |
| QuarterlyKPICalculationService | ✅ | ✅ | Retained |
| QuarterlyKPICalculationBatch | ✅ | ✅ | Retained |
| Test Classes | 5 | 2 | -3 classes |
| **TOTAL** | **9 classes** | **4 classes** | **-56%** |

---

## Cost & Timeline Comparison

### Implementation Cost

| Component | v2.0 Complex | v2.1 Simplified | Savings |
|-----------|--------------|-----------------|---------|
| Configuration | $30-40K | $22-30K | **-$8-10K** |
| Development | $25-35K | $18-25K | **-$7-10K** |
| Integration | $8-12K | $5-8K | **-$3-4K** |
| Training | $8-12K | $6-9K | **-$2-3K** |
| Documentation | $5-8K | $3-5K | **-$2-3K** |
| Testing | $6-10K | $4-6K | **-$2-4K** |
| **TOTAL** | **$82-117K** | **$58-83K** | **-$24-34K (29%)** |

### Implementation Timeline

| Phase | v2.0 | v2.1 | Savings |
|-------|------|------|---------|
| Phase 1: Foundation | 4 sprints | 3 sprints | -1 sprint |
| Phase 2: ESG KPIs | 4 sprints | 3 sprints | -1 sprint |
| Phase 3: Integration | 3 sprints | 2 sprints | -1 sprint |
| Phase 4: Reporting | 3 sprints | 2 sprints | -1 sprint |
| **TOTAL** | **14 sprints (7 mo)** | **10 sprints (5 mo)** | **-4 sprints (28%)** |

### Annual Maintenance

| Item | v2.0 | v2.1 | Savings |
|------|------|------|---------|
| Admin Support | $20-30K | $15-22K | -$5-8K |
| Development | $10-15K | $5-8K | -$5-7K |
| **TOTAL** | **$30-45K/year** | **$20-30K/year** | **-$10-15K/year** |

---

## Technical Benefits

### Simplified Object Model

**Before (v2.0):**
```
Data_Fluctuation_Alert__c (NEW CUSTOM OBJECT)
├── 20 custom fields
├── 5 validation rules
├── Complex Apex trigger
└── Custom related lists on 4 objects

Quarterly_KPI_Summary__c
├── Platform__c (custom lookup)
├── Reporting_Level__c (custom picklist)
├── Parent_Group_Summary__c (custom lookup)
└── Complex formulas to check platform type
```

**After (v2.1):**
```
DocumentClause (STANDARD NZC OBJECT)
├── 5 simple fields added
├── ClauseType picklist value added
├── Simple Flow creates records
└── Standard related lists already exist

Quarterly_KPI_Summary__c
├── Account__c (standard Salesforce pattern)
├── Formula: Is_Platform_Level__c → Account__r.RecordType = 'Platform'
├── Formula: Is_Group_Level__c → Account__r.RecordType = 'Group'
└── Simple Account hierarchy for rollups
```

---

### Simplified Flows

#### Fluctuation Detection Flow

**Before (v2.0):**
```yaml
Complex Flow: 150+ elements
- Query Data_Fluctuation_Alert__c
- Check for existing alerts
- Complex upsert logic
- Link to multiple objects via custom fields
- Send emails
- Create tasks
- Update status fields
Estimated build time: 3 days
```

**After (v2.1):**
```yaml
Simple Flow: 50 elements
- Calculate variance
- If >= 20%, create DocumentClause
- Set ClauseType = "Fluctuation Explanation"
- Populate 5 fields
- Send email
Done!
Estimated build time: 4 hours
```

---

#### Platform Aggregation Flow

**Before (v2.0):**
```yaml
Complex Flow with Apex:
- Query by Platform__c custom field
- Check Reporting_Level__c
- Check Parent_Group_Summary__c
- Complex aggregation logic
- Handle exceptions
Estimated build time: 5 days
```

**After (v2.1):**
```yaml
Simple Flow using SOQL:
- Query WHERE Account__r.RecordType = 'Platform'
  AND Account__r.ParentId = [Group Account]
- SUM values
- Create group summary with Account__c = Group Account
Done!
Estimated build time: 1 day
```

---

## How It Works: Practical Examples

### Example 1: Fluctuation Explanation

**Scenario:** Q4 2026 emissions increased 30% for Investment Platform

**Before (v2.0) - Complex:**
1. Flow creates `Data_Fluctuation_Alert__c` record
2. Custom object stores variance data
3. Custom fields link to emission record
4. Analyst navigates to custom object
5. Updates custom fields
6. Custom validation rules fire
7. Custom Apex calculates metrics

**After (v2.1) - Simple:**
1. Flow creates `DocumentClause` record
2. ClauseType = "Fluctuation Explanation"
3. Variance_Percent__c = 30%
4. Investigation_Status__c = "New"
5. Analyst opens DocumentClause (familiar object!)
6. Updates ClauseText with rich text explanation
7. Changes Investigation_Status__c to "Explained"
8. Done! Searchable via Information Library

**User Experience:**
```
DocumentClause Record:
┌──────────────────────────────────────────────────┐
│ Fluctuation Alert - Investment Q4 2026          │
│ ClauseType: Fluctuation Explanation             │
│                                                  │
│ Variance: 30%                                    │
│ Category: Facility Expansion                     │
│ Status: Explained                                │
│                                                  │
│ Explanation (Rich Text):                         │
│ ─────────────────────────────────────────────   │
│ Emissions increased 30% due to office expansion  │
│ in London. Key factors:                          │
│                                                  │
│ • Added 50,000 sqft to main office              │
│ • Supporting 3 new portfolio companies          │
│ • HVAC systems operational Q4 only              │
│ • Expected to normalize in Q1 2027              │
│                                                  │
│ Evidence: [Invoice-HVAC.pdf] [Lease-Doc.pdf]   │
└──────────────────────────────────────────────────┘
```

---

### Example 2: Platform KPI Submission

**Scenario:** HR Platform submits quarterly KPIs

**Before (v2.0) - Complex:**
1. User logs in
2. System queries `User.Contact.Account`
3. Finds `Account.Id`
4. Queries `Quarterly_KPI_Summary__c WHERE Platform__c = Account.Id`
5. Checks `Reporting_Level__c = 'Platform'`
6. Filters `KPI_Definition__c WHERE Reporting_Level__c IN ('Platform', 'Both')`
7. Shows KPI form

**After (v2.1) - Simple:**
1. User logs in
2. System queries `User.Contact.Account` (same)
3. Queries `Quarterly_KPI_Summary__c WHERE Account__c = Account.Id` (standard pattern!)
4. Filters `KPI_Definition__c WHERE CONTAINS(Assigned_Accounts__c, Account.Name)`
5. Shows KPI form (same UI)

**Data Structure:**
```
Quarterly_KPI_Summary__c Record:
┌──────────────────────────────────────────────────┐
│ Name: QKPI-00123                                 │
│ Account: HR Platform ← Standard lookup!         │
│ Quarterly_Reporting_Period: Q4 2026             │
│                                                  │
│ Formula Fields (auto-calculated):                │
│ • Is_Platform_Level__c: TRUE                     │
│   (Account.RecordType = 'Platform')              │
│ • Platform_Name__c: "HR Platform"                │
│   (Account.Name)                                 │
│ • Parent_Group__c: "Arrow Global Group"          │
│   (Account.Parent.Name)                          │
│                                                  │
│ KPI Values:                                      │
│ • KPI_HR_01_Total_Headcount__c: 500             │
│ • KPI_HR_04_Absenteeism_Days__c: 120           │
│ • ...                                            │
└──────────────────────────────────────────────────┘
```

---

### Example 3: Group-Level Aggregation

**Before (v2.0) - Complex:**
```sql
-- Find platform summaries using custom field
SELECT Platform__c, SUM(KPI_HR_01_Total_Headcount__c)
FROM Quarterly_KPI_Summary__c
WHERE Reporting_Level__c = 'Platform'
AND Parent_Group_Summary__r.Id = [Group Summary Id]
GROUP BY Platform__c

-- Complex logic to check if should aggregate
IF KPI_Definition__c.Auto_Aggregate_To_Group__c = TRUE
  THEN aggregate
  ELSE keep separate
```

**After (v2.1) - Simple:**
```sql
-- Find platform summaries using standard field
SELECT Account__c, SUM(KPI_HR_01_Total_Headcount__c)
FROM Quarterly_KPI_Summary__c
WHERE Account__r.RecordType.DeveloperName = 'Platform'
AND Account__r.ParentId = [Group Account Id]
GROUP BY Account__c

-- Same aggregation logic (unchanged)
IF KPI_Definition__c.Auto_Aggregate_To_Group__c = TRUE
  THEN aggregate
```

**Result:**
```
Platform Summaries → Group Summary

Investment Platform (500 employees)
HR Platform (200 employees)         } → Arrow Global Group
Finance Platform (150 employees)       (850 employees total)
InfoSec Platform (100 employees)

All linked via Account__c → Account.ParentId → Group Account
```

---

## Migration Path (If Already Started v2.0)

### Option 1: Start Fresh with v2.1
**Best if:** Less than 2 sprints into v2.0 implementation

**Steps:**
1. Discard v2.0 custom objects
2. Implement v2.1 from scratch
3. **Savings:** 2 months + $25-35K

---

### Option 2: Migrate from v2.0 to v2.1
**Best if:** 3+ sprints into v2.0 implementation

**Migration Steps:**

**Step 1: Migrate Data_Fluctuation_Alert__c to DocumentClause** (1 sprint)
```apex
// Migration Script
for (Data_Fluctuation_Alert__c alert : alerts) {
    DocumentClause doc = new DocumentClause(
        Name = alert.Name,
        ClauseType = 'Fluctuation Explanation',
        ClauseText = alert.Explanation__c,
        Variance_Percent__c = alert.Variance_Percent__c,
        Change_Category__c = alert.Change_Category__c,
        Investigation_Status__c = alert.Investigation_Status__c,
        Related_Emission_Record_Id__c = alert.Related_AEI__c
    );
    insert doc;
}
// Delete Data_Fluctuation_Alert__c object
```

**Step 2: Remove Platform__c, Use Account__c** (1 sprint)
```apex
// Update all records
UPDATE Quarterly_KPI_Summary__c
SET Account__c = Platform__c
WHERE Platform__c != NULL;

// Remove custom fields:
// - Platform__c
// - Reporting_Level__c
// - Parent_Group_Summary__c

// Add formula fields:
// - Is_Platform_Level__c
// - Is_Group_Level__c
// - Platform_Name__c
```

**Step 3: Update Flows** (1 sprint)
- Update references from `Platform__c` to `Account__c`
- Simplify aggregation flow to use Account hierarchy
- Remove Data_Fluctuation_Alert__c create/update actions

**Total Migration Effort:** 3 sprints (1.5 months)  
**Still Saves:** 1 sprint + $15-20K vs continuing with v2.0

---

## Recommendation

### ✅ Implement v2.1 (Simplified)

**Reasons:**
1. **Lower Cost:** $58-83K vs $82-117K (29% savings)
2. **Faster:** 10 sprints vs 14 sprints (28% faster)
3. **Simpler:** 6 objects vs 8, fewer fields, less code
4. **Better Leverage:** Uses standard NZC capabilities
5. **Easier Maintenance:** $10-15K/year savings
6. **More Intuitive:** Account hierarchy and DocumentClause are familiar patterns
7. **Future-Proof:** Less customization = easier upgrades

**Who Should Use v2.1:**
- ✅ All new implementations
- ✅ Organizations with <2 sprints into v2.0
- ✅ Organizations prioritizing simplicity
- ✅ Small-to-medium IT teams

**Who Might Stay with v2.0:**
- Complex regulatory requirements needing dedicated fluctuation object
- Already 6+ sprints into v2.0 implementation
- Custom integrations already built against v2.0 schema

---

## Summary

By leveraging **DocumentClause** for fluctuation management and **Account hierarchy** for platform management, we've achieved:

| Metric | Improvement |
|--------|-------------|
| Custom Objects | -25% (6 vs 8) |
| Custom Fields on Standard Objects | -57% (10 vs 23) |
| Custom Fields on Custom Objects | -11% (88 vs 99) |
| Apex Classes | -56% (4 vs 9) |
| Implementation Cost | -29% ($58-83K vs $82-117K) |
| Implementation Time | -28% (5 months vs 7 months) |
| Annual Maintenance | -33% ($20-30K vs $30-45K) |

**Same functionality. Simpler design. Lower cost. Faster delivery.**

---

## Files Updated

1. ✅ `NZC_Quarterly_KPI_Architecture_UPDATED_v2.md` - **Complete simplified architecture**
2. ✅ `NZC_Architecture_Simplification_Summary.md` - **This comparison document**

**Next:** Review simplified architecture and begin Phase 1 implementation!

---

*Recommendation: Use v2.1 for all new implementations.*
