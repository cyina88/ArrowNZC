# Implementation Checklist: Option 5 + Option 8B
## Detailed Task Tracking for Complete Solution

**Date:** February 11, 2026  
**Solution:** Import Management + v3.0 Minimal + Quarterly CFR Automation  
**Total Hours:** 240-245 hours  
**Timeline:** 6-7 weeks

---

## Week 1: Foundation Setup (40 hours)

### Day 1-2: Environment & Import Management (15 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Verify sandbox access and permissions | 1h | Admin | ⬜ | |
| Install Import Management package | 2h | Consultant | ⬜ | |
| Verify Import Management installation | 1h | Consultant | ⬜ | Check for errors |
| Review Import Management documentation | 2h | Consultant | ⬜ | |
| Create project folder structure | 0.5h | Consultant | ⬜ | |
| Set up version control | 0.5h | Consultant | ⬜ | Optional |
| **Subtotal** | **7h** | | | |

### Day 3-4: Core Objects - Quarterly_Reporting_Period__c (4 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create Quarterly_Reporting_Period__c object | 0.5h | Consultant | ⬜ | |
| Add Quarter__c field (Picklist: Q1-Q4) | 0.5h | Consultant | ⬜ | |
| Add Fiscal_Year__c field (Number) | 0.5h | Consultant | ⬜ | |
| Add Start_Date__c field (Date) | 0.5h | Consultant | ⬜ | |
| Add End_Date__c field (Date) | 0.5h | Consultant | ⬜ | |
| Add Period_Key__c formula field | 0.5h | Consultant | ⬜ | |
| Create validation rule (End Date > Start Date) | 0.5h | Consultant | ⬜ | |
| Configure page layout | 0.5h | Consultant | ⬜ | |
| **Subtotal** | **4h** | | | |

### Day 3-4: Core Objects - Quarterly_KPI_Summary__c (18 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create Quarterly_KPI_Summary__c object | 0.5h | Consultant | ⬜ | |
| Add Master-Detail to Quarterly_Reporting_Period__c | 0.5h | Consultant | ⬜ | |
| Add Account__c lookup field | 0.5h | Consultant | ⬜ | |
| Add HR KPI fields (10 fields) | 2h | Consultant | ⬜ | |
| Add Finance KPI fields (10 fields) | 2h | Consultant | ⬜ | |
| Add InfoSec KPI fields (10 fields) | 2h | Consultant | ⬜ | |
| Add Investment KPI fields (10 fields) | 2h | Consultant | ⬜ | |
| Add Environmental KPI fields (10 fields) | 2h | Consultant | ⬜ | |
| Add Governance KPI fields (10 fields) | 2h | Consultant | ⬜ | |
| Add Emissions_Intensity_Per_Revenue__c formula | 1h | Consultant | ⬜ | |
| Add Energy_Intensity_Per_Employee__c formula | 1h | Consultant | ⬜ | |
| Configure page layout | 1h | Consultant | ⬜ | |
| **Subtotal** | **18h** | | | |

### Day 5: Data Quality Fields (1.5 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Add Is_Estimated__c to StnryAssetCrbnFtprnt | 0.5h | Consultant | ⬜ | |
| Add Is_Estimated__c to AnnualEmssnInventory | 0.5h | Consultant | ⬜ | |
| Add Is_Estimated__c to EmployeeDevelopmentSum | 0.5h | Consultant | ⬜ | |
| Test field visibility | 0.5h | Consultant | ⬜ | |
| **Subtotal** | **1.5h** | | | |

### Day 5: Security Setup (6.5 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create profiles/permission sets | 2h | Consultant | ⬜ | |
| Configure field-level security | 2h | Consultant | ⬜ | |
| Create sharing rules (if needed) | 1h | Consultant | ⬜ | |
| Test security settings | 1h | Consultant | ⬜ | |
| Document security model | 0.5h | Consultant | ⬜ | |
| **Subtotal** | **6.5h** | | | |

**Week 1 Total: 40 hours**

---

## Week 2: Import Management Configuration (40 hours)

### Day 1-2: Import Management Setup (16 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Review Import Management metadata structure | 2h | Consultant | ⬜ | |
| Create ConsumptionSetting__mdt for KPIs | 4h | Consultant | ⬜ | |
| Create ConsumptionMapping__mdt records | 4h | Consultant | ⬜ | |
| Create ConsumptionGeneralMapping__mdt records | 2h | Consultant | ⬜ | |
| Configure NZCMasterSettings__c | 1h | Consultant | ⬜ | |
| Test Import Management batch processing | 2h | Consultant | ⬜ | |
| Fix configuration issues | 1h | Consultant | ⬜ | |
| **Subtotal** | **16h** | | | |

### Day 3-4: Custom Lightning Page (8 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create custom Lightning page | 1h | Consultant | ⬜ | |
| Group fields by category (HR, Finance, etc.) | 2h | Consultant | ⬜ | |
| Add help text to key fields | 2h | Consultant | ⬜ | |
| Configure mobile layout | 1h | Consultant | ⬜ | |
| Test form submission | 1h | Consultant | ⬜ | |
| Refine based on feedback | 1h | Consultant | ⬜ | |
| **Subtotal** | **8h** | | | |

### Day 3-4: Validation Rules (4 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create validation: Required fields | 1h | Consultant | ⬜ | |
| Create validation: Date ranges | 1h | Consultant | ⬜ | |
| Create validation: Numeric ranges | 1h | Consultant | ⬜ | |
| Test validation rules | 1h | Consultant | ⬜ | |
| **Subtotal** | **4h** | | | |

### Day 5: Testing & Refinement (12 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| End-to-end testing: Import Management | 3h | Consultant | ⬜ | |
| Test Excel import with sample data | 2h | Consultant | ⬜ | |
| Test custom form submission | 2h | Consultant | ⬜ | |
| Test validation rules | 1h | Consultant | ⬜ | |
| Fix issues found | 2h | Consultant | ⬜ | |
| User acceptance testing prep | 2h | Consultant | ⬜ | |
| **Subtotal** | **12h** | | | |

**Week 2 Total: 40 hours**

---

## Week 3: Flow Development (40 hours)

### Day 1-2: Quarter Determination (4 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Add Quarter__c formula to StnryAssetEnrgyUse | 1h | Consultant | ⬜ | |
| Add Year__c formula to StnryAssetEnrgyUse | 0.5h | Consultant | ⬜ | |
| Add Quarter__c formula to VehicleAssetEnrgyUse | 1h | Consultant | ⬜ | |
| Add Year__c formula to VehicleAssetEnrgyUse | 0.5h | Consultant | ⬜ | |
| Test formula calculations | 1h | Consultant | ⬜ | |
| **Subtotal** | **4h** | | | |

### Day 3-4: Record-Triggered Flows (16 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create flow: Create_Quarterly_CFR_From_StnryAssetEnrgyUse | 6h | Consultant | ⬜ | |
| - Trigger: After Create, After Update | | | | |
| - Determine quarter from EndDate | | | | |
| - Get Quarterly_Reporting_Period__c | | | | |
| - Get emission source and Account | | | | |
| - Call Apex action | | | | |
| Create flow: Create_Quarterly_CFR_From_VehicleAssetEnrgyUse | 6h | Consultant | ⬜ | |
| Test flows with sample data | 2h | Consultant | ⬜ | |
| Fix flow issues | 2h | Consultant | ⬜ | |
| **Subtotal** | **16h** | | | |

### Day 5: Apex Development (20 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create Apex class: NZC_QuarterlyCarbonFootprintAutomation | 8h | Consultant | ⬜ | |
| - processEnergyUseRecords() method | | | | |
| - determineQuarter() method | | | | |
| - findOrCreateCarbonFootprint() method | | | | |
| - aggregateConsumption() method | | | | |
| - updateCarbonFootprint() method | | | | |
| Create Apex test class | 6h | Consultant | ⬜ | |
| Achieve 75%+ code coverage | 2h | Consultant | ⬜ | |
| Deploy Apex classes | 1h | Consultant | ⬜ | |
| Fix deployment issues | 2h | Consultant | ⬜ | |
| Code review | 1h | Consultant | ⬜ | |
| **Subtotal** | **20h** | | | |

**Week 3 Total: 40 hours**

---

## Week 4: CFR Object Customization (40 hours)

### Day 1-2: Quarter Fields Testing (8 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Test adding Quarter__c to StnryAssetCrbnFtprnt | 2h | Consultant | ⬜ | Managed package test |
| If allowed: Add Quarter__c field | 1h | Consultant | ⬜ | |
| If allowed: Add Quarterly_Reporting_Period__c lookup | 1h | Consultant | ⬜ | |
| If allowed: Add Is_Quarterly_Record__c checkbox | 0.5h | Consultant | ⬜ | |
| Test adding Quarter__c to VehicleAssetCrbnFtprnt | 2h | Consultant | ⬜ | |
| Document results (allowed or not) | 0.5h | Consultant | ⬜ | |
| Plan fallback if not allowed | 1h | Consultant | ⬜ | |
| **Subtotal** | **8h** | | | |

### Day 3-4: Matching Logic (16 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Implement matching logic in Apex | 6h | Consultant | ⬜ | |
| - Match by SourceId + Quarter + Year | | | | |
| - Handle multiple EUR records | | | | |
| - Handle existing vs. new CFR | | | | |
| Test matching with 1 EUR record | 2h | Consultant | ⬜ | |
| Test matching with 10+ EUR records | 2h | Consultant | ⬜ | |
| Test quarter boundary cases | 2h | Consultant | ⬜ | |
| Test error handling | 2h | Consultant | ⬜ | |
| Fix issues found | 2h | Consultant | ⬜ | |
| **Subtotal** | **16h** | | | |

### Day 5: Testing & Refinement (16 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| End-to-end testing: EUR → CFR | 4h | Consultant | ⬜ | |
| Test aggregation scenarios | 4h | Consultant | ⬜ | |
| Test performance with large datasets | 2h | Consultant | ⬜ | |
| Refine logic based on test results | 4h | Consultant | ⬜ | |
| Document edge cases handled | 2h | Consultant | ⬜ | |
| **Subtotal** | **16h** | | | |

**Week 4 Total: 40 hours**

---

## Week 5: Reports & Dashboards (40 hours)

### Day 1-2: Custom Report Types (4 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create report type: Quarterly KPIs with CFR | 1h | Consultant | ⬜ | |
| Create report type: Quarterly KPIs with Account | 1h | Consultant | ⬜ | |
| Create report type: CFR with Employee Demographics | 1h | Consultant | ⬜ | |
| Test report types | 1h | Consultant | ⬜ | |
| **Subtotal** | **4h** | | | |

### Day 3-4: Pre-Built Reports (20 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Report 1: Quarterly KPI Summary | 3h | Consultant | ⬜ | |
| Report 2: Intensity Metrics Report | 4h | Consultant | ⬜ | |
| Report 3: Platform Comparison Report | 4h | Consultant | ⬜ | |
| Report 4: Quarterly CFR Summary | 3h | Consultant | ⬜ | |
| Report 5: YoY Comparison Report | 4h | Consultant | ⬜ | |
| Test all reports with sample data | 2h | Consultant | ⬜ | |
| **Subtotal** | **20h** | | | |

### Day 5: Lightning Report Formulas (16 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create formula: Emission_Per_FTE__c | 3h | Consultant | ⬜ | |
| Create formula: Emission_Per_kWh__c | 3h | Consultant | ⬜ | |
| Create formula: QoQ_Intensity_Variance__c | 4h | Consultant | ⬜ | |
| Create formula: YoY_Intensity_Variance__c | 4h | Consultant | ⬜ | |
| Test formulas in reports | 2h | Consultant | ⬜ | |
| **Subtotal** | **16h** | | | |

**Week 5 Total: 40 hours**

---

## Week 6: Integration & Documentation (40 hours)

### Day 1-2: Integration Testing (16 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Test end-to-end flow | 4h | Consultant | ⬜ | |
| - Import Excel → EUR → CFR → KPI | | | | |
| Test error scenarios | 4h | Consultant | ⬜ | |
| - Invalid data, missing fields, duplicates | | | | |
| Fix issues found | 4h | Consultant | ⬜ | |
| Performance testing | 2h | Consultant | ⬜ | |
| Load testing | 2h | Consultant | ⬜ | |
| **Subtotal** | **16h** | | | |

### Day 3-4: UAT Prep (10 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create UAT test scripts | 3h | Consultant | ⬜ | |
| Prepare sample data sets | 2h | Consultant | ⬜ | |
| Create user training materials | 3h | Consultant | ⬜ | |
| Schedule UAT sessions | 1h | Consultant | ⬜ | |
| Prepare UAT environment | 1h | Consultant | ⬜ | |
| **Subtotal** | **10h** | | | |

### Day 5: Documentation (14 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Technical documentation | 4h | Consultant | ⬜ | |
| - Architecture overview | | | | |
| - Data model diagram | | | | |
| - Flow diagrams | | | | |
| - Apex class documentation | | | | |
| User documentation | 5h | Consultant | ⬜ | |
| - How to enter KPIs manually | | | | |
| - How to import via Excel | | | | |
| - How to run reports | | | | |
| - How to interpret intensity metrics | | | | |
| Admin documentation | 3h | Consultant | ⬜ | |
| - How to configure Import Management | | | | |
| - How to troubleshoot issues | | | | |
| - How to maintain the solution | | | | |
| Review and refine documentation | 2h | Consultant | ⬜ | |
| **Subtotal** | **14h** | | | |

**Week 6 Total: 40 hours**

---

## Week 7: Deployment & Training (40 hours)

### Day 1-2: Change Set Creation (12 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Create change set with all components | 4h | Consultant | ⬜ | |
| - Custom objects | | | | |
| - Custom fields | | | | |
| - Flows | | | | |
| - Apex classes | | | | |
| - Custom metadata | | | | |
| - Reports | | | | |
| - Page layouts | | | | |
| Validate change set | 2h | Consultant | ⬜ | |
| Fix validation errors | 2h | Consultant | ⬜ | |
| Document change set contents | 1h | Consultant | ⬜ | |
| Get approval for deployment | 1h | Consultant | ⬜ | |
| Prepare deployment plan | 2h | Consultant | ⬜ | |
| **Subtotal** | **12h** | | | |

### Day 3: Sandbox Deployment (8 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Deploy change set to sandbox | 1h | Consultant | ⬜ | |
| Verify deployment (no errors) | 1h | Consultant | ⬜ | |
| Test critical paths in sandbox | 3h | Consultant | ⬜ | |
| Fix any deployment issues | 2h | Consultant | ⬜ | |
| Final sandbox validation | 1h | Consultant | ⬜ | |
| **Subtotal** | **8h** | | | |

### Day 4: User Training (7 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Training session 1: Manual KPI entry | 1h | Consultant | ⬜ | |
| Training session 2: Excel import | 1h | Consultant | ⬜ | |
| Training session 3: Reports and dashboards | 1h | Consultant | ⬜ | |
| Q&A session | 0.5h | Consultant | ⬜ | |
| Record training sessions | 0.5h | Consultant | ⬜ | |
| Create training videos (optional) | 2h | Consultant | ⬜ | |
| Distribute training materials | 0.5h | Consultant | ⬜ | |
| Follow-up with users | 0.5h | Consultant | ⬜ | |
| **Subtotal** | **7h** | | | |

### Day 5: Production Deployment (13 hours)

| Task | Hours | Owner | Status | Notes |
|------|-------|-------|--------|-------|
| Final change set validation | 1h | Consultant | ⬜ | |
| Deploy to production | 1h | Consultant | ⬜ | |
| Verify deployment | 1h | Consultant | ⬜ | |
| Test critical paths in production | 3h | Consultant | ⬜ | |
| Go-live support (monitor for issues) | 4h | Consultant | ⬜ | |
| Address urgent issues | 2h | Consultant | ⬜ | |
| Document go-live results | 1h | Consultant | ⬜ | |
| **Subtotal** | **13h** | | | |

**Week 7 Total: 40 hours**

---

## Total Hours Summary

| Week | Hours | Cumulative |
|------|-------|------------|
| Week 1 | 40h | 40h |
| Week 2 | 40h | 80h |
| Week 3 | 40h | 120h |
| Week 4 | 40h | 160h |
| Week 5 | 40h | 200h |
| Week 6 | 40h | 240h |
| Week 7 | 40h | 280h |
| **TOTAL** | **280h** | |

**Note:** Actual hours may vary. This checklist includes buffer time for testing and refinement.

---

## Status Legend

- ⬜ = Not Started
- 🟡 = In Progress
- ✅ = Complete
- ❌ = Blocked
- ⚠️ = Needs Attention

---

## Notes Section

Use this space to track issues, blockers, or important decisions:

**Week 1 Notes:**
- 

**Week 2 Notes:**
- 

**Week 3 Notes:**
- 

**Week 4 Notes:**
- 

**Week 5 Notes:**
- 

**Week 6 Notes:**
- 

**Week 7 Notes:**
- 

---

*Use this checklist to track progress throughout the 6-7 week implementation. Update status regularly and document any issues or blockers.*
