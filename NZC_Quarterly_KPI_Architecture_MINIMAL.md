# Net Zero Cloud Quarterly KPI Architecture - MINIMAL VERSION
## Simplified Data Collection and Reporting

**Document Version:** 3.0 (Minimal)  
**Date:** February 11, 2026  
**Purpose:** Minimal viable architecture for quarterly KPI tracking

---

## Executive Summary

### Scope Reduction

This minimal version **removes** the following complex requirements:

❌ **US-080: Automated Fluctuation Detection**
- No automated Flow to detect YoY variances
- No email alerts for data changes
- Manual review only

❌ **US-015: Evidence Management Integration**
- No file attachment tracking
- No evidence completeness indicators
- Manual evidence filing

❌ **US-081: Quarterly KPI Entry Workflow**
- No complex submission workflow
- No validation rules for mandatory fields
- No user routing or permission sets
- Simple data entry only

❌ **US-092, US-098: Platform vs. Group-Level Aggregation**
- No automated aggregation flows
- No platform-to-group rollup
- Manual consolidation in reports

### What Remains

✅ **Basic Quarterly Tracking**
- Quarterly reporting periods
- Manual KPI data entry
- Basic reporting

✅ **Data Quality Basics** (US-014)
- Flag estimated vs. measured data
- Manual quality checks

✅ **Manual Fluctuation Notes** (US-016)
- DocumentClause for explanations (manual)
- No automated detection

✅ **ESG KPIs** (US-018, US-082, US-083)
- 60 quantitative KPI fields
- Qualitative KPIs via DocumentClause
- Platform identification via Account

✅ **Intensity Metrics** (US-063, US-065)
- Emissions per revenue
- Energy per employee
- Formula fields only

---

## Minimal Architecture Overview

### Two-Layer Architecture

```
┌────────────────────────────────────────────────────────────┐
│               LAYER 2: REPORTING                           │
│  ┌──────────────┐  ┌──────────────┐                       │
│  │   Standard   │  │   Intensity  │                       │
│  │   Reports    │  │   Metrics    │                       │
│  └──────────────┘  └──────────────┘                       │
└────────────────────────────────────────────────────────────┘
                        ▲
                        │
┌────────────────────────────────────────────────────────────┐
│           LAYER 1: DATA COLLECTION (Manual Entry)          │
│  ┌────────────────────────────────────────────────────────┐│
│  │       Quarterly_KPI_Summary__c                         ││
│  │  - Manual data entry for 60 KPIs                       ││
│  │  - Account__c links to platform                        ││
│  │  - No validation, no workflow                          ││
│  └────────────────────────────────────────────────────────┘│
│  ┌────────────────────────────────────────────────────────┐│
│  │       DocumentClause (for qualitative KPIs)            ││
│  │  - Manual narrative entry                              ││
│  │  - No auto-linking, manual association                 ││
│  └────────────────────────────────────────────────────────┘│
└────────────────────────────────────────────────────────────┘
                        ▲
                        │
┌────────────────────────────────────────────────────────────┐
│         BASE LAYER: NZC STANDARD OBJECTS                   │
│  (Minimal custom fields - data quality only)               │
│                                                             │
│  Environmental:                                             │
│  ├─ StnryAssetCrbnFtprnt + Is_Estimated__c (1 field)      │
│  ├─ AnnualEmssnInventory + Is_Estimated__c (1 field)      │
│  └─ EmissionsAllocation (no changes)                       │
│                                                             │
│  Social/Governance:                                         │
│  ├─ EmployeeDevelopmentSum + Is_Estimated__c (1 field)    │
│  └─ OrgIncidentSummary (no custom fields)                 │
│                                                             │
│  Account (standard - for platform identification)          │
└────────────────────────────────────────────────────────────┘
```

---

## Minimal Data Model

### Custom Objects (2 Total)

#### 1. Quarterly_Reporting_Period__c (Essential)

```apex
Object: Quarterly_Reporting_Period__c

Fields (Minimal - 5 total):
- Quarter__c (Picklist: Q1, Q2, Q3, Q4) *Required*
- Fiscal_Year__c (Number) *Required*
- Start_Date__c (Date) *Required*
- End_Date__c (Date) *Required*
- Period_Key__c (Formula: Unique identifier)

REMOVED from v2.1:
- ❌ Period_Status__c
- ❌ Account__c
- ❌ Previous_Period__c
- ❌ Is_Current_Period__c

Validation Rules: 1 (End Date after Start Date)
```

#### 2. Quarterly_KPI_Summary__c (Simplified)

```apex
Object: Quarterly_KPI_Summary__c

Core Fields:
- Quarterly_Reporting_Period__c (Master-Detail) *Required*
- Account__c (Lookup: Account) - Optional

60 KPI Fields (UNCHANGED):
- KPI_HR_01_Total_Headcount__c
- KPI_IS_02_Customer_NPS__c
- KPI_Inv_01_Portfolio_SDG_Exposure_Pct__c
- ... (all 60 fields)

Intensity Metrics (Formula fields):
- Revenue_Amount__c (Currency - manual entry)
- Emissions_Intensity_Per_Revenue__c (Formula)
- Energy_Intensity_Per_Employee__c (Formula)

REMOVED from v2.1:
- ❌ Summary_Type__c
- ❌ Submission_Status__c
- ❌ Submitted_By__c
- ❌ Is_External_Disclosure_View__c
- ❌ All variance fields
- ❌ Data quality tracking fields

Validation Rules: NONE
Workflows: NONE
```

---

### REMOVED Custom Objects

❌ `Quarterly_KPI_Qualitative__c` - Use DocumentClause directly  
❌ `KPI_Definition__c` - Use spreadsheet for definitions  
❌ `Environmental_Social_Link__c` - Not needed  
❌ `Materiality_Impact_Link__c` - Not needed  

---

### Standard NZC Objects - Minimal Changes

**StnryAssetCrbnFtprnt:** 1 field (Is_Estimated__c)  
**AnnualEmssnInventory:** 1 field (Is_Estimated__c)  
**EmployeeDevelopmentSum:** 1 field (Is_Estimated__c)  
**OrgIncidentSummary:** 0 fields  
**DocumentClause:** 0 custom fields (use standard)  

**Total Custom Fields on Standard Objects: 3** (down from 10 in v2.1, 23 in v2.0)

---

## What Got Removed

### Removed Automations

❌ **All Flows Removed:**
- Detect_Fluctuations_Create_DocumentClause
- KPI_Submission_Validation
- Aggregate_Platform_to_Group
- Auto_Create_Quarterly_Periods
- Calculate_Quarterly_KPIs

**Total Flows: 0** (down from 5 in v2.1, 6 in v2.0)

### Removed Features

❌ Evidence tracking and management  
❌ Submission workflows and approvals  
❌ Data quality dashboards  
❌ Automated platform aggregation  
❌ Variance analysis automation  
❌ Email alerts and notifications  

---

## Implementation

### Quarterly Process (Manual)

**Step 1: Create Period** (Admin, 5 minutes per quarter)
```
1. Create Quarterly_Reporting_Period__c record
2. Set Quarter, Year, Start/End dates
3. Save
```

**Step 2: Enter KPIs** (Users, 30 minutes per platform per quarter)
```
1. Create Quarterly_KPI_Summary__c record
2. Link to period
3. Optionally set Account__c
4. Enter 60 KPI values
5. Save
```

**Step 3: Add Narratives** (Users, as needed)
```
1. Create DocumentClause records
2. Add qualitative responses
3. Manually note KPI reference
```

**Step 4: Report** (Anyone)
```
1. Run standard reports
2. Export to Excel
3. Manual analysis
```

---

## Cost & Timeline

### Implementation Cost

| Component | Cost |
|-----------|------|
| Configuration | $8-12K |
| Development | $5-8K |
| Testing | $2-3K |
| Training | $2-3K |
| Documentation | $1-2K |
| **TOTAL** | **$18-28K** |

**Comparison:**
- v2.0 Complex: $82-117K
- v2.1 Simplified: $58-83K
- **v3.0 Minimal: $18-28K** ✅

**Savings: 71% vs v2.1, 76% vs v2.0**

---

### Implementation Timeline

**Phase 1: Setup** (1 sprint - 2 weeks)
- Create 2 custom objects
- Add 3 custom fields
- Create periods for 2026

**Phase 2: Reporting** (1 sprint - 2 weeks)
- Create report types
- Build 5 standard reports
- User training

**Total: 2 sprints (1 month)**

**Comparison:**
- v2.0: 14 sprints (7 months)
- v2.1: 10 sprints (5 months)
- **v3.0: 2 sprints (1 month)** ✅

---

### Annual Maintenance

| Item | Cost |
|------|------|
| Admin Support | $3-5K |
| Minor Enhancements | $2-3K |
| **TOTAL** | **$5-8K/year** |

**Comparison:**
- v2.0: $30-45K/year
- v2.1: $20-30K/year
- **v3.0: $5-8K/year** ✅

---

## Comparison Summary

| Metric | v2.0 | v2.1 | v3.0 | Change |
|--------|------|------|------|--------|
| **Custom Objects** | 8 | 6 | 2 | **-67%** |
| **Custom Fields (Std)** | 23 | 10 | 3 | **-70%** |
| **Custom Fields (Custom)** | 99 | 88 | 63 | **-28%** |
| **Flows** | 6 | 5 | 0 | **-100%** |
| **Apex Classes** | 9 | 4 | 0 | **-100%** |
| **Cost** | $82-117K | $58-83K | $18-28K | **-71%** |
| **Timeline** | 7 mo | 5 mo | 1 mo | **-80%** |
| **Maintenance** | $30-45K | $20-30K | $5-8K | **-73%** |

---

## When to Use Each Version

### Use v3.0 Minimal ($18-28K) If:

✅ Small organization (<500 employees)  
✅ Limited budget (<$30K)  
✅ Simple reporting needs  
✅ Few platforms (1-3)  
✅ Manual processes acceptable  
✅ Excel analysis is fine  

### Use v2.1 Simplified ($58-83K) If:

✅ Mid-size (500-5000 employees)  
✅ Moderate budget  
✅ Multiple platforms (4-10)  
✅ Need automation  
✅ Some regulatory requirements  

### Use v2.0 Complex ($82-117K) If:

✅ Large org (5000+ employees)  
✅ Many platforms (10+)  
✅ Complex regulations  
✅ Need full automation  
✅ Evidence management required  

---

## Benefits vs Trade-offs

### Benefits of v3.0

✅ **Extremely Low Cost** ($18-28K)  
✅ **Very Fast** (1 month)  
✅ **Simple to Use** (just forms)  
✅ **Low Maintenance** ($5-8K/year)  
✅ **Flexible** (no rigid workflows)  

### Trade-offs

⚠️ **Manual Work Required** (no automation)  
⚠️ **No Quality Controls** (no validation)  
⚠️ **No Evidence Trail** (manual filing)  
⚠️ **Limited Reporting** (basic only)  
⚠️ **Scalability Concerns** (manual doesn't scale)  

---

## Upgrade Path

Can upgrade from v3.0 to v2.1 later:

**Add Automation:** +$20-30K, +2 sprints  
**Add Aggregation:** +$15-25K, +2 sprints  
**Add Quality Controls:** +$10-15K, +1 sprint  

**Total Upgrade:** $45-70K, 5 sprints  
**Combined:** $63-98K (still less than v2.1!)

---

## Recommendation

### ✅ Start with v3.0 Minimal

**Why:**
1. Lowest risk - small investment
2. Fast value - live in 1 month
3. Learn first - understand needs
4. Upgrade later if needed
5. Budget friendly - <$30K

**Success Criteria:**
- Data entered for 2 quarters
- Reports provide value
- Manual process manageable

**Then Decide:**
- Working well? Stay with v3.0
- Too manual? Upgrade to v2.1
- Need full features? Jump to v2.0

---

## Summary

**v3.0 Minimal provides:**

| Feature | Status |
|---------|--------|
| 60 Quantitative KPIs | ✅ Manual entry |
| Qualitative KPIs | ✅ DocumentClause |
| Intensity Metrics | ✅ Formula fields |
| Data Quality Flag | ✅ Is_Estimated |
| Basic Reporting | ✅ Standard reports |
| Automation | ❌ None |
| Workflows | ❌ None |
| Aggregation | ❌ Manual |

**Cost:** $18-28K  
**Timeline:** 1 month  
**Maintenance:** $5-8K/year  
**Perfect for:** Small orgs, pilots, MVPs  

---

## Next Steps

1. Review minimal architecture
2. Confirm budget acceptable
3. Start Phase 1 (2 weeks)
4. Test with sample data
5. Evaluate after 2 quarters
6. Decide: Keep or upgrade

---

*Recommended for: Budget-conscious organizations, pilot programs, MVP implementations*
