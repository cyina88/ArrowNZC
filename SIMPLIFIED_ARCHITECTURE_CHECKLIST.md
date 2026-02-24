# Simplified Architecture Deployment Checklist

## 📋 Quick Reference

**Architecture:** Simplified Solution (3 Objects, 7 Relationships)  
**Estimated Time:** 8-12 hours  
**Date:** February 2026

---

## ✅ Phase 1: Pre-Deployment Verification

### Prerequisites
- [ ] Salesforce Net Zero Cloud installed
- [ ] VS Code with Salesforce Extension Pack installed
- [ ] SFDX CLI installed and authenticated
- [ ] System Administrator access confirmed
- [ ] Customize Application permission granted

### Existing Objects Verification
- [ ] `ImportRecord__c` exists
- [ ] `Quarterly_Reporting_Period__c` exists
- [ ] `Quarterly_KPI_Summary__c` exists

### Standard NZC Objects Verification
- [ ] `StnryAssetCrbnFtprnt` (Carbon Footprint) accessible
- [ ] `EmployeeDevelopmentSum` (Employee Development Summary) accessible
- [ ] `OrgIncidentSummary` (Organization Incident Summary) accessible
- [ ] `DocumentClause` (Document Clause) accessible
- [ ] `Account` (Platform/Group Accounts) accessible

### Current State Documentation
- [ ] Screenshot of current Quarterly_KPI_Summary__c fields
- [ ] List of existing fields documented
- [ ] Current relationships documented

---

## ✅ Phase 2: Deploy Enhanced Quarterly_KPI_Summary__c

### Metadata Review
- [ ] Reviewed `Quarterly_KPI_Summary__c.object-meta.xml`
- [ ] Verified 4 new lookup fields present:
  - [ ] `Related_Carbon_Footprint__c`
  - [ ] `Related_Employee_Development__c`
  - [ ] `Related_Incident_Summary__c`
  - [ ] `Related_Document_Clause__c`
- [ ] Verified 4 new formula fields present:
  - [ ] `Source_Scope1_Emissions__c`
  - [ ] `Source_Employee_Count__c`
  - [ ] `Source_Incident_Count__c`
  - [ ] `Emissions_Per_Employee__c`

### Deployment
- [ ] Deployed Quarterly_KPI_Summary__c object metadata
- [ ] Deployment completed without errors
- [ ] Deployment logs reviewed

### Post-Deployment Verification
- [ ] Verified 4 lookup fields created:
  - [ ] `Related Carbon Footprint` visible in Object Manager
  - [ ] `Related Employee Development` visible in Object Manager
  - [ ] `Related Incident Summary` visible in Object Manager
  - [ ] `Related Document Clause` visible in Object Manager
- [ ] Verified 4 formula fields created:
  - [ ] `Source Scope 1 Emissions` visible
  - [ ] `Source Employee Count` visible
  - [ ] `Source Incident Count` visible
  - [ ] `Emissions per Employee` visible

---

## ✅ Phase 3: Configure Permissions

### Object-Level Permissions
- [ ] System Administrator profile configured
- [ ] Read access granted
- [ ] Create access granted
- [ ] Edit access granted
- [ ] Delete access granted
- [ ] View All access granted
- [ ] Modify All access granted
- [ ] Other user profiles configured (list: _______________)

### Field-Level Permissions
- [ ] `Related_Carbon_Footprint__c` permissions configured
- [ ] `Related_Employee_Development__c` permissions configured
- [ ] `Related_Incident_Summary__c` permissions configured
- [ ] `Related_Document_Clause__c` permissions configured
- [ ] `Source_Scope1_Emissions__c` permissions configured
- [ ] `Source_Employee_Count__c` permissions configured
- [ ] `Source_Incident_Count__c` permissions configured
- [ ] `Emissions_Per_Employee__c` permissions configured

### Permission Sets (Optional)
- [ ] `Quarterly_KPI_Viewer` created
- [ ] `Quarterly_KPI_Editor` created
- [ ] `Quarterly_KPI_Admin` created
- [ ] Permission sets assigned to users

---

## ✅ Phase 4: Create Test Data

### Quarterly Reporting Period
- [ ] Q1 2026 period created
- [ ] Period ID documented: _______________
- [ ] Start Date: 2026-01-01
- [ ] End Date: 2026-03-31

### Test NZC Records
- [ ] Carbon Footprint record created
  - [ ] Account: _______________
  - [ ] Total Scope 1 Emissions: _______________
  - [ ] Record ID: _______________
- [ ] Employee Development Summary created
  - [ ] Account: _______________
  - [ ] Employee Count: _______________
  - [ ] Record ID: _______________
- [ ] Incident Summary created
  - [ ] Account: _______________
  - [ ] Incident Count: _______________
  - [ ] Record ID: _______________
- [ ] Document Clause created
  - [ ] Clause Text: _______________
  - [ ] Record ID: _______________

### Test Quarterly KPI Summary
- [ ] Quarterly KPI Summary record created
- [ ] Quarterly Reporting Period linked: Q1 2026
- [ ] Account linked: _______________
- [ ] Related Carbon Footprint linked
- [ ] Related Employee Development linked
- [ ] Related Incident Summary linked
- [ ] Related Document Clause linked
- [ ] KPI values entered:
  - [ ] Total Scope 1 Emissions: _______________
  - [ ] Total Employee Count: _______________
  - [ ] Total Incidents: _______________
- [ ] Formula fields verified:
  - [ ] Source_Scope1_Emissions__c populated correctly
  - [ ] Source_Employee_Count__c populated correctly
  - [ ] Source_Incident_Count__c populated correctly
  - [ ] Emissions_Per_Employee__c calculated correctly

---

## ✅ Phase 5: Create Report Types

### Cross-Domain Report Type
- [ ] Report type created: "Quarterly KPI Summary with Related Records"
- [ ] Primary object: Quarterly KPI Summary
- [ ] Related objects added:
  - [ ] Carbon Footprint (via Related_Carbon_Footprint__c)
  - [ ] Employee Development Summary (via Related_Employee_Development__c)
  - [ ] Organization Incident Summary (via Related_Incident_Summary__c)
  - [ ] Document Clause (via Related_Document_Clause__c)

### Quarterly Aggregation Report
- [ ] Report created
- [ ] Filter: Q1 2026
- [ ] Group by: Account
- [ ] Columns added:
  - [ ] Total Scope 1 Emissions
  - [ ] Total Employee Count
  - [ ] Total Incidents
  - [ ] Emissions per Employee
- [ ] Summary functions configured (SUM)
- [ ] Report tested and working

### Annual Aggregation Report
- [ ] Report created
- [ ] Filter: Fiscal Year 2026
- [ ] Group by: Account, then Quarter
- [ ] Columns added (same as quarterly)
- [ ] Summary functions configured (SUM)
- [ ] Report tested and working

---

## ✅ Phase 6: Validation & Testing

### Direct Lookups Testing
- [ ] Related Carbon Footprint lookup works
- [ ] Related Employee Development lookup works
- [ ] Related Incident Summary lookup works
- [ ] Related Document Clause lookup works
- [ ] Related lists display correctly
- [ ] Navigation to related records works

### Formula Fields Testing
- [ ] Source_Scope1_Emissions__c calculates correctly
- [ ] Source_Employee_Count__c calculates correctly
- [ ] Source_Incident_Count__c calculates correctly
- [ ] Emissions_Per_Employee__c calculates correctly
- [ ] Formulas handle null values correctly
- [ ] Formulas handle zero values correctly

### Quarterly Aggregation Testing
- [ ] Multiple records created for Q1 2026
- [ ] Report groups by Account correctly
- [ ] Totals are accurate
- [ ] Cross-domain KPI calculated correctly
- [ ] Report runs without errors

### Annual Aggregation Testing
- [ ] Records created for all quarters (Q1-Q4)
- [ ] Report groups by Account and Quarter correctly
- [ ] Annual totals are accurate
- [ ] Quarterly breakdown visible
- [ ] Report runs without errors

### Edge Cases Testing
- [ ] Missing related records handled correctly
- [ ] Null values handled correctly
- [ ] Zero values handled correctly
- [ ] Multiple platforms aggregated correctly
- [ ] Multiple quarters aggregated correctly

---

## ✅ Phase 7: User Training & Documentation

### Documentation Created
- [ ] User guide created
- [ ] Admin guide created
- [ ] Architecture diagram created
- [ ] Data flow diagram created
- [ ] Implementation guide created (this document)

### User Training
- [ ] Training sessions scheduled
- [ ] Training materials prepared
- [ ] Users trained on:
  - [ ] Architecture overview
  - [ ] Direct lookups usage
  - [ ] Report creation
  - [ ] Common use cases
- [ ] User feedback collected

### Admin Training
- [ ] Admin training completed
- [ ] Troubleshooting guide reviewed
- [ ] Update procedures documented

---

## ✅ Final Verification

### Architecture Verification
- [ ] 3 custom objects confirmed
- [ ] 7 relationships confirmed
- [ ] No junction objects present
- [ ] Direct lookups working
- [ ] Formula fields working

### Functionality Verification
- [ ] Quarterly aggregations working
- [ ] Annual aggregations working
- [ ] Cross-domain reporting working
- [ ] ESG reporting supported
- [ ] All use cases validated

### Performance Verification
- [ ] Reports run efficiently
- [ ] Formula calculations performant
- [ ] No governor limit issues
- [ ] Bulk operations tested

---

## 📝 Sign-Off

### Deployment Team
- [ ] **Developer:** _______________ Date: _______
- [ ] **Admin:** _______________ Date: _______
- [ ] **QA:** _______________ Date: _______

### Business Stakeholders
- [ ] **Business Owner:** _______________ Date: _______
- [ ] **End User Representative:** _______________ Date: _______

---

## 📚 Related Documents

- [ ] `SIMPLIFIED_ARCHITECTURE_IMPLEMENTATION_GUIDE.md` reviewed
- [ ] `SIMPLIFIED_ARCHITECTURE_DEPLOYMENT.md` reviewed
- [ ] `SIMPLIFIED_SOLUTION_ARCHITECTURE.md` reviewed
- [ ] `SOLUTION_SUMMARY_ARCHITECTURE.md` reviewed

---

**Checklist Version:** 1.0  
**Last Updated:** February 2026
