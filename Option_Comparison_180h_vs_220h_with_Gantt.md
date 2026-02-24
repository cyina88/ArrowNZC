# Detailed Option Comparison: 180-Hour vs 220-Hour Solution
## User Stories, Value Delivered, Gantt Charts & Sprint Plans

**Date:** February 11, 2026  
**Comparison:** Ultra-Minimal (180h) vs Import Management + v3.0 Minimal (220h)

---

## Executive Summary

| Aspect | Ultra-Minimal (180h) | Import Mgmt + v3.0 (220h) | Difference |
|--------|---------------------|---------------------------|------------|
| **Build Hours** | 180 hours | 220 hours | +40 hours |
| **Deploy Hours** | 60 hours | 60 hours | Same |
| **Total Cost** | $36,000-$48,000 | $42,000-$56,000 | +$6,000-$8,000 |
| **User Stories Fulfilled** | 7/12 (58%) | 9/12 (75%) | +2 stories |
| **Must-Have Coverage** | 7/7 (100%) | 7/7 (100%) | Same |
| **User Experience** | ⚠️ Basic | ✅ Good | Better UX |
| **Scalability** | ⚠️ Limited | ✅ High | More scalable |
| **Admin Burden** | ⚠️ High | ✅ Low | Less admin work |

---

## User Story Comparison Matrix

### Must-Have Requirements (7 Stories)

| User Story | Requirement | Ultra-Minimal (180h) | Import Mgmt + v3.0 (220h) | Value Difference |
|------------|-------------|---------------------|--------------------------|------------------|
| **US-018** | Enter ESG KPIs Quarterly | ✅ **Manual entry** via standard Salesforce UI<br>• 15-20 min per platform<br>• Standard "New" button<br>• No validation | ✅ **Dual entry methods**<br>• Manual via custom form (10 min)<br>• Bulk via Excel import (self-service)<br>• Basic validation | **+40h value:** Self-service bulk import saves 2-4 hours/month admin time |
| **US-014** | Flag Estimated vs Measured | ✅ **Checkbox fields** on 3 objects<br>• StnryAssetCrbnFtprnt<br>• AnnualEmssnInventory<br>• EmployeeDevelopmentSum | ✅ **Same** checkbox fields<br>• Plus visible in reports<br>• Plus data quality dashboard | **Same** - Both deliver equally |
| **US-016** | Document Fluctuations | ✅ **Manual** DocumentClause entries<br>• No auto-detection<br>• Manual linking to periods | ✅ **Same** manual entries<br>• Plus fluctuation report<br>• Plus YoY comparison report | **+10h value:** Pre-built reports save 1-2 hours/quarter analysis time |
| **US-063** | Emissions Intensity (tCO2e/£m) | ✅ **Formula field** calculates automatically<br>• Basic formula<br>• Visible in reports | ✅ **Same** formula field<br>• Plus dedicated intensity report<br>• Plus YoY comparison | **+4h value:** Dedicated report saves 30 min/quarter |
| **US-065** | Energy Intensity (kWh/employee) | ✅ **Formula field** calculates automatically<br>• Basic formula<br>• Visible in reports | ✅ **Same** formula field<br>• Plus dedicated intensity report<br>• Plus YoY comparison | **+4h value:** Dedicated report saves 30 min/quarter |
| **US-082** | Platform-Specific KPIs | ✅ **Account lookup** links to platform<br>• Manual entry per platform<br>• Reports filter by Account | ✅ **Same** Account lookup<br>• Plus platform comparison report<br>• Plus matrix report view | **+6h value:** Matrix report saves 1 hour/quarter consolidation |
| **US-083** | Quantitative + Qualitative | ✅ **60 number fields** + DocumentClause<br>• Separate objects<br>• Manual linking | ✅ **Same** 60 fields + DocumentClause<br>• Plus unified entry form<br>• Plus better UX | **+16h value:** Custom form saves 5 min per entry × 16 entries/year = 1.3 hours/year |

**Must-Have Summary:**
- ✅ **Both options fulfill all 7 must-have requirements**
- ⚠️ **220h option provides better UX and time savings**

---

### Nice-to-Have Requirements (5 Stories)

| User Story | Requirement | Ultra-Minimal (180h) | Import Mgmt + v3.0 (220h) | Value Difference |
|------------|-------------|---------------------|--------------------------|------------------|
| **US-081** | Entry Workflow | ❌ **Not included**<br>• No validation rules<br>• No routing<br>• No submission workflow | ⚠️ **Partial**<br>• Basic validation (required fields)<br>• No complex routing<br>• No approval workflow | **+20h value:** Basic validation prevents bad data entry, saves 2-4 hours/quarter QA time |
| **US-092** | Group vs Platform Level | ❌ **Manual** aggregation<br>• Users create custom reports<br>• Manual Excel consolidation | ⚠️ **Partial**<br>• Platform comparison report<br>• Manual group aggregation<br>• No auto-rollup | **+6h value:** Pre-built comparison report saves 1 hour/quarter |
| **US-098** | External Reporting | ❌ **Manual** consolidation<br>• Export to Excel<br>• Manual group totals | ⚠️ **Partial**<br>• Group-level report view<br>• Manual consolidation<br>• No auto-aggregation | **+4h value:** Group-level report saves 30 min/quarter |
| **US-080** | Auto Fluctuation Detection | ❌ **Not included**<br>• Manual YoY analysis<br>• Manual flagging<br>• Excel-based comparison | ❌ **Not included**<br>• Manual YoY analysis<br>• YoY comparison report (manual filter)<br>• No auto-alerts | **Same** - Both require manual analysis |
| **US-015** | Evidence Management | ❌ **Not included**<br>• Manual file attachments<br>• No tracking<br>• No completeness indicators | ❌ **Not included**<br>• Manual file attachments<br>• No tracking<br>• No completeness indicators | **Same** - Both require manual evidence management |

**Nice-to-Have Summary:**
- **180h option:** 0/5 fulfilled (0%)
- **220h option:** 2/5 partially fulfilled (40%)
- **Value:** +30 hours of automation saves ~4-6 hours/quarter in manual work

---

## Value Delivered Comparison

### Time Savings Analysis

| Activity | Frequency | Ultra-Minimal (180h) | Import Mgmt + v3.0 (220h) | Annual Savings |
|----------|-----------|---------------------|--------------------------|----------------|
| **KPI Data Entry** | Quarterly (4x/year) | 15-20 min/platform × 4 platforms = **4-5.3 hours** | 10 min/platform × 4 platforms = **2.7 hours** | **1.3-2.6 hours/year** |
| **Bulk Import** | Quarterly (4x/year) | Admin runs Data Loader: **2-3 hours** | Self-service Excel import: **30 min** | **6-10 hours/year** |
| **Report Generation** | Quarterly (4x/year) | Create custom reports: **2 hours** | Use pre-built reports: **30 min** | **6 hours/year** |
| **Data Quality Review** | Quarterly (4x/year) | Manual review: **3-4 hours** | Basic validation + review: **2 hours** | **4-8 hours/year** |
| **Platform Comparison** | Quarterly (4x/year) | Excel consolidation: **2 hours** | Matrix report: **30 min** | **6 hours/year** |
| **YoY Analysis** | Annually (1x/year) | Manual Excel analysis: **4 hours** | YoY report + manual analysis: **3 hours** | **1 hour/year** |
| **TOTAL ANNUAL SAVINGS** | | | | **24-33 hours/year** |

**ROI Calculation:**
- **Additional Investment:** 40 hours × $150-$200/hr = $6,000-$8,000
- **Annual Time Savings:** 24-33 hours/year
- **Annual Cost Savings:** 24-33 hours × $100/hr (avg user cost) = $2,400-$3,300/year
- **Payback Period:** 2-3 years
- **3-Year Net Benefit:** $1,200-$1,900

---

### User Experience Comparison

| Aspect | Ultra-Minimal (180h) | Import Mgmt + v3.0 (220h) | Impact |
|--------|---------------------|--------------------------|--------|
| **Data Entry** | Standard Salesforce UI<br>• 60 fields on one page<br>• No grouping<br>• No help text | Custom Lightning page<br>• Fields grouped by category<br>• Help text on fields<br>• Better mobile experience | **Better UX** = Higher adoption |
| **Bulk Import** | Admin must run Data Loader<br>• Requires IT support<br>• Not self-service | Self-service Excel import<br>• Business Owners can import<br>• No IT dependency | **Self-service** = Faster turnaround |
| **Error Handling** | No validation<br>• Bad data can be saved<br>• Manual QA required | Basic validation<br>• Required fields enforced<br>• Error messages | **Better data quality** = Fewer corrections |
| **Reporting** | 2 basic reports<br>• Users create custom reports<br>• No dashboards | 5 pre-built reports<br>• Matrix views<br>• Optional dashboard | **Better insights** = Better decisions |
| **Training Required** | 3-4 hours<br>• Standard UI training<br>• Data Loader training for admin | 2-3 hours<br>• Custom form is intuitive<br>• Excel import is familiar | **Less training** = Faster adoption |

---

### Scalability Comparison

| Scenario | Ultra-Minimal (180h) | Import Mgmt + v3.0 (220h) | Impact |
|----------|---------------------|--------------------------|--------|
| **4 Platforms** | ✅ Works well<br>• 16 entries/year<br>• 4-5 hours manual entry | ✅ Works well<br>• 16 entries/year<br>• 2.7 hours entry | Both handle 4 platforms |
| **10 Platforms** | ⚠️ Challenging<br>• 40 entries/year<br>• 10-13 hours manual entry<br>• Admin burden increases | ✅ Still efficient<br>• 40 entries/year<br>• 6.7 hours entry<br>• Self-service import | **220h scales better** |
| **20 Platforms** | ❌ Not scalable<br>• 80 entries/year<br>• 20-27 hours manual entry<br>• Requires dedicated admin | ✅ Scalable<br>• 80 entries/year<br>• 13 hours entry<br>• Self-service import | **220h essential for scale** |
| **Quarterly Frequency** | ✅ Manageable | ✅ Manageable | Both handle quarterly |
| **Monthly Frequency** | ❌ Not feasible<br>• 48 entries/year<br>• Too time-consuming | ⚠️ Challenging but possible<br>• 48 entries/year<br>• Bulk import helps | **220h more feasible** |

**Scalability Verdict:**
- **180h option:** Best for **4-8 platforms**, quarterly entry
- **220h option:** Best for **4-20+ platforms**, quarterly or monthly entry

---

## Gantt Chart Comparison

### Option 1: Ultra-Minimal (180 Hours) - 5 Weeks

```mermaid
gantt
    title Ultra-Minimal Solution (180 Hours) - 5 Weeks
    dateFormat  YYYY-MM-DD
    section Phase 1: Data Model
    Create Quarterly_Reporting_Period__c    :2026-02-11, 4h
    Create Quarterly_KPI_Summary__c         :2026-02-11, 18h
    Add Is_Estimated__c fields              :2026-02-12, 1.5h
    Security setup                          :2026-02-12, 6.5h
    section Phase 2: Reporting
    Create custom report type               :2026-02-15, 1h
    Build 2 reports                         :2026-02-15, 3.5h
    Create list views                       :2026-02-15, 1.5h
    section Phase 3: Data Entry Tools
    CSV template for Data Loader            :2026-02-16, 4h
    DocumentClause setup                    :2026-02-17, 4h
    section Phase 4: Testing
    Unit testing                            :2026-02-18, 12h
    Integration testing                      :2026-02-20, 8h
    UAT prep                                :2026-02-22, 5h
    section Phase 5: Documentation
    Technical documentation                 :2026-02-25, 15h
    User documentation                      :2026-02-28, 20h
    Training materials                      :2026-03-03, 8h
    Training delivery                       :2026-03-04, 7h
    section Phase 6: Deployment Prep
    Change set creation                     :2026-03-05, 8h
    Deployment documentation                :2026-03-06, 6h
    Finalize documentation                  :2026-03-07, 8h
    Handoff preparation                     :2026-03-08, 6h
```

**Timeline:** 5 weeks (180 hours)

---

### Option 2: Import Management + v3.0 Minimal (220 Hours) - 6 Weeks

```mermaid
gantt
    title Import Management + v3.0 Minimal (220 Hours) - 6 Weeks
    dateFormat  YYYY-MM-DD
    section Phase 1: Foundation
    Install Import Management               :2026-02-11, 15h
    Create Quarterly_Reporting_Period__c   :2026-02-12, 6h
    Create Quarterly_KPI_Summary__c        :2026-02-13, 14h
    Add Is_Estimated__c fields             :2026-02-14, 4h
    Configure Import Management            :2026-02-15, 16h
    section Phase 2: Integration
    Create Excel template                  :2026-02-18, 6h
    Build manual entry form                :2026-02-19, 12h
    Create 5 reports                       :2026-02-21, 12h
    Integration testing                    :2026-02-24, 15h
    section Phase 3: Documentation
    User documentation                     :2026-02-27, 16h
    Technical documentation                :2026-03-01, 12h
    Training materials                     :2026-03-03, 4h
    Training delivery                      :2026-03-04, 12h
    section Phase 4: Deployment Prep
    Change set creation                    :2026-03-05, 8h
    Deployment testing                     :2026-03-06, 8h
    Stakeholder review                     :2026-03-07, 6h
    Finalize handoff                       :2026-03-08, 8h
```

**Timeline:** 6 weeks (220 hours)

---

## Sprint-by-Sprint Task Lists

### Option 1: Ultra-Minimal (180 Hours) - 5 Sprints

---

#### **SPRINT 1: Foundation (40 hours)**
**Duration:** Week 1  
**Goal:** Core data model deployed

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **1.1** | Create Quarterly_Reporting_Period__c object | 4h | Consultant | ⬜ | None |
| | - Object definition (5 fields) | 1h | | | |
| | - Page layout | 0.5h | | | |
| | - Create Q1-Q4 2026/2027 records | 0.5h | | | |
| | - List views (2) | 0.5h | | | |
| | - Security setup | 1h | | | |
| | - Test | 0.5h | | | |
| **1.2** | Create Quarterly_KPI_Summary__c object | 18h | Consultant | ⬜ | None |
| | - Object definition | 1h | | | |
| | - Core fields (3) | 1h | | | |
| | - Create 60 KPI fields | 10h | | | |
| | - Create 2 formula fields | 2h | | | |
| | - Page layout | 2h | | | |
| | - List views (3) | 1h | | | |
| | - Security setup | 1h | | | |
| **1.3** | Add Is_Estimated__c to 3 standard objects | 1.5h | Consultant | ⬜ | None |
| | - StnryAssetCrbnFtprnt | 0.5h | | | |
| | - AnnualEmssnInventory | 0.5h | | | |
| | - EmployeeDevelopmentSum | 0.5h | | | |
| **1.4** | Security configuration | 6.5h | Consultant | ⬜ | 1.1, 1.2 |
| | - Permission set: ESG Admin | 1.5h | | | |
| | - Permission set: Business Owner | 2h | | | |
| | - Permission set: Read-Only | 1h | | | |
| | - Object-level security | 1h | | | |
| | - Field-level security | 0.5h | | | |
| | - Test access | 0.5h | | | |
| **1.5** | Start CSV template for Data Loader | 4h | Consultant | ⬜ | 1.2 |
| | - Design CSV structure | 1h | | | |
| | - Create CSV template | 1h | | | |
| | - Create Excel version | 1.5h | | | |
| | - Test import | 0.5h | | | |
| **1.6** | Buffer/Contingency | 6h | Consultant | ⬜ | - |

**Sprint 1 Deliverables:**
- ✅ Quarterly_Reporting_Period__c deployed with 8 records
- ✅ Quarterly_KPI_Summary__c deployed with 60 KPI fields
- ✅ Is_Estimated__c added to 3 objects
- ✅ Security model configured
- ✅ CSV template created

**Sprint 1 Success Criteria:**
- [ ] Can create Quarterly_Reporting_Period records
- [ ] Can create Quarterly_KPI_Summary records manually
- [ ] All 60 KPI fields visible and editable
- [ ] Formula fields calculate correctly
- [ ] Security access tested for 3 personas

---

#### **SPRINT 2: Reporting & Tools (40 hours)**
**Duration:** Week 2  
**Goal:** Reporting functional, data entry tools ready

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **2.1** | Create custom report type | 1h | Consultant | ⬜ | 1.2 |
| | - Report type: KPI Summary with Account | 0.5h | | | |
| | - Configure available fields | 0.5h | | | |
| **2.2** | Build 2 essential reports | 3.5h | Consultant | ⬜ | 2.1 |
| | - Report 1: Quarterly KPI Summary by Platform | 2h | | | |
| | - Report 2: Data Quality - Estimated Flags | 1.5h | | | |
| **2.3** | Create additional list views | 1.5h | Consultant | ⬜ | 1.1, 1.2 |
| | - 3 more views for KPI Summary | 1h | | | |
| | - 2 more views for Reporting Period | 0.5h | | | |
| **2.4** | Finish CSV template and Data Loader guide | 4h | Consultant | ⬜ | 1.5 |
| | - Complete Excel template with instructions | 1.5h | | | |
| | - Create Data Loader import guide | 2h | | | |
| | - Test bulk import | 0.5h | | | |
| **2.5** | Configure DocumentClause for qualitative KPIs | 4h | Consultant | ⬜ | None |
| | - Create record type: ESG_KPI | 1h | | | |
| | - Update page layout | 1h | | | |
| | - Create list view | 0.5h | | | |
| | - Document usage process | 1h | | | |
| | - Test workflow | 0.5h | | | |
| **2.6** | Unit testing | 12h | Consultant | ⬜ | 1.1-1.4, 2.1-2.5 |
| | - Test Quarterly_Reporting_Period__c | 2h | | | |
| | - Test Quarterly_KPI_Summary__c | 8h | | | |
| | - Test data quality fields | 1h | | | |
| | - Test DocumentClause | 1h | | | |
| **2.7** | Buffer/Contingency | 14h | Consultant | ⬜ | - |

**Sprint 2 Deliverables:**
- ✅ Custom report type created
- ✅ 2 reports functional
- ✅ 5 list views total
- ✅ CSV/Excel template complete
- ✅ DocumentClause configured
- ✅ Unit testing complete

**Sprint 2 Success Criteria:**
- [ ] Reports generate correctly
- [ ] CSV template imports via Data Loader successfully
- [ ] DocumentClause records can be created
- [ ] All unit tests passed

---

#### **SPRINT 3: Testing (40 hours)**
**Duration:** Week 3  
**Goal:** Integration testing complete, UAT ready

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **3.1** | Integration testing | 8h | Consultant | ⬜ | 2.1-2.6 |
| | - End-to-end manual entry test | 4h | | | |
| | - Data Loader bulk import test | 3h | | | |
| | - Qualitative KPI test | 1h | | | |
| **3.2** | UAT preparation | 5h | Consultant | ⬜ | 3.1 |
| | - Create UAT test scenarios (6) | 2h | | | |
| | - Prepare test data | 1.5h | | | |
| | - Document known issues | 1h | | | |
| | - Create UAT sign-off checklist | 0.5h | | | |
| **3.3** | Start technical documentation | 15h | Consultant | ⬜ | 3.1 |
| | - Data model documentation | 6h | | | |
| | - Configuration documentation | 5h | | | |
| | - Deployment documentation | 4h | | | |
| **3.4** | Start user documentation | 12h | Consultant | ⬜ | 3.1 |
| | - Business Owner guide (manual entry) | 4h | | | |
| | - Business Owner guide (CSV prep) | 3h | | | |
| | - ESG Admin guide (Data Loader) | 4h | | | |
| | - FAQ | 1h | | | |

**Sprint 3 Deliverables:**
- ✅ Integration testing complete
- ✅ UAT scenarios ready
- ✅ Technical documentation 50% complete
- ✅ User documentation 50% complete

**Sprint 3 Success Criteria:**
- [ ] All integration tests passed
- [ ] UAT scenarios documented
- [ ] Documentation drafts reviewed

---

#### **SPRINT 4: Documentation & Training (40 hours)**
**Duration:** Week 4  
**Goal:** Documentation complete, training delivered

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **4.1** | Finish user documentation | 8h | Consultant | ⬜ | 3.4 |
| | - Complete Business Owner guides | 4h | | | |
| | - Complete ESG Admin guides | 3h | | | |
| | - Add screenshots | 1h | | | |
| **4.2** | Create training materials | 8h | Consultant | ⬜ | 4.1 |
| | - Training presentation (slides) | 3h | | | |
| | - Quick reference card | 2h | | | |
| | - Screen demo video (10 min) | 2h | | | |
| | - Training agenda | 1h | | | |
| **4.3** | Deliver training | 7h | Consultant | ⬜ | 4.2 |
| | - Business Owner training (2h) | 2h | | | |
| | - ESG Admin training (3h) | 3h | | | |
| | - Q&A and support | 2h | | | |
| **4.4** | Create change set | 8h | Consultant | ⬜ | 3.3 |
| | - Create outbound change set | 1h | | | |
| | - Add all components | 2h | | | |
| | - Validate change set | 1h | | | |
| | - Document component list | 1h | | | |
| | - Test deployment (if staging available) | 3h | | | |
| **4.5** | Deployment documentation | 6h | Consultant | ⬜ | 4.4 |
| | - Deployment runbook | 2h | | | |
| | - Rollback plan | 1.5h | | | |
| | - Stakeholder review meeting | 2h | | | |
| | - Update docs based on feedback | 0.5h | | | |
| **4.6** | Buffer/Contingency | 3h | Consultant | ⬜ | - |

**Sprint 4 Deliverables:**
- ✅ User documentation complete
- ✅ Training materials created
- ✅ Training delivered
- ✅ Change set ready
- ✅ Deployment documentation complete

**Sprint 4 Success Criteria:**
- [ ] Users trained and can enter data
- [ ] Change set validated
- [ ] Deployment plan approved

---

#### **SPRINT 5: Finalization (20 hours)**
**Duration:** Week 5  
**Goal:** Ready for production deployment

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **5.1** | Finalize all documentation | 8h | Consultant | ⬜ | 4.1-4.5 |
| | - Update with final screenshots | 3h | | | |
| | - Create post-deployment support guide | 2h | | | |
| | - Create handoff checklist | 1h | | | |
| | - Final walkthrough with support team | 2h | | | |
| **5.2** | Final testing (if needed) | 4h | Consultant | ⬜ | 4.4 |
| | - Smoke test in sandbox | 2h | | | |
| | - Fix any issues | 2h | | | |
| **5.3** | Deployment runbook finalization | 2h | Consultant | ⬜ | 5.1 |
| | - Final review | 1h | | | |
| | - Update based on feedback | 1h | | | |
| **5.4** | Handoff preparation | 6h | Consultant | ⬜ | 5.1-5.3 |
| | - Prepare handoff materials | 2h | | | |
| | - Conduct handoff meeting | 2h | | | |
| | - Document handoff | 2h | | | |

**Sprint 5 Deliverables:**
- ✅ All documentation finalized
- ✅ Change set ready for production
- ✅ Support team trained
- ✅ Handoff complete

**Sprint 5 Success Criteria:**
- [ ] Change set ready to upload to production
- [ ] Support team can answer basic questions
- [ ] Deployment team has all materials

---

### Option 2: Import Management + v3.0 Minimal (220 Hours) - 6 Sprints

---

#### **SPRINT 1: Foundation Part 1 (40 hours)**
**Duration:** Week 1  
**Goal:** Import Management installed, core objects started

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **1.1** | Install Import Management package | 15h | Consultant | ⬜ | None |
| | - Install package | 2-3h | | | |
| | - Configure NZCMasterSettings__c | 1-2h | | | |
| | - Create ImportRecord__c custom fields (65) | 8-10h | | | |
| | - Test base functionality | 3-4h | | | |
| | - Document installation | 1h | | | |
| **1.2** | Create Quarterly_Reporting_Period__c | 6h | Consultant | ⬜ | None |
| | - Object definition (5 fields) | 2h | | | |
| | - Page layout | 1h | | | |
| | - List views (3) | 1h | | | |
| | - Validation rule | 0.5h | | | |
| | - Create Q1-Q4 2026/2027 records | 1h | | | |
| | - Security | 0.5h | | | |
| **1.3** | Start Quarterly_KPI_Summary__c | 14h | Consultant | ⬜ | None |
| | - Object definition | 1h | | | |
| | - Core fields (3) | 1h | | | |
| | - Create 60 KPI fields | 8h | | | |
| | - Create 2 formula fields | 2h | | | |
| | - Page layout | 1h | | | |
| | - List views (3) | 1h | | | |
| **1.4** | Add Is_Estimated__c to 3 objects | 4h | Consultant | ⬜ | None |
| | - Add fields | 1.5h | | | |
| | - Update layouts | 1.5h | | | |
| | - Test | 1h | | | |
| **1.5** | Buffer/Contingency | 1h | Consultant | ⬜ | - |

**Sprint 1 Deliverables:**
- ✅ Import Management installed
- ✅ Quarterly_Reporting_Period__c deployed
- ✅ Quarterly_KPI_Summary__c 80% complete
- ✅ Data quality fields added

---

#### **SPRINT 2: Foundation Part 2 (40 hours)**
**Duration:** Week 2  
**Goal:** Core objects complete, Import Management configured

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **2.1** | Finish Quarterly_KPI_Summary__c | 3h | Consultant | ⬜ | 1.3 |
| | - Security setup | 1h | | | |
| | - Final testing | 2h | | | |
| **2.2** | Configure Import Management for KPIs | 16h | Consultant | ⬜ | 1.1, 1.3 |
| | - Create ConsumptionSetting__mdt | 2h | | | |
| | - Create 60 ConsumptionMapping__mdt (bulk) | 2h | | | |
| | - Create 2 ConsumptionGeneralMapping__mdt | 2h | | | |
| | - Update NZCMasterSettings__c | 2h | | | |
| | - Test import flow | 8h | | | |
| **2.3** | Create Excel template | 6h | Consultant | ⬜ | 2.2 |
| | - Design template structure | 2h | | | |
| | - Create Excel template (62 columns) | 2h | | | |
| | - Add instructions and help text | 1h | | | |
| | - Test with sample data | 1h | | | |
| **2.4** | Security configuration | 6h | Consultant | ⬜ | 1.2, 2.1 |
| | - Permission sets (3) | 4h | | | |
| | - Object/field-level security | 1h | | | |
| | - Test access | 1h | | | |
| **2.5** | Buffer/Contingency | 9h | Consultant | ⬜ | - |

**Sprint 2 Deliverables:**
- ✅ Quarterly_KPI_Summary__c complete
- ✅ Import Management configured
- ✅ Excel template created
- ✅ Security configured

---

#### **SPRINT 3: Integration (40 hours)**
**Duration:** Week 3  
**Goal:** Entry forms and reports complete

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **3.1** | Build manual entry form (Lightweight) | 12h | Consultant | ⬜ | 2.1 |
| | - Create Lightning page | 4h | | | |
| | - Configure sections | 2h | | | |
| | - Add field help text | 2h | | | |
| | - Configure visibility | 1h | | | |
| | - Test form entry | 2h | | | |
| | - Create quick action | 1h | | | |
| **3.2** | Create custom report type | 2h | Consultant | ⬜ | 2.1 |
| | - Report type: KPI Summary | 1h | | | |
| | - Configure fields | 1h | | | |
| **3.3** | Build 5 reports | 10h | Consultant | ⬜ | 3.2 |
| | - Quarterly KPI Summary | 2h | | | |
| | - Platform Comparison (matrix) | 2h | | | |
| | - Intensity Metrics | 1.5h | | | |
| | - Estimated Data Report | 1.5h | | | |
| | - YoY Comparison | 2h | | | |
| | - List views (6) | 1h | | | |
| **3.4** | Integration testing | 15h | Consultant | ⬜ | 3.1-3.3 |
| | - Test Import Management flow | 8h | | | |
| | - Test manual entry | 4h | | | |
| | - End-to-end testing | 3h | | | |
| **3.5** | Buffer/Contingency | 1h | Consultant | ⬜ | - |

**Sprint 3 Deliverables:**
- ✅ Manual entry form complete
- ✅ 5 reports functional
- ✅ Integration testing complete

---

#### **SPRINT 4: Documentation Part 1 (40 hours)**
**Duration:** Week 4  
**Goal:** User documentation complete

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **4.1** | User documentation for Business Owners | 10h | Consultant | ⬜ | 3.1-3.3 |
| | - Excel template guide | 3h | | | |
| | - Manual entry form guide | 3h | | | |
| | - When to use which method | 1h | | | |
| | - Screenshot walkthrough | 3h | | | |
| **4.2** | User documentation for ESG Admins | 10h | Consultant | ⬜ | 3.1-3.3 |
| | - Import Management operation guide | 4h | | | |
| | - Error handling guide | 2h | | | |
| | - Batch processing guide | 1h | | | |
| | - Report generation guide | 2h | | | |
| | - Troubleshooting guide | 1h | | | |
| **4.3** | Technical documentation | 12h | Consultant | ⬜ | 2.2, 3.1-3.3 |
| | - Data model documentation | 4h | | | |
| | - Import Management configuration | 4h | | | |
| | - Deployment guide | 2h | | | |
| | - Support guide | 2h | | | |
| **4.4** | Training materials | 4h | Consultant | ⬜ | 4.1-4.2 |
| | - Training presentation | 2h | | | |
| | - Quick reference cards | 1h | | | |
| | - Demo scenarios | 1h | | | |
| **4.5** | Buffer/Contingency | 4h | Consultant | ⬜ | - |

**Sprint 4 Deliverables:**
- ✅ User documentation complete
- ✅ Technical documentation complete
- ✅ Training materials created

---

#### **SPRINT 5: Training & Deployment Prep (40 hours)**
**Duration:** Week 5  
**Goal:** Training delivered, deployment package ready

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **5.1** | Deliver training | 12h | Consultant | ⬜ | 4.4 |
| | - Business Owner training (2 sessions × 2h) | 4h | | | |
| | - ESG Admin training (1 session × 3h) | 3h | | | |
| | - Q&A and follow-up | 3h | | | |
| | - Office hours | 2h | | | |
| **5.2** | Create change set | 8h | Consultant | ⬜ | 4.3 |
| | - Create outbound change set | 1h | | | |
| | - Add components | 2h | | | |
| | - Validate | 1h | | | |
| | - Document component list | 1h | | | |
| | - Test deployment (if staging) | 3h | | | |
| **5.3** | Deployment documentation | 6h | Consultant | ⬜ | 5.2 |
| | - Deployment runbook | 2h | | | |
| | - Rollback plan | 1.5h | | | |
| | - Stakeholder review | 2h | | | |
| | - Update docs | 0.5h | | | |
| **5.4** | Finalize handoff materials | 8h | Consultant | ⬜ | 5.1-5.3 |
| | - Update documentation | 3h | | | |
| | - Post-deployment support guide | 2h | | | |
| | - Handoff checklist | 1h | | | |
| | - Walkthrough with support | 2h | | | |
| **5.5** | Buffer/Contingency | 6h | Consultant | ⬜ | - |

**Sprint 5 Deliverables:**
- ✅ Training delivered
- ✅ Change set ready
- ✅ Deployment documentation complete
- ✅ Handoff materials ready

---

#### **SPRINT 6: Finalization (20 hours)**
**Duration:** Week 6  
**Goal:** Ready for production deployment

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **6.1** | Final documentation updates | 4h | Consultant | ⬜ | 5.4 |
| | - Update screenshots | 2h | | | |
| | - Final review | 1h | | | |
| | - Corrections | 1h | | | |
| **6.2** | Final testing | 4h | Consultant | ⬜ | 5.2 |
| | - Smoke test | 2h | | | |
| | - Fix issues | 2h | | | |
| **6.3** | Handoff meeting | 2h | Consultant | ⬜ | 6.1-6.2 |
| | - Conduct handoff | 1h | | | |
| | - Document handoff | 1h | | | |
| **6.4** | Buffer/Contingency | 10h | Consultant | ⬜ | - |

**Sprint 6 Deliverables:**
- ✅ All documentation finalized
- ✅ Change set ready for production
- ✅ Support team ready
- ✅ Handoff complete

---

## Deployment Phase Comparison (60 Hours - Same for Both)

### Deployment Sprint (60 hours)
**Duration:** Week 7 (for 180h) or Week 7 (for 220h)  
**Goal:** Production go-live

| Task ID | Task | Hours | Owner | Status | Dependencies |
|---------|------|-------|-------|--------|--------------|
| **D.1** | Deploy to production | 10h | Deploy Team | ⬜ | Change set ready |
| | - Upload change set | 1h | | | |
| | - Deploy change set | 2h | | | |
| | - Verify deployment | 1.5h | | | |
| | - Configure production settings | 2h | | | |
| | - Create period records | 1h | | | |
| | - Assign permission sets | 1.5h | | | |
| | - Smoke test | 1h | | | |
| **D.2** | Historical data import | 5h | Deploy Team | ⬜ | D.1 |
| | - Prepare historical CSV | 1h | | | |
| | - Import via Data Loader (180h) OR Excel import (220h) | 1h | | | |
| | - Verify all records | 1.5h | | | |
| | - Spot check formulas | 1h | | | |
| | - Document issues | 0.5h | | | |
| **D.3** | User acceptance testing | 15h | Deploy Team | ⬜ | D.2 |
| | - Run 6 UAT scenarios | 6h | | | |
| | - User feedback session | 2h | | | |
| | - Document issues | 1h | | | |
| | - Prioritize issues | 1h | | | |
| | - Fix P1 issues | 4h | | | |
| | - Retest P1 fixes | 1h | | | |
| **D.4** | Post-deployment stabilization | 15h | Deploy Team | ⬜ | D.3 |
| | - Fix P2 issues | 6h | | | |
| | - Update documentation | 3h | | | |
| | - Final user training (office hours) | 3h | | | |
| | - UAT sign-off | 1h | | | |
| | - Handoff to support | 2h | | | |
| **D.5** | Contingency buffer | 15h | Deploy Team | ⬜ | - |

**Deployment Deliverables:**
- ✅ Solution live in production
- ✅ Historical data imported
- ✅ UAT sign-off received
- ✅ Support team ready

---

## Decision Matrix

### Choose Ultra-Minimal (180h) If:

✅ **Budget Constraints:**
- Strict 180-hour budget (no flexibility)
- Need to minimize upfront investment
- Plan to enhance later based on usage

✅ **User Profile:**
- Small user base (4-8 platforms)
- Users comfortable with standard Salesforce UI
- IT support available for Data Loader imports

✅ **Timeline:**
- Need faster delivery (5 weeks vs 6 weeks)
- Can accept basic UX for initial release

✅ **Scalability:**
- Quarterly entry frequency only
- No plans to scale beyond 10 platforms in Year 1

---

### Choose Import Management + v3.0 (220h) If:

✅ **User Experience Priority:**
- Need better UX to drive adoption
- Users expect modern, intuitive interfaces
- Want self-service capabilities

✅ **Scalability Needs:**
- Plan to scale to 10+ platforms
- May need monthly entry frequency
- Want to reduce admin burden

✅ **Efficiency Goals:**
- Want to save 24-33 hours/year in manual work
- Need faster data entry turnaround
- Want to reduce IT dependency

✅ **Future-Proofing:**
- Plan to add more automation later
- Want foundation for advanced features
- Need better reporting from day one

---

## Cost-Benefit Summary

| Metric | Ultra-Minimal (180h) | Import Mgmt + v3.0 (220h) | Winner |
|--------|---------------------|--------------------------|--------|
| **Upfront Cost** | $27,000-$36,000 | $33,000-$44,000 | 180h |
| **Annual Time Savings** | 0 hours | 24-33 hours | 220h |
| **Annual Cost Savings** | $0 | $2,400-$3,300 | 220h |
| **Payback Period** | N/A | 2-3 years | 220h |
| **User Experience** | ⚠️ Basic | ✅ Good | 220h |
| **Scalability** | ⚠️ Limited | ✅ High | 220h |
| **Admin Burden** | ⚠️ High (2-4h/month) | ✅ Low (0.5h/month) | 220h |
| **Delivery Time** | 5 weeks | 6 weeks | 180h |
| **Risk Level** | ⚠️ Medium | ✅ Low | 220h |

**Recommendation:** Choose **220h option** if budget allows, as it provides better ROI, UX, and scalability.

---

## Conclusion

Both options fulfill all **7 must-have requirements**. The choice depends on:

1. **Budget flexibility** (180h vs 220h)
2. **User experience priorities** (basic vs good)
3. **Scalability needs** (4-8 platforms vs 10+ platforms)
4. **Long-term vision** (MVP vs future-proof)

**Ultra-Minimal (180h):** Faster delivery, lower cost, basic UX, limited scalability  
**Import Mgmt + v3.0 (220h):** Better UX, self-service, scalable, future-proof

---

*This comparison provides the foundation for making an informed decision based on your specific constraints and priorities.*
