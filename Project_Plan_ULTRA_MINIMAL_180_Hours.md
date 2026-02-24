# Ultra-Minimal Solution: 180 Build Hours Only
## Barebone Architecture for Must-Have Requirements

**Date:** February 11, 2026  
**Scope:** Absolute minimum to fulfill must-have requirements  
**Build Budget:** 180 hours (strict)  
**Deploy Budget:** 60 hours (separate)

---

## Executive Summary

### What This Version Does

**✅ Fulfills These Must-Have Requirements:**

| Requirement | Implementation | How |
|-------------|----------------|-----|
| **US-018: Enter ESG KPIs Quarterly** | ✅ Delivered | Manual entry into custom object |
| **US-014: Flag Estimated vs Measured** | ✅ Delivered | Checkbox fields (3 objects) |
| **US-016: Document Fluctuations** | ✅ Delivered | DocumentClause (existing object) |
| **US-063: Emissions Intensity** | ✅ Delivered | Formula field (tCO2e/£m revenue) |
| **US-065: Energy Intensity** | ✅ Delivered | Formula field (kWh/employee) |
| **US-082: Platform-Specific KPIs** | ✅ Delivered | Account lookup |
| **US-083: Quantitative + Qualitative** | ✅ Delivered | 60 number fields + DocumentClause |

---

### What This Version DOES NOT Do

**❌ Removed to Save Time:**

| Feature | Hours Saved | Why Removed |
|---------|-------------|-------------|
| **Import Management** | **-35 hours** | Too complex for 180h budget |
| **Excel Template** | **-8 hours** | Can use Data Loader instead |
| **Manual Entry Form** | **-16 hours** | Use standard object edit page |
| **Advanced Reports** | **-10 hours** | Build 2 reports instead of 5 |
| **Enhanced Training** | **-8 hours** | Minimal training + docs only |
| **US-081: Entry Workflow** | **-20 hours** | No validation, routing, or permissions |
| **US-092/US-098: Auto-Aggregation** | **-15 hours** | Manual consolidation via reports |
| **US-080: Auto Fluctuation Detection** | **-25 hours** | Manual review only |
| **US-015: Evidence Management** | **-8 hours** | Manual file attachment |

**Total Saved: 145 hours**

---

## Ultra-Minimal Architecture

### One-Layer Architecture: Data Entry Only

```
┌────────────────────────────────────────────────────┐
│              REPORTING LAYER                       │
│  ┌──────────────┐  ┌──────────────┐               │
│  │   2 Basic    │  │   Standard   │               │
│  │   Reports    │  │   List Views │               │
│  └──────────────┘  └──────────────┘               │
└────────────────────────────────────────────────────┘
                      ▲
                      │
┌────────────────────────────────────────────────────┐
│              DATA COLLECTION                       │
│  ┌────────────────────────────────────────────────┐│
│  │  Quarterly_KPI_Summary__c                      ││
│  │  - 60 KPI fields (numbers only)                ││
│  │  - Account__c (platform link)                  ││
│  │  - Quarterly_Reporting_Period__c (lookup)      ││
│  │  - 2 formula fields (intensity metrics)        ││
│  │  - NO VALIDATION, NO WORKFLOW                  ││
│  │  - Standard edit page (no custom form)         ││
│  └────────────────────────────────────────────────┘│
│  ┌────────────────────────────────────────────────┐│
│  │  DocumentClause (qualitative KPIs)             ││
│  │  - Use existing NZC object                     ││
│  │  - Manual linking to period                    ││
│  └────────────────────────────────────────────────┘│
└────────────────────────────────────────────────────┘
                      ▲
                      │
┌────────────────────────────────────────────────────┐
│         NZC STANDARD OBJECTS                       │
│  + Is_Estimated__c (3 fields on 3 objects)        │
└────────────────────────────────────────────────────┘
```

**Key Simplifications:**
- ❌ No Import Management (use Data Loader for bulk)
- ❌ No custom entry forms (use standard Salesforce UI)
- ❌ No Excel templates (users prepare CSV)
- ❌ No flows or Apex (zero automation)
- ❌ No validation rules (trust user input)
- ❌ Minimal reports (2 only)

---

## Technical Components

### Custom Objects: 2 Only

#### 1. Quarterly_Reporting_Period__c
**Purpose:** Define fiscal quarters  
**Fields:** 5 only

| Field API Name | Type | Purpose |
|----------------|------|---------|
| Name | Text(80) | Auto-number: Q1-2026 |
| Start_Date__c | Date | Quarter start |
| End_Date__c | Date | Quarter end |
| Fiscal_Year__c | Number(4,0) | 2026 |
| Is_Active__c | Checkbox | Current quarter flag |

**Creation Time:** 4 hours
- Object definition: 1h
- Page layout: 0.5h
- Create 8 period records (Q1-Q4 2026/2027): 0.5h
- List views (2): 0.5h
- Security: 1h
- Test: 0.5h

---

#### 2. Quarterly_KPI_Summary__c
**Purpose:** Store 60 quantitative KPIs per platform per quarter  
**Fields:** 63 fields

**Core Fields (3):**
| Field API Name | Type | Purpose |
|----------------|------|---------|
| Account__c | Lookup(Account) | Platform/entity |
| Quarterly_Reporting_Period__c | Lookup | Links to period |
| Name | Text(80) | Auto-number |

**60 Quantitative KPI Fields:**
| Field Pattern | Type | Example |
|--------------|------|---------|
| KPI_HR_01_Total_Headcount__c | Number(18,2) | 150.00 |
| KPI_HR_02_Women_Percentage__c | Number(5,2) | 45.50 |
| KPI_Finance_01_Revenue_GBP__c | Currency(18,2) | 5000000.00 |
| KPI_InfoSec_01_Incidents__c | Number(18,0) | 3 |
| ... (56 more fields) | Number | Various |

**2 Formula Fields (Intensity Metrics):**
| Field API Name | Formula | Purpose |
|----------------|---------|---------|
| Emissions_Intensity_Per_Revenue__c | `KPI_Emissions_Total_tCO2e__c / (KPI_Finance_01_Revenue_GBP__c / 1000000)` | tCO2e per £m revenue (US-063) |
| Energy_Intensity_Per_Employee__c | `KPI_Energy_Total_kWh__c / KPI_HR_01_Total_Headcount__c` | kWh per employee (US-065) |

**Creation Time:** 18 hours
- Object definition: 1h
- Create 60 KPI fields: 10h (10 minutes each)
- Create 2 formula fields: 2h
- Core fields: 1h
- Page layout: 2h
- List views (3): 1h
- Security: 1h

---

### Custom Fields on Standard Objects: 3 Fields

**Purpose:** US-014 (Flag Estimated vs Measured)

| Object | Field | Type | Time |
|--------|-------|------|------|
| StnryAssetCrbnFtprnt | Is_Estimated__c | Checkbox | 0.5h |
| AnnualEmssnInventory | Is_Estimated__c | Checkbox | 0.5h |
| EmployeeDevelopmentSum | Is_Estimated__c | Checkbox | 0.5h |

**Total Time:** 1.5 hours (includes layout updates)

---

### Reports: 2 Only (Minimal)

#### Report 1: Quarterly KPI Summary by Platform
**Type:** Tabular  
**Fields:** Period, Account, 10 key KPIs, 2 intensity metrics  
**Filter:** Current fiscal year  
**Time:** 2 hours

#### Report 2: Data Quality - Estimated Flags
**Type:** Tabular  
**Objects:** StnryAssetCrbnFtprnt, AnnualEmssnInventory  
**Filter:** Is_Estimated__c = TRUE  
**Time:** 1.5 hours

**Custom Report Type:** 1 hour  
**Total Report Time:** 4.5 hours

---

### List Views: 5 Only

| Object | View Name | Time |
|--------|-----------|------|
| Quarterly_Reporting_Period__c | Active Periods | 0.2h |
| Quarterly_Reporting_Period__c | All Periods | 0.2h |
| Quarterly_KPI_Summary__c | Current Quarter | 0.3h |
| Quarterly_KPI_Summary__c | All Time | 0.2h |
| Quarterly_KPI_Summary__c | By Platform | 0.3h |

**Total Time:** 1.2 hours

---

### Automation: ZERO

**No Flows:** ❌  
**No Apex:** ❌  
**No Process Builder:** ❌  
**No Validation Rules:** ❌  
**No Triggers:** ❌

**Time Saved:** 60+ hours

---

## Data Entry Methods

### Method 1: Manual Entry (Primary)
**Tool:** Standard Salesforce "New" button  
**Process:**
1. Navigate to Quarterly_KPI_Summary__c tab
2. Click "New"
3. Select Quarterly_Reporting_Period (lookup)
4. Select Account (lookup)
5. Enter 60 KPI values manually
6. Save

**Pros:**
- ✅ No custom development needed
- ✅ Works immediately after deployment
- ✅ Standard Salesforce UI

**Cons:**
- ❌ Time-consuming for users (15-20 min per platform)
- ❌ No validation
- ❌ Error-prone

**Dev Time:** 0 hours (standard functionality)

---

### Method 2: Data Loader (Bulk Entry)
**Tool:** Salesforce Data Loader (free)  
**Process:**
1. User prepares CSV with 62 columns
2. ESG Admin downloads CSV template
3. Users fill Excel, export to CSV
4. Admin uses Data Loader to insert records
5. System creates Quarterly_KPI_Summary__c records

**Pros:**
- ✅ Bulk processing (100s of records at once)
- ✅ No custom development
- ✅ Free tool from Salesforce

**Cons:**
- ❌ Admin must run imports (not self-service)
- ❌ Requires Data Loader training
- ❌ No real-time validation

**Dev Time:** 4 hours
- Create CSV template: 2h
- Document Data Loader process: 2h

---

### Recommended Approach

**Year 1:** Use Method 1 (Manual Entry)
- Quick to deploy
- Minimal training needed
- Works for 4 platforms × 4 quarters = 16 records/year

**Year 2+:** Add Method 2 if volume grows
- Add Data Loader process
- Train admin on bulk import
- Keep manual entry as backup

---

## Detailed Work Breakdown (180 Hours)

### PHASE 1: Core Data Model (30 hours)

#### Task 1.1: Create Quarterly_Reporting_Period__c
**Duration:** 4 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create object definition (5 fields) | 1 | Object metadata |
| Configure page layout | 0.5 | Layout |
| Create Q1-Q4 2026 records | 0.25 | 4 records |
| Create Q1-Q4 2027 records | 0.25 | 4 records |
| Create 2 list views | 0.5 | Views |
| Set security (OWD, sharing) | 1 | Access control |
| Test object and records | 0.5 | Verified |

**Deliverable:** Quarterly_Reporting_Period__c operational

---

#### Task 1.2: Create Quarterly_KPI_Summary__c (Core)
**Duration:** 18 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create object definition | 1 | Object metadata |
| Create core fields (3 fields) | 1 | Lookup fields |
| **Create 60 KPI fields** | **10** | **60 number fields** |
| - HR KPIs (10 fields) | 1.5 | Fields |
| - Finance KPIs (10 fields) | 1.5 | Fields |
| - InfoSec KPIs (10 fields) | 1.5 | Fields |
| - Emissions KPIs (10 fields) | 1.5 | Fields |
| - Energy KPIs (10 fields) | 1.5 | Fields |
| - Other KPIs (10 fields) | 1.5 | Fields |
| Create 2 formula fields (intensity) | 2 | Calculated fields |
| Configure page layout (group fields) | 2 | Organized layout |
| Create 3 list views | 1 | Navigation |
| Set security | 1 | Access control |

**Deliverable:** Quarterly_KPI_Summary__c with 60 KPIs

---

#### Task 1.3: Add Data Quality Fields
**Duration:** 1.5 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Add Is_Estimated__c to StnryAssetCrbnFtprnt | 0.5 | Field + layout |
| Add Is_Estimated__c to AnnualEmssnInventory | 0.5 | Field + layout |
| Add Is_Estimated__c to EmployeeDevelopmentSum | 0.5 | Field + layout |

**Deliverable:** Data quality flags on 3 objects

---

#### Task 1.4: Security Setup
**Duration:** 6.5 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create permission set: ESG Admin | 1.5 | Full access to KPIs |
| Create permission set: Business Owner | 2 | Entry access |
| Create permission set: ESG Read-Only | 1 | View-only access |
| Configure object-level security | 1 | OWD settings |
| Configure field-level security | 0.5 | FLS for 63 fields |
| Test access for 3 personas | 0.5 | Verified |

**Deliverable:** Security model configured

---

### PHASE 2: Reporting (10 hours)

#### Task 2.1: Create Custom Report Type
**Duration:** 1 hour

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create report type: KPI Summary with Account | 0.5 | Report type |
| Configure fields (add 15 key fields) | 0.5 | Available fields |

**Deliverable:** Custom report type

---

#### Task 2.2: Build Reports
**Duration:** 3.5 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Report 1: Quarterly KPI Summary by Platform | 2 | Tabular report |
| Report 2: Data Quality - Estimated Flags | 1.5 | Tabular report |

**Deliverable:** 2 working reports

---

#### Task 2.3: Additional List Views
**Duration:** 1.5 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create 3 more list views for KPI Summary | 1 | Navigation |
| Create 2 list views for Reporting Period | 0.5 | Navigation |

**Deliverable:** 5 list views total

---

#### Task 2.4: Dashboard (Optional - If Time Permits)
**Duration:** 4 hours (SKIP if running over time)

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create Lightning dashboard | 1 | Dashboard |
| Add 3 charts (KPI trends, platform comparison, data quality) | 2 | Charts |
| Configure filters | 0.5 | Interactivity |
| Set dashboard access | 0.5 | Sharing |

**Note:** This can be deferred to post go-live

---

### PHASE 3: Data Entry Tools (10 hours)

#### Task 3.1: CSV Template for Data Loader
**Duration:** 4 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Design CSV structure (62 columns) | 1 | Spec doc |
| Create CSV template with headers | 1 | CSV file |
| Create Excel version with instructions | 1.5 | Excel template |
| Test import via Data Loader | 0.5 | Verified |

**Deliverable:** CSV/Excel template for bulk import

---

#### Task 3.2: Quick Action (Optional Enhancement)
**Duration:** 2 hours (SKIP if over time)

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create quick action on Quarterly_Reporting_Period | 1 | "New KPI Summary" button |
| Configure field defaults (auto-populate period) | 0.5 | Smart defaults |
| Test quick action | 0.5 | Verified |

**Deliverable:** Quick action for easier record creation

---

#### Task 3.3: DocumentClause Setup for Qualitative KPIs
**Duration:** 4 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create DocumentClause record type: ESG_KPI | 1 | Record type |
| Update page layout for ESG KPIs | 1 | Custom layout |
| Create list view: Quarterly ESG KPIs | 0.5 | Navigation |
| Document usage process | 1 | User guide |
| Test DocumentClause workflow | 0.5 | Verified |

**Deliverable:** DocumentClause configured for qualitative KPIs

---

### PHASE 4: Testing (25 hours)

#### Task 4.1: Unit Testing
**Duration:** 12 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| **Test Quarterly_Reporting_Period__c** | 2 | |
| - Create/edit/delete records | 0.5 | |
| - Test date validation (manual) | 0.5 | |
| - Test list views | 0.5 | |
| - Test security access | 0.5 | |
| **Test Quarterly_KPI_Summary__c** | 8 | |
| - Manual entry via standard UI (4 platforms) | 3 | 4 test records |
| - Test all 60 KPI fields (spot check 20) | 2 | Fields work |
| - Test formula fields (intensity metrics) | 1 | Formulas calculate |
| - Test lookups (Account, Period) | 1 | Relationships work |
| - Test list views | 0.5 | Navigation works |
| - Test security (3 personas) | 0.5 | Access verified |
| **Test Data Quality Fields** | 1 | |
| - Add Is_Estimated__c to emission records | 0.5 | |
| - Verify field appears in layouts | 0.5 | |
| **Test DocumentClause for Qualitative KPIs** | 1 | |
| - Create 3 qualitative KPI entries | 0.5 | Records created |
| - Test record type and layout | 0.5 | UI works |

**Deliverable:** All objects tested individually

---

#### Task 4.2: Integration Testing
**Duration:** 8 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| **End-to-End Manual Entry Test** | 4 | |
| - Create Q1-2026 period | 0.5 | Record |
| - Enter KPIs for 4 platforms manually | 2 | 4 complete records |
| - Verify formulas calculate correctly | 0.5 | Verified |
| - Generate Report 1 and verify data | 1 | Report works |
| **Data Loader Bulk Import Test** | 3 | |
| - Prepare test CSV (4 platforms × Q2-2026) | 1 | CSV file |
| - Import via Data Loader | 0.5 | Records created |
| - Verify all 4 records imported correctly | 1 | Data validated |
| - Check for errors/issues | 0.5 | Issue log |
| **Qualitative KPI Test** | 1 | |
| - Create 3 DocumentClause records | 0.5 | Qualitative entries |
| - Link to period (manual lookup) | 0.5 | Linked |

**Deliverable:** Full end-to-end workflow tested

---

#### Task 4.3: User Acceptance Testing Prep
**Duration:** 5 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create UAT test scenarios (6 scenarios) | 2 | Test script |
| Prepare test data for UAT | 1.5 | Sample data |
| Document known issues/limitations | 1 | Issue log |
| Create UAT sign-off checklist | 0.5 | Checklist |

**Deliverable:** UAT ready to execute in deployment phase

---

### PHASE 5: Documentation (50 hours)

#### Task 5.1: Technical Documentation
**Duration:** 15 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| **Data Model Documentation** | 6 | |
| - ERD diagram | 2 | Diagram |
| - Object dictionary (2 objects) | 2 | Field reference |
| - Relationship documentation | 1 | Lookups explained |
| - Formula field documentation | 1 | Formulas explained |
| **Configuration Documentation** | 5 | |
| - Security model (profiles, permission sets) | 2 | Security guide |
| - Report configuration | 1.5 | Report specs |
| - List view configuration | 0.5 | View specs |
| - DocumentClause setup | 1 | Usage guide |
| **Deployment Documentation** | 4 | |
| - Deployment checklist | 1 | Checklist |
| - Change set components list | 1 | Component list |
| - Post-deployment steps | 1 | Config steps |
| - Rollback plan | 1 | Contingency |

**Deliverable:** Complete technical documentation

---

#### Task 5.2: User Documentation
**Duration:** 20 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| **For Business Owners** | 10 | |
| - How to enter KPIs manually (step-by-step) | 4 | Guide with screenshots |
| - How to prepare CSV for bulk import | 3 | CSV preparation guide |
| - How to enter qualitative KPIs (DocumentClause) | 2 | Guide |
| - FAQ (10 questions) | 1 | FAQ doc |
| **For ESG Admins** | 10 | |
| - How to run Data Loader imports | 4 | Data Loader guide |
| - How to generate reports | 2 | Reporting guide |
| - How to manage quarterly periods | 1.5 | Admin guide |
| - How to manage user access (permission sets) | 1.5 | Security admin guide |
| - Troubleshooting guide (common issues) | 1 | Troubleshooting doc |

**Deliverable:** User documentation suite

---

#### Task 5.3: Training Materials
**Duration:** 8 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create training presentation (slides) | 3 | PowerPoint |
| Create quick reference card (1-pager) | 2 | Cheat sheet |
| Record screen demo video (10 min) | 2 | Video |
| Create training agenda | 1 | Agenda |

**Deliverable:** Training materials

---

#### Task 5.4: Training Delivery
**Duration:** 7 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Business Owner training session (2 hours) | 2 | Training complete |
| ESG Admin training session (3 hours) | 3 | Training complete |
| Q&A and support | 2 | User questions answered |

**Deliverable:** Users trained

---

### PHASE 6: Deployment Preparation (30 hours)

#### Task 6.1: Change Set Creation
**Duration:** 8 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create outbound change set in sandbox | 1 | Change set |
| Add custom objects (2) | 0.5 | Added |
| Add custom fields (63 on custom + 3 on standard) | 2 | Added |
| Add page layouts (3) | 0.5 | Added |
| Add list views (5) | 0.5 | Added |
| Add reports (2) | 0.5 | Added |
| Add custom report type (1) | 0.5 | Added |
| Add permission sets (3) | 0.5 | Added |
| Validate change set | 1 | Validated |
| Document component list | 1 | Manifest |

**Deliverable:** Outbound change set ready to upload

---

#### Task 6.2: Deployment Testing in Staging (If Available)
**Duration:** 8 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Deploy change set to staging environment | 1 | Deployed |
| Verify all components deployed | 1.5 | Verified |
| Run smoke tests | 2 | Tested |
| Fix any deployment issues | 2.5 | Issues resolved |
| Document lessons learned | 1 | Notes |

**Note:** SKIP if no staging environment (save 8 hours)

---

#### Task 6.3: Deployment Documentation & Stakeholder Review
**Duration:** 6 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Create deployment runbook | 2 | Step-by-step guide |
| Create rollback plan | 1.5 | Contingency plan |
| Stakeholder review meeting | 2 | Approval |
| Update documentation based on feedback | 0.5 | Final docs |

**Deliverable:** Deployment plan approved

---

#### Task 6.4: Finalize Training and Handoff Materials
**Duration:** 8 hours

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| Update all documentation with final screenshots | 3 | Final docs |
| Create post-deployment support guide | 2 | Support guide |
| Create handoff checklist | 1 | Checklist |
| Conduct final walkthrough with support team | 2 | Support ready |

**Deliverable:** Ready for production deployment

---

### PHASE 7: Contingency Buffer (24.5 hours)

**Reserved for:**
- Unexpected issues during development
- Additional testing if bugs found
- Rework if requirements clarified
- Stakeholder change requests
- Documentation updates

---

## Build Phase Summary (180 Hours)

| Phase | Duration | % of Budget | Status |
|-------|----------|-------------|--------|
| Phase 1: Core Data Model | 30h | 16.7% | ✅ Critical path |
| Phase 2: Reporting | 10h | 5.6% | ✅ Must have |
| Phase 3: Data Entry Tools | 10h | 5.6% | ✅ Must have |
| Phase 4: Testing | 25h | 13.9% | ✅ Must have |
| Phase 5: Documentation | 50h | 27.8% | ✅ Must have |
| Phase 6: Deployment Prep | 30h | 16.7% | ✅ Must have |
| Phase 7: Contingency Buffer | 24.5h | 13.6% | ⚠️ Safety margin |
| **TOTAL** | **180h** | **100%** | **✅ Exact fit** |

---

## Deployment Phase Summary (60 Hours)

### Deployment Activities

| Activity | Hours | Deliverable |
|----------|-------|-------------|
| **Deploy to Production** | 10 | |
| - Upload change set | 1 | Uploaded |
| - Deploy change set | 2 | Deployed |
| - Verify deployment success | 1.5 | Verified |
| - Configure production-specific settings | 2 | Settings |
| - Create quarterly period records | 1 | 8 records |
| - Assign permission sets to users | 1.5 | Access granted |
| - Test in production (smoke test) | 1 | Verified |
| **Historical Data Import** | 5 | |
| - Prepare historical CSV | 1 | Data file |
| - Import via Data Loader | 1 | Records imported |
| - Verify all records | 1.5 | Validated |
| - Spot check formulas | 1 | Verified |
| - Document any issues | 0.5 | Issue log |
| **User Acceptance Testing** | 15 | |
| - Run 6 UAT scenarios | 6 | Test results |
| - User feedback session | 2 | Feedback |
| - Document issues found | 1 | Issue log |
| - Prioritize issues (P1, P2, P3) | 1 | Prioritized list |
| - Fix P1 issues (critical) | 4 | Fixes deployed |
| - Retest P1 fixes | 1 | Verified |
| **Post-Deployment Stabilization** | 15 | |
| - Fix P2 issues (high priority) | 6 | Fixes deployed |
| - Update documentation | 3 | Updated docs |
| - Final user training (office hours) | 3 | Users supported |
| - UAT sign-off | 1 | Approval |
| - Handoff to support team | 2 | Handoff complete |
| **Contingency Buffer** | 15 | |
| - Reserved for unexpected issues | 15 | Safety margin |

**Total Deployment: 60 hours**

---

## What Users Will Experience

### Data Entry Experience

**Quantitative KPIs (60 metrics):**
1. User clicks "Quarterly KPI Summary" tab
2. Clicks "New" button
3. Fills standard Salesforce form:
   - Select Quarter (lookup)
   - Select Platform (Account lookup)
   - Enter 60 numbers (grouped by category on page layout)
4. Clicks "Save"
5. Formulas auto-calculate (2 intensity metrics)

**Time per platform:** 15-20 minutes

---

**Qualitative KPIs (narrative responses):**
1. User clicks "Document Clause" tab
2. Clicks "New" button
3. Selects record type: ESG_KPI
4. Fills narrative fields
5. Manually links to Quarterly_Reporting_Period (lookup)
6. Clicks "Save"

**Time per qualitative response:** 5-10 minutes

---

**Bulk Import (via Data Loader):**
1. Business Owners fill Excel template
2. Email to ESG Admin
3. Admin consolidates into single CSV
4. Admin uses Data Loader to import
5. Records created in bulk

**Time:** 1 hour admin time (vs 4 hours manual for 4 platforms)

---

### Reporting Experience

**Report 1: Quarterly KPI Summary**
- Shows all platforms side-by-side
- 10 key KPIs visible
- 2 intensity metrics visible
- Can export to Excel

**Report 2: Data Quality Check**
- Shows all records flagged as "Estimated"
- Filterable by object type
- Exportable

**Additional Ad-Hoc Analysis:**
- Users can create custom reports using custom report type
- Standard Salesforce reporting (no dashboards in v1)

---

## Limitations (Documented Trade-Offs)

### What This Solution Does NOT Have

| Limitation | Impact | Workaround |
|------------|--------|------------|
| **No Import Management** | Users can't self-serve bulk import | ESG Admin runs Data Loader |
| **No Excel Template Integration** | No automated Excel import | Manual CSV preparation |
| **No Custom Entry Forms** | Standard Salesforce UI (less user-friendly) | Train users on standard UI |
| **No Validation Rules** | Bad data can be saved | Manual data review |
| **No Automated Workflows** | No auto-assignment, notifications | Manual process management |
| **No Fluctuation Detection** | Manual YoY analysis | Use reports and Excel |
| **No Evidence Tracking** | No file attachment integration | Manual file attachment |
| **No Aggregation Flows** | Manual platform-to-group rollup | Use reports for aggregation |
| **Only 2 Reports** | Limited pre-built reporting | Users create custom reports |
| **No Dashboard** | No visual KPI tracking | Use reports + Excel charts |

---

### Future Enhancements (Post Go-Live)

**Phase 2 (Future - Not Included in 180h):**

| Enhancement | Hours | Benefit |
|-------------|-------|---------|
| Add Import Management | +35h | Self-service bulk import |
| Build custom entry form (LWC) | +20h | Better UX |
| Add validation rules (10 rules) | +8h | Data quality |
| Build 3 more reports | +6h | Better insights |
| Create Lightning dashboard | +4h | Visual KPIs |
| Add automated YoY alerts | +25h | Proactive issue detection |

**Total Future Investment: 98 hours**

---

## Risk Assessment

### High Risks

**Risk 1: User Experience - Standard UI is clunky**
- **Mitigation:** Comprehensive training + video demos
- **Contingency:** Add custom form in Phase 2

**Risk 2: Data Quality - No Validation**
- **Mitigation:** Manual review process + report for QA checks
- **Contingency:** Add validation rules post go-live (8 hours)

**Risk 3: Manual Processes - Admin Burden**
- **Mitigation:** Document all admin processes clearly
- **Contingency:** Add Import Management in Phase 2 (35 hours)

---

### Medium Risks

**Risk 4: Limited Reporting - Only 2 Reports**
- **Mitigation:** Train users to create ad-hoc reports
- **Contingency:** Build 3 more reports (6 hours)

**Risk 5: No Dashboard - No Visual KPIs**
- **Mitigation:** Use Excel for charts as interim solution
- **Contingency:** Build dashboard post go-live (4 hours)

---

### Low Risks

**Risk 6: DocumentClause Complexity**
- **Mitigation:** Clear documentation + training
- **Impact:** Minimal (existing NZC object)

---

## Must-Have Requirements Coverage

### Requirement Mapping

| User Story | Requirement | Implementation | Status |
|------------|-------------|----------------|--------|
| **US-018** | Enter ESG KPIs Quarterly | Quarterly_KPI_Summary__c (60 fields) | ✅ Full |
| **US-014** | Flag Estimated vs Measured | Is_Estimated__c (3 objects) | ✅ Full |
| **US-016** | Document Fluctuations | DocumentClause (manual) | ✅ Basic |
| **US-063** | Emissions Intensity | Formula field (tCO2e/£m) | ✅ Full |
| **US-065** | Energy Intensity | Formula field (kWh/employee) | ✅ Full |
| **US-082** | Platform-Specific KPIs | Account__c lookup | ✅ Full |
| **US-083** | Quantitative + Qualitative | 60 fields + DocumentClause | ✅ Full |
| **US-081** | Entry Workflow | ❌ Manual (no workflow) | ⚠️ Partial |
| **US-092** | Group vs Platform | Manual aggregation | ⚠️ Partial |
| **US-098** | External Reporting | Manual consolidation | ⚠️ Partial |
| **US-080** | Auto Fluctuation Detect | ❌ Not included | ❌ Deferred |
| **US-015** | Evidence Management | ❌ Not included | ❌ Deferred |

**Key:**
- ✅ Full: Complete implementation
- ⚠️ Partial: Core capability present, automation missing
- ❌ Deferred: Not included in 180h scope

---

## Success Criteria

### Definition of Done

**Build Phase Complete When:**
- [ ] Quarterly_Reporting_Period__c deployed with 8 records
- [ ] Quarterly_KPI_Summary__c deployed with 60 KPI fields
- [ ] Is_Estimated__c added to 3 standard objects
- [ ] 2 reports functional
- [ ] CSV template created
- [ ] All documentation complete
- [ ] Training delivered
- [ ] Change set ready for production

**Deployment Complete When:**
- [ ] All components deployed to production
- [ ] Historical data imported (5 hours)
- [ ] 6 UAT scenarios passed
- [ ] Users trained and can enter data
- [ ] Support team trained
- [ ] UAT sign-off received

---

## Comparison: Ultra-Minimal vs Previous Plans

| Aspect | Ultra-Minimal (180h) | v3.0 Minimal (165-195h) | Import Mgmt + v3.0 (220-250h) |
|--------|----------------------|-------------------------|-------------------------------|
| **Build Hours** | 180h (exact) | 165-195h | 220-250h |
| **Custom Objects** | 2 | 2 | 3 (includes ImportRecord) |
| **Custom Fields** | 66 | 66 | 131 (65 on ImportRecord) |
| **Import Management** | ❌ No | ❌ No | ✅ Yes |
| **Excel Template** | CSV only | ✅ Yes | ✅ Yes |
| **Custom Entry Form** | ❌ No | ✅ Lightweight | ✅ Yes |
| **Reports** | 2 | 3-5 | 5 |
| **Flows/Apex** | ❌ None | ❌ None | ✅ Yes (batch processing) |
| **Validation** | ❌ None | ❌ None | ❌ None |
| **Dashboard** | ❌ No | ❌ Optional | ✅ Yes |
| **User Experience** | ⚠️ Basic | ⚠️ Basic | ✅ Good |
| **Data Entry Method** | Manual + Data Loader | Manual + Excel | Self-service import |
| **Future Proof** | ⚠️ Low | ⚠️ Medium | ✅ High |

---

## Recommendation

### ✅ YES - This Ultra-Minimal Version Fulfills Must-Haves in 180 Hours

**Core Must-Haves Delivered:**
1. ✅ US-018: Enter 60 ESG KPIs quarterly (Quarterly_KPI_Summary__c)
2. ✅ US-014: Flag estimated vs measured (Is_Estimated__c)
3. ✅ US-016: Document fluctuations (DocumentClause)
4. ✅ US-063/US-065: Intensity metrics (formula fields)
5. ✅ US-082/US-083: Platform KPIs + Qualitative (Account lookup + DocumentClause)

**Trade-Offs:**
- ❌ No Import Management (use Data Loader)
- ❌ No custom forms (standard Salesforce UI)
- ❌ No automation (manual processes)
- ❌ Minimal reporting (2 reports only)

**When to Choose This Version:**
- ✅ **Budget is strict 180 hours (no flexibility)**
- ✅ **Small user base (4-10 platforms)**
- ✅ **Quarterly frequency is manageable (4 entries/year)**
- ✅ **IT support available for Data Loader**
- ✅ **Users comfortable with standard Salesforce UI**
- ✅ **Plan to enhance in Phase 2**

**When to Choose v3.0 Minimal (165-195h) Instead:**
- Better UX with lightweight custom form (+16h)
- Excel template integration (+8h)
- More reports (3-5 vs 2) (+6h)
- Dashboard for executives (+4h optional)
- **Total: 195h vs 180h (needs 15 more hours)**

**When to Choose Import Management + v3.0 (220-250h):**
- Self-service bulk import
- Scalable to 20+ platforms
- Future-proof architecture
- Better user experience
- **Total: 240h vs 180h (needs 60 more hours)**

---

## Project Schedule: 5 Weeks (180 Hours)

### Week 1 (40 hours): Data Model
- [ ] Create Quarterly_Reporting_Period__c (4h)
- [ ] Create Quarterly_KPI_Summary__c (18h)
- [ ] Add Is_Estimated__c fields (1.5h)
- [ ] Security setup (6.5h)
- [ ] Start CSV template (4h)
- [ ] Buffer (6h)

**Checkpoint:** Core objects deployed

---

### Week 2 (40 hours): Reporting & Tools
- [ ] Create custom report type (1h)
- [ ] Build 2 reports (3.5h)
- [ ] Create list views (1.5h)
- [ ] Finish CSV template (4h)
- [ ] DocumentClause setup (4h)
- [ ] Unit testing (12h)
- [ ] Buffer (14h)

**Checkpoint:** Reporting functional

---

### Week 3 (40 hours): Testing
- [ ] Integration testing (8h)
- [ ] UAT prep (5h)
- [ ] Start technical documentation (15h)
- [ ] Start user documentation (12h)

**Checkpoint:** Testing complete

---

### Week 4 (40 hours): Documentation
- [ ] Finish user documentation (8h)
- [ ] Training materials (8h)
- [ ] Training delivery (7h)
- [ ] Change set creation (8h)
- [ ] Deployment documentation (6h)
- [ ] Stakeholder review (3h)

**Checkpoint:** Ready for deployment

---

### Week 5 (20 hours): Deployment Prep
- [ ] Finalize all documentation (8h)
- [ ] Final testing (if needed) (4h)
- [ ] Deployment runbook (2h)
- [ ] Handoff preparation (6h)

**Checkpoint:** Change set ready for production

---

### Week 6 (60 hours - Deployment Team): Production Go-Live
- [ ] Deploy to production (10h)
- [ ] Import historical data (5h)
- [ ] UAT (15h)
- [ ] Stabilization (15h)
- [ ] Buffer (15h)

**Checkpoint:** Live in production

---

## Deliverables Summary

### Technical Deliverables
1. ✅ 2 custom objects (Quarterly_Reporting_Period__c, Quarterly_KPI_Summary__c)
2. ✅ 66 custom fields (60 KPIs + 3 core + 2 formulas + 3 data quality)
3. ✅ 3 permission sets
4. ✅ 2 reports
5. ✅ 1 custom report type
6. ✅ 5 list views
7. ✅ CSV/Excel template for Data Loader
8. ✅ DocumentClause record type + layout

### Documentation Deliverables
1. ✅ Technical documentation (15 hours)
2. ✅ User documentation for Business Owners (10 hours)
3. ✅ User documentation for ESG Admins (10 hours)
4. ✅ Training materials (8 hours)
5. ✅ Deployment documentation (6 hours)

### Training Deliverables
1. ✅ Business Owner training (2 hours)
2. ✅ ESG Admin training (3 hours)
3. ✅ Q&A support (2 hours)

---

## Total Cost Summary

| Phase | Hours | Cost @ $150/hr | Cost @ $200/hr |
|-------|-------|----------------|----------------|
| **Build** | 180h | $27,000 | $36,000 |
| **Deploy** | 60h | $9,000 | $12,000 |
| **TOTAL** | 240h | **$36,000** | **$48,000** |

**Ongoing Costs:**
- Admin support: ~2-4 hours/month (Data Loader imports)
- Annual cost: $3,600-$7,200 @ $150/hr

---

## Final Answer

### Can You Build a Barebone Solution in 180 Hours?

# ✅ YES - Ultra-Minimal Version Exactly Fits 180 Hours

**What You Get:**
- 2 custom objects for quarterly KPI tracking
- 60 quantitative KPI fields + 2 intensity metrics
- Data quality flags on 3 emission objects
- DocumentClause for qualitative KPIs
- CSV template for bulk import (Data Loader)
- 2 essential reports
- Complete documentation and training
- 24.5 hour buffer for issues

**What You Don't Get:**
- Import Management (use Data Loader instead)
- Custom entry forms (use standard Salesforce UI)
- Excel template integration (CSV only)
- Validation rules (manual QA)
- Automation (no flows/Apex)
- Dashboard (reports only)

**Must-Have Requirements: 7 of 7 fulfilled ✅**

**Recommended Next Step:**
Start with this ultra-minimal version, validate with users for 1-2 quarters, then invest in Phase 2 enhancements (Import Management, custom forms, dashboards) based on actual usage patterns.

---

*This ultra-minimal architecture delivers core functionality within your exact 180-hour budget while maintaining the option to enhance later.*
