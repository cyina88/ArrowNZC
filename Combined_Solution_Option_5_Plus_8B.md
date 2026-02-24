# Combined Solution: Import Management + v3.0 Minimal + Quarterly CFR Automation
## Option 5 + Option 8B: Complete Automated Solution

**Date:** February 11, 2026  
**Solution Name:** Import Management + v3.0 Minimal + Quarterly CFR Automation  
**Total Build Hours:** 240-245 hours  
**Total Cost:** $45,000-$60,000  
**Timeline:** 6-7 weeks

---

## Executive Summary

### What This Solution Includes

This is a **comprehensive solution** that combines:

1. **v3.0 Minimal Base** (180h) - Core quarterly KPI architecture
2. **Import Management** (+40h) - Bulk import and better UX
3. **Option 8B: Quarterly CFR Automation** (+20-25h) - Auto-create carbon footprint records

**Total:** 240-245 hours of implementation

---

## Solution Components Breakdown

### Component 1: v3.0 Minimal Base (180 hours)

**What's Included:**
- ✅ 2 Custom Objects:
  - `Quarterly_Reporting_Period__c`
  - `Quarterly_KPI_Summary__c`
- ✅ 66 Custom Fields:
  - 60 quantitative KPI fields
  - 2 intensity metric formula fields
  - 4 core fields
- ✅ Basic Reporting (2 reports)
- ✅ Data Quality Flag (`Is_Estimated__c` on 3 NZC objects)

**Cost:** $18,000-$28,000

---

### Component 2: Import Management Solution (+40 hours)

**What's Added:**
- ✅ `ImportRecord__c` staging object
- ✅ Custom Metadata Types:
  - `ConsumptionSetting__mdt`
  - `ConsumptionMapping__mdt`
  - `ConsumptionGeneralMapping__mdt`
- ✅ Custom Settings (`NZCMasterSettings__c`)
- ✅ Apex Classes:
  - `NZC_ImportRecordBatch`
  - `NZC_ImportRecordScheduler`
  - `NZC_ImportRecordManager`
  - `NZC_ImportRecordService`
  - `NZC_ImportRecordDataGateway`
- ✅ Apex Trigger (`NZC_ImportRecordTrigger`)
- ✅ Custom Lightning Component (`nzc_ImportRecordBatchStart`)
- ✅ Custom Lightning Page for data entry
- ✅ Excel import capability (self-service)
- ✅ 5 pre-built reports
- ✅ Optional dashboard

**Benefits:**
- ✅ Self-service bulk import (Excel)
- ✅ Better user experience (custom form)
- ✅ Field grouping and help text
- ✅ Basic validation rules
- ✅ Pre-built reports

**Additional Cost:** +$6,000-$8,000

**Total After Component 2:** 220 hours ($42,000-$56,000)

---

### Component 3: Option 8B - Quarterly CFR Automation (+20-25 hours)

**What's Added:**
- ✅ Record-triggered flows on Energy Use records:
  - `StnryAssetEnrgyUse` → `StnryAssetCrbnFtprnt`
  - `VehicleAssetEnrgyUse` → `VehicleAssetCrbnFtprnt`
- ✅ Quarter determination logic (formula fields)
- ✅ Apex class for aggregation:
  - `NZC_QuarterlyCarbonFootprintAutomation`
- ✅ Custom fields on CFR objects (if allowed):
  - `Quarter__c` (Picklist: Q1, Q2, Q3, Q4)
  - `Quarterly_Reporting_Period__c` (Lookup)
  - `Is_Quarterly_Record__c` (Checkbox)
- ✅ Formula fields on Energy Use objects:
  - `Quarter__c` (Formula)
  - `Year__c` (Formula)
- ✅ Matching logic (Source + Quarter + Year)
- ✅ Aggregation logic (sum multiple EUR per quarter)

**Benefits:**
- ✅ Automatic quarterly carbon footprint creation
- ✅ Leverages NZC's built-in CFR capabilities
- ✅ Intensity metrics in Lightning reports
- ✅ Quarterly variance tracking
- ✅ Reduces manual data entry

**Additional Cost:** +$3,000-$5,000

**Total After Component 3:** 240-245 hours ($45,000-$60,000)

---

## Complete Feature List

### Data Entry & Import

| Feature | Status | Details |
|---------|--------|--------|
| **Manual Entry** | ✅ | Custom Lightning page with field grouping |
| **Bulk Import** | ✅ | Self-service Excel import via Import Management |
| **Custom Form** | ✅ | Fields grouped by category, help text |
| **Validation** | ✅ | Basic validation rules (required fields) |
| **Error Handling** | ✅ | Import error tracking and reporting |

### Automation

| Feature | Status | Details |
|---------|--------|--------|
| **Energy Use → CFR** | ✅ | Automatic quarterly CFR creation |
| **Quarter Determination** | ✅ | Auto-calculate from End Date |
| **Aggregation** | ✅ | Sum multiple EUR records per quarter |
| **Matching Logic** | ✅ | Match by Source + Quarter + Year |
| **Workflows** | ⚠️ | Basic only (no complex workflows) |
| **Fluctuation Detection** | ❌ | Manual (not automated) |
| **Evidence Management** | ❌ | Manual (not automated) |

### Reporting & Analytics

| Feature | Status | Details |
|---------|--------|--------|
| **Standard Reports** | ✅ | 5 pre-built reports |
| **Dashboards** | ⚠️ | Optional dashboard |
| **Intensity Metrics** | ✅ | Formula fields + Lightning report formulas |
| **Quarterly Comparison** | ✅ | QoQ variance tracking |
| **Year-over-Year** | ✅ | YoY variance tracking |
| **Platform Comparison** | ✅ | Matrix reports |

### Integration

| Feature | Status | Details |
|---------|--------|--------|
| **NZC Object Links** | ⚠️ | Can add v3.1 Enhanced (+15h) |
| **Carbon Footprint Links** | ⚠️ | Can add v3.2 Enhanced (+9.5h) |
| **Energy Use Automation** | ✅ | Included (Option 8B) |

---

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                    DATA SOURCES                              │
├─────────────────────────────────────────────────────────────┤
│  • Excel Files (via Import Management)                      │
│  • Manual Entry (Custom Lightning Page)                     │
│  • Energy Use Records (from Import Management)              │
└─────────────────────────────────────────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────────────┐
│              IMPORT MANAGEMENT SOLUTION                      │
├─────────────────────────────────────────────────────────────┤
│  ImportRecord__c (Staging)                                  │
│    ↓                                                        │
│  [NZC_ImportRecordBatch]                                    │
│    ↓                                                        │
│  Energy Use Records Created:                                │
│  • StnryAssetEnrgyUse                                       │
│  • VehicleAssetEnrgyUse                                     │
│  • AirTravelEnrgyUse                                        │
│  • [Other EUR types]                                        │
└─────────────────────────────────────────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────────────┐
│         OPTION 8B: QUARTERLY CFR AUTOMATION                 │
├─────────────────────────────────────────────────────────────┤
│  [Record-Triggered Flow on EUR]                             │
│    ↓                                                        │
│  Determine Quarter from EndDate                             │
│    ↓                                                        │
│  [Apex: Aggregate EUR Records]                              │
│    ↓                                                        │
│  Create/Update Quarterly CFR Records:                       │
│  • StnryAssetCrbnFtprnt (Quarterly)                        │
│  • VehicleAssetCrbnFtprnt (Quarterly)                       │
│    ↓                                                        │
│  Link to Quarterly_KPI_Summary__c                           │
└─────────────────────────────────────────────────────────────┘
                          ↓
┌─────────────────────────────────────────────────────────────┐
│              QUARTERLY KPI ARCHITECTURE                      │
├─────────────────────────────────────────────────────────────┤
│  Quarterly_Reporting_Period__c                              │
│    ↓ (Master-Detail)                                        │
│  Quarterly_KPI_Summary__c                                   │
│  • 60 KPI Fields                                            │
│  • 2 Intensity Metrics                                      │
│  • Links to CFR Records                                     │
│    ↓                                                        │
│  Lightning Reports & Dashboards                             │
└─────────────────────────────────────────────────────────────┘
```

---

## Implementation Timeline

### Week 1-2: Base Architecture + Import Management

**Week 1:**
- Install Import Management package (15h)
- Create Quarterly_Reporting_Period__c object (4h)
- Create Quarterly_KPI_Summary__c object (18h)
- Add Is_Estimated__c fields (1.5h)

**Week 2:**
- Configure Import Management for KPIs (16h)
- Security setup (6.5h)
- Custom Lightning page (8h)
- Basic validation rules (4h)

**Deliverable:** Base architecture + Import Management operational

---

### Week 3-4: Option 8B Automation

**Week 3:**
- Add Quarter fields to Energy Use objects (2h)
- Create record-triggered flows (8h)
- Develop Apex aggregation class (8h)
- Test quarter determination logic (2h)

**Week 4:**
- Add Quarter fields to CFR objects (if allowed) (4h)
- Implement matching logic (4h)
- Test aggregation and CFR creation (6h)
- Error handling and logging (2h)

**Deliverable:** Quarterly CFR automation operational

---

### Week 5-6: Reporting & Integration

**Week 5:**
- Create custom report types (2h)
- Build 5 pre-built reports (8h)
- Create Lightning report formulas for intensity metrics (4h)
- Optional dashboard (6h)

**Week 6:**
- Integration testing (8h)
- User acceptance testing prep (5h)
- Documentation (10h)

**Deliverable:** Complete solution ready for UAT

---

### Week 7: Deployment & Training

**Week 7:**
- Change set creation (8h)
- Sandbox deployment (4h)
- User training (7h)
- Production deployment (8h)
- Go-live support (5h)

**Deliverable:** Solution live in production

**Total Timeline:** 6-7 weeks

---

## Pros and Cons

### ✅ **PROS**

1. **Complete Automation**
   - Automatic quarterly CFR creation from energy use
   - Self-service bulk import
   - Reduces manual data entry significantly

2. **Better User Experience**
   - Custom Lightning page
   - Field grouping and help text
   - Self-service Excel import
   - Pre-built reports

3. **Leverages NZC Capabilities**
   - Uses CFR's built-in aggregation
   - Uses CFR's built-in intensity calculations
   - Uses CFR's built-in variance calculations
   - Better integration with NZC reporting

4. **Quarterly Intensity Metrics**
   - Can calculate in Lightning reports
   - No custom fields needed for basic metrics
   - Flexible for ad-hoc analysis
   - QoQ and YoY comparison

5. **Scalability**
   - Handles 4-20+ platforms efficiently
   - Self-service reduces admin burden
   - Can scale to monthly frequency

6. **Time Savings**
   - Saves 24-33 hours/year in manual work
   - Faster data entry (10 min vs. 15-20 min per platform)
   - Pre-built reports save 6 hours/year
   - Automatic CFR creation saves 4-8 hours/quarter

---

### ❌ **CONS**

1. **Higher Cost**
   - $45,000-$60,000 total investment
   - 240-245 hours implementation
   - Longer timeline (6-7 weeks)

2. **Managed Package Risk**
   - May not be able to add Quarter fields to CFR objects
   - Upgrade compatibility concerns
   - Limited customization options

3. **Complex Aggregation Logic**
   - Requires Apex for performance
   - More complex code to maintain
   - May hit governor limits with many records

4. **Emission Calculation Complexity**
   - Must calculate emissions from consumption
   - Requires emission factors
   - May need NZC's calculation engine

5. **Scope3CrbnFtprnt Object Doesn't Exist**
   - Cannot create Scope 3 CFR records
   - Must aggregate to other objects

6. **Still Missing Some Features**
   - No automated fluctuation detection
   - No evidence management
   - No complex workflows
   - No approval processes

---

## Cost Breakdown

### One-Time Implementation

| Component | Hours | Cost ($150/hr) | Cost ($200/hr) |
|-----------|-------|----------------|----------------|
| **v3.0 Minimal Base** | 180h | $27,000 | $36,000 |
| **Import Management** | 40h | $6,000 | $8,000 |
| **Option 8B Automation** | 20-25h | $3,000-$3,750 | $4,000-$5,000 |
| **Testing** | 15h | $2,250 | $3,000 |
| **Documentation** | 10h | $1,500 | $2,000 |
| **Training** | 7h | $1,050 | $1,400 |
| **Deployment** | 12h | $1,800 | $2,400 |
| **TOTAL** | **284-289h** | **$42,600-$44,100** | **$56,800-$59,800** |

**Rounded:** $45,000-$60,000

---

### Annual Maintenance

| Item | Hours/Year | Cost ($150/hr) | Cost ($200/hr) |
|------|------------|----------------|----------------|
| **Admin Support** | 40h | $6,000 | $8,000 |
| **Bug Fixes** | 10h | $1,500 | $2,000 |
| **Enhancements** | 20h | $3,000 | $4,000 |
| **TOTAL** | **70h** | **$10,500** | **$14,000** |

---

### 3-Year Total Cost of Ownership

| Year | Implementation | Maintenance | Total |
|------|----------------|-------------|-------|
| **Year 0** | $45,000-$60,000 | - | $45,000-$60,000 |
| **Year 1** | - | $10,500-$14,000 | $10,500-$14,000 |
| **Year 2** | - | $10,500-$14,000 | $10,500-$14,000 |
| **Year 3** | - | $10,500-$14,000 | $10,500-$14,000 |
| **TOTAL** | $45,000-$60,000 | $31,500-$42,000 | **$76,500-$102,000** |

---

## ROI Analysis

### Time Savings Per Year

| Activity | Frequency | Time Saved | Annual Savings |
|----------|-----------|------------|----------------|
| **KPI Data Entry** | Quarterly | 1.3-2.6 hours | 5.2-10.4 hours |
| **Bulk Import** | Quarterly | 6-10 hours | 24-40 hours |
| **Report Generation** | Quarterly | 1.5 hours | 6 hours |
| **Data Quality Review** | Quarterly | 1-2 hours | 4-8 hours |
| **Platform Comparison** | Quarterly | 1.5 hours | 6 hours |
| **CFR Creation** | Quarterly | 1-2 hours | 4-8 hours |
| **TOTAL ANNUAL SAVINGS** | | | **50-78 hours/year** |

### Cost Savings

- **Annual Time Savings:** 50-78 hours
- **Average User Cost:** $100/hour
- **Annual Cost Savings:** $5,000-$7,800/year
- **3-Year Cost Savings:** $15,000-$23,400

### ROI Calculation

- **Investment:** $45,000-$60,000
- **3-Year Savings:** $15,000-$23,400
- **Net Cost:** $29,600-$45,000
- **Payback Period:** 6-9 years

**Note:** ROI improves significantly if you factor in:
- Reduced errors (data quality)
- Better decision-making (better reporting)
- Regulatory compliance value
- Scalability benefits

---

## User Stories Fulfillment

### Must-Have Requirements (7/7 = 100%)

| User Story | Status | Implementation |
|------------|--------|----------------|
| **US-018: Enter ESG KPIs Quarterly** | ✅ | Custom form + Excel import |
| **US-014: Flag Estimated vs Measured** | ✅ | Is_Estimated__c fields |
| **US-016: Document Fluctuations** | ✅ | Manual DocumentClause entries |
| **US-063: Emissions Intensity** | ✅ | Formula fields + Lightning reports |
| **US-065: Energy Intensity** | ✅ | Formula fields + Lightning reports |
| **US-082: Platform-Specific KPIs** | ✅ | Account lookup + reports |
| **US-083: Quantitative + Qualitative** | ✅ | 60 fields + DocumentClause |

### Nice-to-Have Requirements (2/5 = 40%)

| User Story | Status | Implementation |
|------------|--------|----------------|
| **US-081: Entry Workflow** | ⚠️ Partial | Basic validation only |
| **US-092: Group vs Platform** | ⚠️ Partial | Platform comparison reports |
| **US-098: External Reporting** | ⚠️ Partial | Group-level report views |
| **US-080: Auto Fluctuation Detection** | ❌ | Manual only |
| **US-015: Evidence Management** | ❌ | Manual only |

**Total User Stories Fulfilled:** 9/12 (75%)

---

## Comparison with Other Options

| Aspect | Option 5 + 8B | v3.0 Minimal | Import Mgmt + v3.0 | v2.1 Simplified |
|--------|---------------|--------------|-------------------|-----------------|
| **Build Hours** | 240-245h | 180h | 220h | 400-550h |
| **Cost** | $45-60K | $18-28K | $42-56K | $58-83K |
| **Timeline** | 6-7 weeks | 1 month | 6 weeks | 5 months |
| **Automation** | High | None | Basic | Moderate |
| **CFR Automation** | ✅ Yes | ❌ No | ❌ No | ❌ No |
| **Bulk Import** | ✅ Yes | ❌ No | ✅ Yes | ✅ Yes |
| **Intensity Metrics** | ✅ Lightning Reports | ✅ Formulas | ✅ Formulas | ✅ Formulas |
| **Scalability** | Excellent | Limited | Good | Good |

---

## Optional Enhancements

### Can Add Later:

1. **v3.1 Enhanced** (+15h, +$2.25-3K)
   - Better NZC object integration
   - Source data formula fields

2. **v3.2 Enhanced** (+9.5h, +$1.43-1.9K)
   - Carbon footprint lookup fields
   - Comprehensive emission source coverage

3. **Option 8A** (+12-15h, +$1.8-3K)
   - Alternative: Aggregate to KPIs instead of CFR
   - Simpler, lower risk

---

## Decision Criteria

### Choose Option 5 + 8B If:

- ✅ You need quarterly carbon footprint records
- ✅ You want automatic CFR creation from energy use
- ✅ You need intensity metrics in Lightning reports
- ✅ You have budget $45-60K
- ✅ You can wait 6-7 weeks
- ✅ You have 4-20+ platforms
- ✅ You want self-service bulk import

### Don't Choose If:

- ❌ Budget < $45K
- ❌ Need solution in < 6 weeks
- ❌ Only 1-3 platforms
- ❌ Manual CFR creation is acceptable
- ❌ Cannot add Quarter fields to CFR objects (test first!)

---

## Risk Assessment

### High Risks

1. **Managed Package Restrictions**
   - **Risk:** Cannot add Quarter fields to CFR objects
   - **Mitigation:** Test in sandbox first
   - **Fallback:** Use Account-based relationships

2. **Aggregation Performance**
   - **Risk:** May hit governor limits with many records
   - **Mitigation:** Use Apex batch processing
   - **Fallback:** Process in smaller batches

### Medium Risks

1. **Emission Calculation Complexity**
   - **Risk:** Must calculate emissions from consumption
   - **Mitigation:** Use NZC's calculation engine if available
   - **Fallback:** Use standard emission factors

2. **Scope3CrbnFtprnt Object Missing**
   - **Risk:** Cannot create Scope 3 CFR records
   - **Mitigation:** Aggregate to VehicleAssetCrbnFtprnt
   - **Fallback:** Aggregate to Quarterly_KPI_Summary__c

### Low Risks

1. **Import Management Complexity**
   - **Risk:** Configuration complexity
   - **Mitigation:** Follow documentation closely
   - **Fallback:** Use Data Loader as backup

---

## Recommended Implementation Approach

### Phase 1: Base + Import Management (Weeks 1-2)

**Deliverable:** Import Management + v3.0 Minimal operational

**Benefits:**
- ✅ Get bulk import working first
- ✅ Validate Import Management setup
- ✅ Test custom form and reports

---

### Phase 2: Option 8B Automation (Weeks 3-4)

**Deliverable:** Quarterly CFR automation operational

**Benefits:**
- ✅ Add automation incrementally
- ✅ Test CFR creation logic
- ✅ Validate quarter matching

---

### Phase 3: Reporting & Integration (Weeks 5-6)

**Deliverable:** Complete solution with reporting

**Benefits:**
- ✅ Add intensity metrics
- ✅ Create comparison reports
- ✅ Finalize integration

---

### Phase 4: Deployment (Week 7)

**Deliverable:** Solution live in production

**Benefits:**
- ✅ Smooth deployment
- ✅ User training
- ✅ Go-live support

---

## Success Criteria

### Technical Success

- ✅ Import Management processes Excel files successfully
- ✅ Energy Use records created correctly
- ✅ Quarterly CFR records created automatically
- ✅ Intensity metrics calculate correctly
- ✅ Reports display data accurately

### Business Success

- ✅ Data entry time reduced by 50%+
- ✅ Bulk import saves 6-10 hours/quarter
- ✅ CFR creation automated (saves 4-8 hours/quarter)
- ✅ User adoption > 80%
- ✅ Data quality improved

---

## Conclusion

**Option 5 + Option 8B** is a **comprehensive solution** that provides:

- ✅ Complete automation (energy use → CFR)
- ✅ Self-service bulk import
- ✅ Better user experience
- ✅ Quarterly intensity metrics
- ✅ Scalability for growth

**Investment:** $45,000-$60,000  
**Timeline:** 6-7 weeks  
**ROI:** Payback in 6-9 years (improves with scale)

**Best For:**
- Organizations with 4-20+ platforms
- Need quarterly CFR records
- Want automation and better UX
- Budget allows $45-60K investment

---

*This combined solution provides the best balance of automation, user experience, and functionality for organizations needing comprehensive quarterly ESG KPI reporting with automated carbon footprint creation.*
