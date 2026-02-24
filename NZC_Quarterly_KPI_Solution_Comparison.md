# Net Zero Cloud Quarterly KPI Reporting - Solution Comparison Matrix

**Document Version:** 1.0  
**Date:** February 11, 2026  
**Purpose:** Quick reference guide to select the right implementation option

---

## Executive Summary Table

| Criteria | Option 1: Minimal | Option 2: Moderate (Recommended) | Option 3: Enterprise |
|----------|-------------------|----------------------------------|---------------------|
| **Implementation Time** | 2-3 sprints | 4-6 sprints | 8-12 sprints |
| **Technical Complexity** | Low | Medium | High |
| **Custom Objects** | 0 new objects | 5 new objects | 8+ new objects |
| **Custom Fields** | 15-20 fields | 30-40 fields | 50+ fields |
| **Maintenance Effort** | Low | Medium | High |
| **Scalability** | Limited | Good | Excellent |
| **Total Cost (estimate)** | $15-25K | $50-75K | $150-250K |
| **Best For** | Small orgs, quick wins | Mid-size, growth-oriented | Enterprise, complex needs |
| **Data Integrity** | Manual entry risk | Automated with validation | Full automation & audit |
| **Reporting Capability** | Basic | Comprehensive | Advanced analytics |

---

## Detailed Feature Comparison

### Data Model Features

| Feature | Option 1 | Option 2 | Option 3 |
|---------|----------|----------|----------|
| **Quarterly Period Management** | Manual date fields | Dedicated `Quarterly_Reporting_Period__c` object | Full period hierarchy with fiscal year support |
| **Cross-Domain Linking** | Lookup fields only | Junction object `Environmental_Social_Link__c` | Multiple junction objects + allocation engine |
| **KPI Calculation** | Formula fields only | Formula + Flow automation | Formula + Flow + Apex batch jobs |
| **Historical Comparison** | Manual fields for prior period | Lookup to prior period + formulas | Full time-series with unlimited lookback |
| **Data Quality** | Basic validation rules | Validation rules + Flow checks | Advanced validation + data quality scoring |
| **Materiality Tracking** | Not supported | Basic with `Materiality_Impact_Link__c` | Full framework with target management |
| **Allocation Support** | Not supported | Basic percentage allocation | Advanced multi-method allocation |

### Functional Capabilities

| Capability | Option 1 | Option 2 | Option 3 |
|------------|----------|----------|----------|
| **Environmental KPIs** | 5-8 KPIs | 15-20 KPIs | 30+ KPIs |
| **Social KPIs** | 3-5 KPIs | 8-10 KPIs | 15+ KPIs |
| **Governance KPIs** | 3-5 KPIs | 6-8 KPIs | 12+ KPIs |
| **Cross-Domain KPIs** | Limited (2-3) | Good (5-7) | Comprehensive (15+) |
| **Variance Analysis** | QoQ only | QoQ + YoY | Multi-period with trends |
| **Business Function Breakdown** | Not supported | Manual allocation | Automated allocation |
| **Multi-Entity Consolidation** | Single entity only | Limited (shared Account) | Full multi-entity with rollups |
| **Target Management** | Not supported | Manual fields | Dedicated target framework |
| **Scenario Planning** | Not supported | Not supported | Supported with sandbox |

### Technical Architecture

| Component | Option 1 | Option 2 | Option 3 |
|-----------|----------|----------|----------|
| **Automation** | 0-2 Flows | 5-8 Flows | 10+ Flows + Apex |
| **Apex Code** | None | Optional helper class | Required (batch, triggers, services) |
| **Integration Points** | Manual data entry | REST API for data loads | Full API + Platform Events |
| **Data Volume Support** | <5K records/quarter | <50K records/quarter | 500K+ records/quarter |
| **Performance** | Good for small data | Good | Optimized for large data |
| **Scheduled Jobs** | None | 1-2 scheduled flows | Multiple batch jobs |
| **Real-Time Updates** | No | Limited (flows) | Yes (triggers + platform events) |
| **Audit Trail** | Standard Salesforce | Enhanced with timestamps | Full audit log with custom object |

### Reporting & Analytics

| Feature | Option 1 | Option 2 | Option 3 |
|---------|----------|----------|----------|
| **Standard Reports** | 5-10 reports | 15-20 reports | 30+ reports |
| **Custom Report Types** | 1-2 | 4-6 | 10+ |
| **Dashboards** | 1 basic dashboard | 3-5 dashboards | 8+ role-based dashboards |
| **Data Visualization** | Basic charts | Advanced charts + gauges | Full Einstein Analytics |
| **Export Capability** | Excel export | Excel + PDF | Automated report distribution |
| **External BI Tool Integration** | Not optimized | API access | Optimized connectors |
| **Real-Time Dashboard** | No | Limited | Yes |
| **Mobile Access** | Limited | Good | Optimized mobile app |

### User Experience

| Aspect | Option 1 | Option 2 | Option 3 |
|--------|----------|----------|----------|
| **Ease of Use** | High (simple) | Medium | Medium (complex but powerful) |
| **Training Required** | 2-4 hours | 1-2 days | 3-5 days |
| **Data Entry Effort** | High (manual) | Medium (semi-automated) | Low (fully automated) |
| **Report Generation Time** | Minutes | Seconds | Real-time |
| **User Roles Supported** | 1-2 personas | 4-5 personas | 10+ personas |
| **Customization by Users** | Limited | Good | Extensive |
| **Error Handling** | Manual correction | Automated alerts | Self-healing workflows |

### Compliance & Governance

| Requirement | Option 1 | Option 2 | Option 3 |
|-------------|----------|----------|----------|
| **Data Lineage** | Not tracked | Basic tracking | Full lineage |
| **Approval Workflows** | Not supported | Basic (1-level) | Multi-level with matrix |
| **Period Locking** | Manual checkbox | Automated with validation | Workflow-driven with audit |
| **Version Control** | Not supported | Manual versioning | Automated versioning |
| **Regulatory Reporting** | Manual compilation | Semi-automated | Automated with templates |
| **Disclosure Management** | Not integrated | Integrated via MaterialityTopic | Full disclosure framework |
| **SOX Compliance** | Not supported | Basic controls | Full SOX controls |

---

## Use Case Fit Analysis

### When to Choose Option 1 (Minimal)

✅ **Good Fit:**
- Small company (<500 employees)
- Single business unit or entity
- Limited ESG reporting requirements
- Budget constrained (<$25K)
- Need results within 1-2 months
- Infrequent reporting (annual or semi-annual)
- Small IT team (1-2 admins)
- Simple organizational structure

❌ **Poor Fit:**
- Rapid growth expected
- Multiple subsidiaries
- Complex allocation requirements
- Regulatory disclosure requirements
- High data volume
- Need for automated workflows

**Example Scenario:**
"A startup with 200 employees needs basic quarterly ESG reporting to share with investors. They have one office, simple operations, and a single Salesforce admin."

---

### When to Choose Option 2 (Moderate - Recommended)

✅ **Good Fit:**
- Mid-size company (500-5000 employees)
- Multiple business units
- Moderate ESG reporting needs
- Growth trajectory
- Budget available ($50-75K)
- 3-6 month implementation window
- Regular reporting needs (quarterly)
- Dedicated Salesforce team (2-4 people)
- Planning for future scaling

❌ **Poor Fit:**
- Very small org with no growth plans
- Extremely complex multi-entity structure
- Real-time reporting requirements
- Very high transaction volumes
- Need for predictive analytics

**Example Scenario:**
"A manufacturing company with 2000 employees across 5 locations needs quarterly ESG reporting for board meetings and annual sustainability report. They want to track emissions, safety incidents, and employee development with proper data linkage."

---

### When to Choose Option 3 (Enterprise)

✅ **Good Fit:**
- Large enterprise (5000+ employees)
- Multiple legal entities/subsidiaries
- Complex organizational structure
- Comprehensive ESG program
- Regulatory reporting requirements (e.g., CSRD, TCFD)
- High data volumes
- Budget available ($150K+)
- 6-12 month implementation acceptable
- Dedicated ESG and IT teams
- Integration with multiple systems
- Need for advanced analytics

❌ **Poor Fit:**
- Small company
- Simple reporting needs
- Limited budget
- Urgent timeline (<6 months)
- Small IT team

**Example Scenario:**
"A global corporation with 50,000 employees across 20 countries needs comprehensive ESG reporting for CSRD compliance. They have complex emissions allocation needs, multiple data sources, and require automated quarterly board reporting with full audit trails."

---

## Cost-Benefit Analysis

### Option 1: Minimal Customization

**Costs:**
- Configuration: $10-15K
- Training: $2-3K
- Documentation: $2-3K
- Testing: $1-2K
- **Total: $15-25K**

**Annual Maintenance:**
- Admin support: $5-8K/year
- Minor enhancements: $2-3K/year
- **Total: $7-11K/year**

**Benefits:**
- Quick time to value (8-12 weeks)
- Low technical debt
- Easy to understand and use
- Low training overhead
- Can upgrade to Option 2 later

**ROI Calculation:**
- Time saved on manual reporting: 40 hours/quarter = 160 hours/year
- At $100/hour = $16,000/year saved
- **Payback period: 1.5-2 years**

---

### Option 2: Moderate Customization (Recommended)

**Costs:**
- Configuration: $25-35K
- Custom development: $15-20K
- Integration: $5-8K
- Training: $5-7K
- Documentation: $3-5K
- Testing & QA: $3-5K
- **Total: $56-80K**

**Annual Maintenance:**
- Admin support: $10-15K/year
- Development support: $8-12K/year
- Enhancements: $5-8K/year
- **Total: $23-35K/year**

**Benefits:**
- Comprehensive quarterly reporting
- Automated data aggregation
- Cross-domain analysis capability
- Scalable for growth
- Better data quality
- Reduced manual effort

**ROI Calculation:**
- Time saved on reporting: 120 hours/quarter = 480 hours/year
- At $100/hour = $48,000/year saved
- Improved decision making value: $25,000/year
- **Total value: $73,000/year**
- **Payback period: 10-13 months**

---

### Option 3: Enterprise Customization

**Costs:**
- Configuration: $40-60K
- Custom development: $60-90K
- Integration: $20-30K
- Training: $10-15K
- Documentation: $8-12K
- Testing & QA: $15-20K
- Change management: $10-15K
- **Total: $163-242K**

**Annual Maintenance:**
- Admin support: $20-30K/year
- Development support: $25-35K/year
- Enhancements: $15-25K/year
- License costs: $10-15K/year
- **Total: $70-105K/year**

**Benefits:**
- Enterprise-grade solution
- Full automation
- Advanced analytics
- Multi-entity consolidation
- Regulatory compliance support
- Real-time reporting
- Predictive capabilities
- Full audit trail

**ROI Calculation:**
- Time saved on reporting: 400 hours/quarter = 1600 hours/year
- At $100/hour = $160,000/year saved
- Avoided consultant costs: $50,000/year
- Improved compliance (risk reduction): $100,000/year
- Better strategic decisions: $75,000/year
- **Total value: $385,000/year**
- **Payback period: 5-8 months**

---

## Migration Path

### Scenario: Start with Option 1, Upgrade to Option 2

**Migration Complexity:** Medium

**Steps:**
1. Create new custom objects (Quarterly_Reporting_Period__c, etc.)
2. Migrate data from custom fields to new objects
3. Build junction objects
4. Populate Environmental_Social_Link__c from existing data
5. Deploy flows and automation
6. Test and validate
7. Train users on new features
8. Cutover

**Estimated Effort:** 3-4 sprints
**Cost:** $30-45K
**Downtime:** Minimal (parallel systems during migration)

**Data Preserved:**
- All historical KPI data
- All relationships (via migration scripts)
- All reports (need reconfiguration)

---

### Scenario: Start with Option 2, Upgrade to Option 3

**Migration Complexity:** Low-Medium

**Steps:**
1. Add new custom objects (Sustainability_Target__c, etc.)
2. Enhance existing objects with additional fields
3. Deploy Apex code and batch jobs
4. Set up advanced integrations
5. Configure Einstein Analytics
6. Migrate to multi-entity structure if needed
7. Train users on advanced features

**Estimated Effort:** 4-6 sprints
**Cost:** $80-120K
**Downtime:** Minimal

**Data Preserved:**
- All existing data
- All existing functionality
- All reports and dashboards

---

## Decision Framework

### Step 1: Assess Your Current State

**Organizational Factors:**
- [ ] Number of employees: _______
- [ ] Number of entities/business units: _______
- [ ] Current ESG maturity level: ☐ Basic ☐ Intermediate ☐ Advanced
- [ ] Reporting frequency needed: ☐ Annual ☐ Semi-annual ☐ Quarterly ☐ Monthly
- [ ] Regulatory requirements: ☐ None ☐ Voluntary ☐ Mandatory
- [ ] Data volume: ☐ <10K records ☐ 10-100K ☐ >100K

**Technical Factors:**
- [ ] Salesforce team size: _______
- [ ] Apex development capability: ☐ None ☐ Limited ☐ Strong
- [ ] Integration requirements: ☐ None ☐ Few ☐ Many
- [ ] Existing customizations: ☐ Light ☐ Moderate ☐ Heavy

**Budget & Timeline:**
- [ ] Available budget: $_______ (one-time) + $_______ (annual)
- [ ] Timeline requirement: ☐ <3 months ☐ 3-6 months ☐ 6-12 months ☐ Flexible
- [ ] Urgency: ☐ Low ☐ Medium ☐ High

### Step 2: Calculate Your Score

**Organizational Score:**
- Employees <500: 1 point | 500-2000: 2 points | 2000-5000: 3 points | >5000: 4 points
- Entities: Single: 1 point | 2-5: 2 points | 6-10: 3 points | >10: 4 points
- ESG Maturity: Basic: 1 point | Intermediate: 2 points | Advanced: 3 points
- Frequency: Annual: 1 point | Semi-annual: 2 points | Quarterly: 3 points | Monthly: 4 points
- Regulatory: None: 1 point | Voluntary: 2 points | Mandatory: 4 points
- Data Volume: <10K: 1 point | 10-100K: 2 points | >100K: 3 points

**Technical Score:**
- Team Size: 1-2: 1 point | 3-5: 2 points | >5: 3 points
- Apex Capability: None: 1 point | Limited: 2 points | Strong: 3 points
- Integration: None: 1 point | Few: 2 points | Many: 3 points
- Customizations: Light: 1 point | Moderate: 2 points | Heavy: 3 points

**Budget Score:**
- Budget <$30K: 1 point | $30-80K: 2 points | $80-150K: 3 points | >$150K: 4 points
- Timeline <3mo: 1 point | 3-6mo: 2 points | 6-12mo: 3 points | Flexible: 4 points

### Step 3: Recommendation

**Total Score:**
- **0-15 points:** Choose Option 1 (Minimal)
- **16-30 points:** Choose Option 2 (Moderate) - MOST COMMON
- **31-45 points:** Choose Option 3 (Enterprise)

---

## Frequently Asked Questions

### Q1: Can we start with Option 1 and upgrade later?
**A:** Yes! Option 1 is designed with upgrade path in mind. You can migrate to Option 2 with moderate effort (3-4 sprints, $30-45K). However, some reports and formulas will need reconfiguration.

### Q2: How long does each option take to go live?
**A:** 
- Option 1: 8-12 weeks
- Option 2: 16-24 weeks
- Option 3: 32-48 weeks

### Q3: What if we need features from multiple options?
**A:** You can create a hybrid approach. Most commonly, companies implement Option 2 foundation with selected Option 3 features (e.g., target management). This typically adds 2-4 sprints and $20-40K.

### Q4: Do these options support multi-currency?
**A:** Yes, all options support Salesforce multi-currency. Option 3 provides the most sophisticated currency handling with dated exchange rates and corporate currency consolidation.

### Q5: Can we use existing NZC fields or do we need all custom fields?
**A:** All options leverage existing NZC fields as much as possible. Custom fields are added only where needed for quarterly breakdowns and cross-domain linking.

### Q6: What about data governance and access control?
**A:** All options support role-based access control. Option 3 provides the most granular control with field-level security, record-level locking, and comprehensive audit trails.

### Q7: How do these integrate with external ESG reporting platforms?
**A:** 
- Option 1: Manual export to Excel
- Option 2: REST API for data extraction
- Option 3: Real-time API integration with major platforms (e.g., Workiva, Cority, Envizi)

### Q8: What if our fiscal year doesn't match calendar year?
**A:** All options support custom fiscal year definitions. You can configure quarters to match your fiscal calendar (e.g., fiscal year starting April 1).

---

## Recommendations Summary

### For Most Organizations: Choose Option 2

Option 2 (Moderate Customization) provides the best balance of:
- ✅ Comprehensive functionality
- ✅ Reasonable implementation time (4-6 sprints)
- ✅ Manageable cost ($50-75K)
- ✅ Scalability for growth
- ✅ Clear upgrade path to Option 3
- ✅ Strong ROI (payback in ~1 year)

### Special Considerations

**Choose Option 1 if:**
- You're a small company testing ESG reporting
- You need results in <3 months
- Your budget is limited (<$30K)
- You have simple reporting needs

**Choose Option 3 if:**
- You're subject to mandatory ESG disclosure regulations
- You have complex multi-entity structure
- You need real-time analytics
- You have the budget and timeline

---

## Next Steps

1. **Complete the Decision Framework** (above) to calculate your score
2. **Review the detailed architecture document** (`NZC_Quarterly_KPI_Architecture.md`)
3. **Review the ERD diagrams** (`NZC_Quarterly_KPI_ERD.md`)
4. **Review the implementation guide** (`NZC_Quarterly_KPI_Implementation_Guide.md`)
5. **Schedule a stakeholder workshop** to review options
6. **Create a business case** using the ROI calculations
7. **Get executive approval** for budget and timeline
8. **Engage Salesforce implementation partner** or internal team
9. **Kick off Phase 1** of your chosen option

---

## Document Updates

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | 2026-02-11 | Initial document created |

---

**Questions or need clarification?** Contact your Salesforce implementation team or Net Zero Cloud specialist.
