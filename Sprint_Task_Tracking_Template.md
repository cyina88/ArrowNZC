# Sprint Task Tracking Template
## For Project Managers and Consultants

**Project:** Net Zero Cloud Quarterly KPI Solution  
**Date:** February 11, 2026

---

## How to Use This Template

1. **Copy the appropriate sprint section** for your chosen option (180h or 220h)
2. **Update Status column** as tasks progress:
   - ⬜ Not Started
   - 🔄 In Progress
   - ✅ Complete
   - ⚠️ Blocked
   - ❌ Cancelled
3. **Track hours** in the "Actual Hours" column
4. **Add notes** in the "Notes" column for blockers, dependencies, or changes

---

## Option 1: Ultra-Minimal (180 Hours) - Sprint Tracking

### SPRINT 1: Foundation (40 hours)
**Duration:** Week 1  
**Goal:** Core data model deployed

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 1.1 | Create Quarterly_Reporting_Period__c | 4h | | ⬜ | | |
| 1.1.1 | Object definition (5 fields) | 1h | | ⬜ | | |
| 1.1.2 | Page layout | 0.5h | | ⬜ | | |
| 1.1.3 | Create Q1-Q4 2026/2027 records | 0.5h | | ⬜ | | |
| 1.1.4 | List views (2) | 0.5h | | ⬜ | | |
| 1.1.5 | Security setup | 1h | | ⬜ | | |
| 1.1.6 | Test | 0.5h | | ⬜ | | |
| 1.2 | Create Quarterly_KPI_Summary__c | 18h | | ⬜ | | |
| 1.2.1 | Object definition | 1h | | ⬜ | | |
| 1.2.2 | Core fields (3) | 1h | | ⬜ | | |
| 1.2.3 | Create 60 KPI fields | 10h | | ⬜ | | |
| 1.2.4 | Create 2 formula fields | 2h | | ⬜ | | |
| 1.2.5 | Page layout | 2h | | ⬜ | | |
| 1.2.6 | List views (3) | 1h | | ⬜ | | |
| 1.2.7 | Security setup | 1h | | ⬜ | | |
| 1.3 | Add Is_Estimated__c to 3 objects | 1.5h | | ⬜ | | |
| 1.3.1 | StnryAssetCrbnFtprnt | 0.5h | | ⬜ | | |
| 1.3.2 | AnnualEmssnInventory | 0.5h | | ⬜ | | |
| 1.3.3 | EmployeeDevelopmentSum | 0.5h | | ⬜ | | |
| 1.4 | Security configuration | 6.5h | | ⬜ | | |
| 1.4.1 | Permission set: ESG Admin | 1.5h | | ⬜ | | |
| 1.4.2 | Permission set: Business Owner | 2h | | ⬜ | | |
| 1.4.3 | Permission set: Read-Only | 1h | | ⬜ | | |
| 1.4.4 | Object-level security | 1h | | ⬜ | | |
| 1.4.5 | Field-level security | 0.5h | | ⬜ | | |
| 1.4.6 | Test access | 0.5h | | ⬜ | | |
| 1.5 | Start CSV template for Data Loader | 4h | | ⬜ | | |
| 1.5.1 | Design CSV structure | 1h | | ⬜ | | |
| 1.5.2 | Create CSV template | 1h | | ⬜ | | |
| 1.5.3 | Create Excel version | 1.5h | | ⬜ | | |
| 1.5.4 | Test import | 0.5h | | ⬜ | | |
| 1.6 | Buffer/Contingency | 6h | | ⬜ | | |
| **TOTAL** | **40h** | | | | |

**Sprint 1 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

### SPRINT 2: Reporting & Tools (40 hours)
**Duration:** Week 2  
**Goal:** Reporting functional, data entry tools ready

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 2.1 | Create custom report type | 1h | | ⬜ | | |
| 2.1.1 | Report type: KPI Summary with Account | 0.5h | | ⬜ | | |
| 2.1.2 | Configure available fields | 0.5h | | ⬜ | | |
| 2.2 | Build 2 essential reports | 3.5h | | ⬜ | | |
| 2.2.1 | Report 1: Quarterly KPI Summary by Platform | 2h | | ⬜ | | |
| 2.2.2 | Report 2: Data Quality - Estimated Flags | 1.5h | | ⬜ | | |
| 2.3 | Create additional list views | 1.5h | | ⬜ | | |
| 2.3.1 | 3 more views for KPI Summary | 1h | | ⬜ | | |
| 2.3.2 | 2 more views for Reporting Period | 0.5h | | ⬜ | | |
| 2.4 | Finish CSV template and Data Loader guide | 4h | | ⬜ | | |
| 2.4.1 | Complete Excel template with instructions | 1.5h | | ⬜ | | |
| 2.4.2 | Create Data Loader import guide | 2h | | ⬜ | | |
| 2.4.3 | Test bulk import | 0.5h | | ⬜ | | |
| 2.5 | Configure DocumentClause for qualitative KPIs | 4h | | ⬜ | | |
| 2.5.1 | Create record type: ESG_KPI | 1h | | ⬜ | | |
| 2.5.2 | Update page layout | 1h | | ⬜ | | |
| 2.5.3 | Create list view | 0.5h | | ⬜ | | |
| 2.5.4 | Document usage process | 1h | | ⬜ | | |
| 2.5.5 | Test workflow | 0.5h | | ⬜ | | |
| 2.6 | Unit testing | 12h | | ⬜ | | |
| 2.6.1 | Test Quarterly_Reporting_Period__c | 2h | | ⬜ | | |
| 2.6.2 | Test Quarterly_KPI_Summary__c | 8h | | ⬜ | | |
| 2.6.3 | Test data quality fields | 1h | | ⬜ | | |
| 2.6.4 | Test DocumentClause | 1h | | ⬜ | | |
| 2.7 | Buffer/Contingency | 14h | | ⬜ | | |
| **TOTAL** | **40h** | | | | |

**Sprint 2 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

### SPRINT 3: Testing (40 hours)
**Duration:** Week 3  
**Goal:** Integration testing complete, UAT ready

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 3.1 | Integration testing | 8h | | ⬜ | | |
| 3.1.1 | End-to-end manual entry test | 4h | | ⬜ | | |
| 3.1.2 | Data Loader bulk import test | 3h | | ⬜ | | |
| 3.1.3 | Qualitative KPI test | 1h | | ⬜ | | |
| 3.2 | UAT preparation | 5h | | ⬜ | | |
| 3.2.1 | Create UAT test scenarios (6) | 2h | | ⬜ | | |
| 3.2.2 | Prepare test data | 1.5h | | ⬜ | | |
| 3.2.3 | Document known issues | 1h | | ⬜ | | |
| 3.2.4 | Create UAT sign-off checklist | 0.5h | | ⬜ | | |
| 3.3 | Start technical documentation | 15h | | ⬜ | | |
| 3.3.1 | Data model documentation | 6h | | ⬜ | | |
| 3.3.2 | Configuration documentation | 5h | | ⬜ | | |
| 3.3.3 | Deployment documentation | 4h | | ⬜ | | |
| 3.4 | Start user documentation | 12h | | ⬜ | | |
| 3.4.1 | Business Owner guide (manual entry) | 4h | | ⬜ | | |
| 3.4.2 | Business Owner guide (CSV prep) | 3h | | ⬜ | | |
| 3.4.3 | ESG Admin guide (Data Loader) | 4h | | ⬜ | | |
| 3.4.4 | FAQ | 1h | | ⬜ | | |
| **TOTAL** | **40h** | | | | |

**Sprint 3 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

### SPRINT 4: Documentation & Training (40 hours)
**Duration:** Week 4  
**Goal:** Documentation complete, training delivered

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 4.1 | Finish user documentation | 8h | | ⬜ | | |
| 4.1.1 | Complete Business Owner guides | 4h | | ⬜ | | |
| 4.1.2 | Complete ESG Admin guides | 3h | | ⬜ | | |
| 4.1.3 | Add screenshots | 1h | | ⬜ | | |
| 4.2 | Create training materials | 8h | | ⬜ | | |
| 4.2.1 | Training presentation (slides) | 3h | | ⬜ | | |
| 4.2.2 | Quick reference card | 2h | | ⬜ | | |
| 4.2.3 | Screen demo video (10 min) | 2h | | ⬜ | | |
| 4.2.4 | Training agenda | 1h | | ⬜ | | |
| 4.3 | Deliver training | 7h | | ⬜ | | |
| 4.3.1 | Business Owner training (2h) | 2h | | ⬜ | | |
| 4.3.2 | ESG Admin training (3h) | 3h | | ⬜ | | |
| 4.3.3 | Q&A and support | 2h | | ⬜ | | |
| 4.4 | Create change set | 8h | | ⬜ | | |
| 4.4.1 | Create outbound change set | 1h | | ⬜ | | |
| 4.4.2 | Add all components | 2h | | ⬜ | | |
| 4.4.3 | Validate change set | 1h | | ⬜ | | |
| 4.4.4 | Document component list | 1h | | ⬜ | | |
| 4.4.5 | Test deployment (if staging available) | 3h | | ⬜ | | |
| 4.5 | Deployment documentation | 6h | | ⬜ | | |
| 4.5.1 | Deployment runbook | 2h | | ⬜ | | |
| 4.5.2 | Rollback plan | 1.5h | | ⬜ | | |
| 4.5.3 | Stakeholder review meeting | 2h | | ⬜ | | |
| 4.5.4 | Update docs based on feedback | 0.5h | | ⬜ | | |
| 4.6 | Buffer/Contingency | 3h | | ⬜ | | |
| **TOTAL** | **40h** | | | | |

**Sprint 4 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

### SPRINT 5: Finalization (20 hours)
**Duration:** Week 5  
**Goal:** Ready for production deployment

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 5.1 | Finalize all documentation | 8h | | ⬜ | | |
| 5.1.1 | Update with final screenshots | 3h | | ⬜ | | |
| 5.1.2 | Create post-deployment support guide | 2h | | ⬜ | | |
| 5.1.3 | Create handoff checklist | 1h | | ⬜ | | |
| 5.1.4 | Final walkthrough with support team | 2h | | ⬜ | | |
| 5.2 | Final testing (if needed) | 4h | | ⬜ | | |
| 5.2.1 | Smoke test in sandbox | 2h | | ⬜ | | |
| 5.2.2 | Fix any issues | 2h | | ⬜ | | |
| 5.3 | Deployment runbook finalization | 2h | | ⬜ | | |
| 5.3.1 | Final review | 1h | | ⬜ | | |
| 5.3.2 | Update based on feedback | 1h | | ⬜ | | |
| 5.4 | Handoff preparation | 6h | | ⬜ | | |
| 5.4.1 | Prepare handoff materials | 2h | | ⬜ | | |
| 5.4.2 | Conduct handoff meeting | 2h | | ⬜ | | |
| 5.4.3 | Document handoff | 2h | | ⬜ | | |
| **TOTAL** | **20h** | | | | |

**Sprint 5 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

## Option 2: Import Management + v3.0 Minimal (220 Hours) - Sprint Tracking

### SPRINT 1: Foundation Part 1 (40 hours)
**Duration:** Week 1  
**Goal:** Import Management installed, core objects started

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 1.1 | Install Import Management package | 15h | | ⬜ | | |
| 1.1.1 | Install package | 2-3h | | ⬜ | | |
| 1.1.2 | Configure NZCMasterSettings__c | 1-2h | | ⬜ | | |
| 1.1.3 | Create ImportRecord__c custom fields (65) | 8-10h | | ⬜ | | |
| 1.1.4 | Test base functionality | 3-4h | | ⬜ | | |
| 1.1.5 | Document installation | 1h | | ⬜ | | |
| 1.2 | Create Quarterly_Reporting_Period__c | 6h | | ⬜ | | |
| 1.2.1 | Object definition (5 fields) | 2h | | ⬜ | | |
| 1.2.2 | Page layout | 1h | | ⬜ | | |
| 1.2.3 | List views (3) | 1h | | ⬜ | | |
| 1.2.4 | Validation rule | 0.5h | | ⬜ | | |
| 1.2.5 | Create Q1-Q4 2026/2027 records | 1h | | ⬜ | | |
| 1.2.6 | Security | 0.5h | | ⬜ | | |
| 1.3 | Start Quarterly_KPI_Summary__c | 14h | | ⬜ | | |
| 1.3.1 | Object definition | 1h | | ⬜ | | |
| 1.3.2 | Core fields (3) | 1h | | ⬜ | | |
| 1.3.3 | Create 60 KPI fields | 8h | | ⬜ | | |
| 1.3.4 | Create 2 formula fields | 2h | | ⬜ | | |
| 1.3.5 | Page layout | 1h | | ⬜ | | |
| 1.3.6 | List views (3) | 1h | | ⬜ | | |
| 1.4 | Add Is_Estimated__c to 3 objects | 4h | | ⬜ | | |
| 1.4.1 | Add fields | 1.5h | | ⬜ | | |
| 1.4.2 | Update layouts | 1.5h | | ⬜ | | |
| 1.4.3 | Test | 1h | | ⬜ | | |
| 1.5 | Buffer/Contingency | 1h | | ⬜ | | |
| **TOTAL** | **40h** | | | | |

**Sprint 1 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

### SPRINT 2: Foundation Part 2 (40 hours)
**Duration:** Week 2  
**Goal:** Core objects complete, Import Management configured

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 2.1 | Finish Quarterly_KPI_Summary__c | 3h | | ⬜ | | |
| 2.1.1 | Security setup | 1h | | ⬜ | | |
| 2.1.2 | Final testing | 2h | | ⬜ | | |
| 2.2 | Configure Import Management for KPIs | 16h | | ⬜ | | |
| 2.2.1 | Create ConsumptionSetting__mdt | 2h | | ⬜ | | |
| 2.2.2 | Create 60 ConsumptionMapping__mdt (bulk) | 2h | | ⬜ | | |
| 2.2.3 | Create 2 ConsumptionGeneralMapping__mdt | 2h | | ⬜ | | |
| 2.2.4 | Update NZCMasterSettings__c | 2h | | ⬜ | | |
| 2.2.5 | Test import flow | 8h | | ⬜ | | |
| 2.3 | Create Excel template | 6h | | ⬜ | | |
| 2.3.1 | Design template structure | 2h | | ⬜ | | |
| 2.3.2 | Create Excel template (62 columns) | 2h | | ⬜ | | |
| 2.3.3 | Add instructions and help text | 1h | | ⬜ | | |
| 2.3.4 | Test with sample data | 1h | | ⬜ | | |
| 2.4 | Security configuration | 6h | | ⬜ | | |
| 2.4.1 | Permission sets (3) | 4h | | ⬜ | | |
| 2.4.2 | Object/field-level security | 1h | | ⬜ | | |
| 2.4.3 | Test access | 1h | | ⬜ | | |
| 2.5 | Buffer/Contingency | 9h | | ⬜ | | |
| **TOTAL** | **40h** | | | | |

**Sprint 2 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

### SPRINT 3: Integration (40 hours)
**Duration:** Week 3  
**Goal:** Entry forms and reports complete

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 3.1 | Build manual entry form (Lightweight) | 12h | | ⬜ | | |
| 3.1.1 | Create Lightning page | 4h | | ⬜ | | |
| 3.1.2 | Configure sections | 2h | | ⬜ | | |
| 3.1.3 | Add field help text | 2h | | ⬜ | | |
| 3.1.4 | Configure visibility | 1h | | ⬜ | | |
| 3.1.5 | Test form entry | 2h | | ⬜ | | |
| 3.1.6 | Create quick action | 1h | | ⬜ | | |
| 3.2 | Create custom report type | 2h | | ⬜ | | |
| 3.2.1 | Report type: KPI Summary | 1h | | ⬜ | | |
| 3.2.2 | Configure fields | 1h | | ⬜ | | |
| 3.3 | Build 5 reports | 10h | | ⬜ | | |
| 3.3.1 | Quarterly KPI Summary | 2h | | ⬜ | | |
| 3.3.2 | Platform Comparison (matrix) | 2h | | ⬜ | | |
| 3.3.3 | Intensity Metrics | 1.5h | | ⬜ | | |
| 3.3.4 | Estimated Data Report | 1.5h | | ⬜ | | |
| 3.3.5 | YoY Comparison | 2h | | ⬜ | | |
| 3.3.6 | List views (6) | 1h | | ⬜ | | |
| 3.4 | Integration testing | 15h | | ⬜ | | |
| 3.4.1 | Test Import Management flow | 8h | | ⬜ | | |
| 3.4.2 | Test manual entry | 4h | | ⬜ | | |
| 3.4.3 | End-to-end testing | 3h | | ⬜ | | |
| 3.5 | Buffer/Contingency | 1h | | ⬜ | | |
| **TOTAL** | **40h** | | | | |

**Sprint 3 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

### SPRINT 4: Documentation Part 1 (40 hours)
**Duration:** Week 4  
**Goal:** User documentation complete

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 4.1 | User documentation for Business Owners | 10h | | ⬜ | | |
| 4.1.1 | Excel template guide | 3h | | ⬜ | | |
| 4.1.2 | Manual entry form guide | 3h | | ⬜ | | |
| 4.1.3 | When to use which method | 1h | | ⬜ | | |
| 4.1.4 | Screenshot walkthrough | 3h | | ⬜ | | |
| 4.2 | User documentation for ESG Admins | 10h | | ⬜ | | |
| 4.2.1 | Import Management operation guide | 4h | | ⬜ | | |
| 4.2.2 | Error handling guide | 2h | | ⬜ | | |
| 4.2.3 | Batch processing guide | 1h | | ⬜ | | |
| 4.2.4 | Report generation guide | 2h | | ⬜ | | |
| 4.2.5 | Troubleshooting guide | 1h | | ⬜ | | |
| 4.3 | Technical documentation | 12h | | ⬜ | | |
| 4.3.1 | Data model documentation | 4h | | ⬜ | | |
| 4.3.2 | Import Management configuration | 4h | | ⬜ | | |
| 4.3.3 | Deployment guide | 2h | | ⬜ | | |
| 4.3.4 | Support guide | 2h | | ⬜ | | |
| 4.4 | Training materials | 4h | | ⬜ | | |
| 4.4.1 | Training presentation | 2h | | ⬜ | | |
| 4.4.2 | Quick reference cards | 1h | | ⬜ | | |
| 4.4.3 | Demo scenarios | 1h | | ⬜ | | |
| 4.5 | Buffer/Contingency | 4h | | ⬜ | | |
| **TOTAL** | **40h** | | | | |

**Sprint 4 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

### SPRINT 5: Training & Deployment Prep (40 hours)
**Duration:** Week 5  
**Goal:** Training delivered, deployment package ready

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 5.1 | Deliver training | 12h | | ⬜ | | |
| 5.1.1 | Business Owner training (2 sessions × 2h) | 4h | | ⬜ | | |
| 5.1.2 | ESG Admin training (1 session × 3h) | 3h | | ⬜ | | |
| 5.1.3 | Q&A and follow-up | 3h | | ⬜ | | |
| 5.1.4 | Office hours | 2h | | ⬜ | | |
| 5.2 | Create change set | 8h | | ⬜ | | |
| 5.2.1 | Create outbound change set | 1h | | ⬜ | | |
| 5.2.2 | Add components | 2h | | ⬜ | | |
| 5.2.3 | Validate | 1h | | ⬜ | | |
| 5.2.4 | Document component list | 1h | | ⬜ | | |
| 5.2.5 | Test deployment (if staging) | 3h | | ⬜ | | |
| 5.3 | Deployment documentation | 6h | | ⬜ | | |
| 5.3.1 | Deployment runbook | 2h | | ⬜ | | |
| 5.3.2 | Rollback plan | 1.5h | | ⬜ | | |
| 5.3.3 | Stakeholder review | 2h | | ⬜ | | |
| 5.3.4 | Update docs | 0.5h | | ⬜ | | |
| 5.4 | Finalize handoff materials | 8h | | ⬜ | | |
| 5.4.1 | Update documentation | 3h | | ⬜ | | |
| 5.4.2 | Post-deployment support guide | 2h | | ⬜ | | |
| 5.4.3 | Handoff checklist | 1h | | ⬜ | | |
| 5.4.4 | Walkthrough with support | 2h | | ⬜ | | |
| 5.5 | Buffer/Contingency | 6h | | ⬜ | | |
| **TOTAL** | **40h** | | | | |

**Sprint 5 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

### SPRINT 6: Finalization (20 hours)
**Duration:** Week 6  
**Goal:** Ready for production deployment

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| 6.1 | Final documentation updates | 4h | | ⬜ | | |
| 6.1.1 | Update screenshots | 2h | | ⬜ | | |
| 6.1.2 | Final review | 1h | | ⬜ | | |
| 6.1.3 | Corrections | 1h | | ⬜ | | |
| 6.2 | Final testing | 4h | | ⬜ | | |
| 6.2.1 | Smoke test | 2h | | ⬜ | | |
| 6.2.2 | Fix issues | 2h | | ⬜ | | |
| 6.3 | Handoff meeting | 2h | | ⬜ | | |
| 6.3.1 | Conduct handoff | 1h | | ⬜ | | |
| 6.3.2 | Document handoff | 1h | | ⬜ | | |
| 6.4 | Buffer/Contingency | 10h | | ⬜ | | |
| **TOTAL** | **20h** | | | | |

**Sprint 6 Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

## Deployment Sprint (60 Hours) - Same for Both Options

### DEPLOYMENT: Production Go-Live (60 hours)
**Duration:** Week 6 (180h) or Week 7 (220h)  
**Goal:** Production go-live

| Task ID | Task | Est. Hours | Actual Hours | Status | Owner | Notes |
|---------|------|------------|--------------|--------|-------|-------|
| D.1 | Deploy to production | 10h | | ⬜ | | |
| D.1.1 | Upload change set | 1h | | ⬜ | | |
| D.1.2 | Deploy change set | 2h | | ⬜ | | |
| D.1.3 | Verify deployment | 1.5h | | ⬜ | | |
| D.1.4 | Configure production settings | 2h | | ⬜ | | |
| D.1.5 | Create period records | 1h | | ⬜ | | |
| D.1.6 | Assign permission sets | 1.5h | | ⬜ | | |
| D.1.7 | Smoke test | 1h | | ⬜ | | |
| D.2 | Historical data import | 5h | | ⬜ | | |
| D.2.1 | Prepare historical CSV | 1h | | ⬜ | | |
| D.2.2 | Import (Data Loader OR Excel) | 1h | | ⬜ | | |
| D.2.3 | Verify all records | 1.5h | | ⬜ | | |
| D.2.4 | Spot check formulas | 1h | | ⬜ | | |
| D.2.5 | Document issues | 0.5h | | ⬜ | | |
| D.3 | User acceptance testing | 15h | | ⬜ | | |
| D.3.1 | Run 6 UAT scenarios | 6h | | ⬜ | | |
| D.3.2 | User feedback session | 2h | | ⬜ | | |
| D.3.3 | Document issues | 1h | | ⬜ | | |
| D.3.4 | Prioritize issues | 1h | | ⬜ | | |
| D.3.5 | Fix P1 issues | 4h | | ⬜ | | |
| D.3.6 | Retest P1 fixes | 1h | | ⬜ | | |
| D.4 | Post-deployment stabilization | 15h | | ⬜ | | |
| D.4.1 | Fix P2 issues | 6h | | ⬜ | | |
| D.4.2 | Update documentation | 3h | | ⬜ | | |
| D.4.3 | Final user training (office hours) | 3h | | ⬜ | | |
| D.4.4 | UAT sign-off | 1h | | ⬜ | | |
| D.4.5 | Handoff to support | 2h | | ⬜ | | |
| D.5 | Contingency buffer | 15h | | ⬜ | | |
| **TOTAL** | **60h** | | | | |

**Deployment Status:** ⬜ Not Started  
**Completion:** 0%  
**Blockers:** None

---

## Sprint Status Summary

### Overall Project Status

| Sprint | Status | Completion | Blockers | Notes |
|--------|--------|------------|----------|-------|
| Sprint 1 | ⬜ | 0% | None | |
| Sprint 2 | ⬜ | 0% | None | |
| Sprint 3 | ⬜ | 0% | None | |
| Sprint 4 | ⬜ | 0% | None | |
| Sprint 5 | ⬜ | 0% | None | |
| Sprint 6 | ⬜ | 0% | None | (220h only) |
| Deployment | ⬜ | 0% | None | |

---

## Notes Section

### Blockers Log

| Date | Blocker | Impact | Resolution | Status |
|------|---------|--------|------------|--------|
| | | | | |

---

### Change Log

| Date | Change | Reason | Impact | Approved By |
|------|--------|--------|--------|-------------|
| | | | | |

---

*Use this template to track progress throughout the project. Update status regularly and document blockers and changes.*
