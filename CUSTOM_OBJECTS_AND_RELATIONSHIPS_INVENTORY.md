# Custom Objects and Relationships Inventory

## Current Solution: Option 5 (Import Management) + Option 8B (Quarterly CFR Automation) + Simplified Cross-Domain Integration

**Date:** February 2026  
**Architecture:** Simplified (3 Objects, 7 Relationships)  
**Purpose:** Complete inventory of custom objects and relationships in the deployed solution

---

## 📊 Custom Objects Summary

### Total Custom Objects: **3** (Simplified Architecture)

| # | Custom Object | Purpose | Type |
|---|---------------|---------|------|
| 1 | `ImportRecord__c` | Staging object for bulk data import | Staging Object |
| 2 | `Quarterly_Reporting_Period__c` | Define quarterly periods (Q1-Q4) | Foundation Object |
| 3 | `Quarterly_KPI_Summary__c` | Account-level quarterly KPI aggregation | Summary Object |

**Breakdown:**
- **Foundation Objects:** 2 (ImportRecord__c, Quarterly_Reporting_Period__c)
- **Summary Objects:** 1 (Quarterly_KPI_Summary__c)
- **Junction Objects:** 0 (Removed - using direct lookups instead)

**Note:** Junction objects (Environmental_Social_Link__c, Quarterly_KPI_Qualitative__c, Materiality_Impact_Link__c) have been removed. Cross-domain integration is achieved via direct lookup fields on Quarterly_KPI_Summary__c.

---

## 🔗 Relationships Summary

### Total Relationships: **7** (Simplified Architecture)

**Breakdown:**
- **Master-Detail Relationships:** 1
- **Lookup Relationships:** 6
- **To Custom Objects:** 1
- **To Standard Objects:** 6

---

## 📋 Detailed Relationship Inventory

### 1. ImportRecord__c (Staging Object)

**Relationships:** 0 (Staging object, no relationships defined)

**Note:** Energy Use objects (StnryAssetEnrgyUse, VehicleAssetEnrgyUse, etc.) have a **lookup field** `ImportRecord__c` pointing back to ImportRecord__c, but this is a field on standard objects, not a relationship on the custom object itself.

---

### 2. Quarterly_Reporting_Period__c (Foundation Object)

**Relationships:** 1 (as parent)

**Master-Detail (Parent):**
1. ✅ `Quarterly_KPI_Summary__c` → `Quarterly_Reporting_Period__c` (Master-Detail)
   - Relationship Name: `KPI_Summaries`
   - Child Object: Quarterly_KPI_Summary__c

---

### 3. Quarterly_KPI_Summary__c (Summary Object)

**Relationships:** 6 (1 Master-Detail, 5 Lookups)

**Master-Detail (Child):**
1. ✅ `Quarterly_KPI_Summary__c` → `Quarterly_Reporting_Period__c` (Master-Detail)
   - Relationship Name: `KPI_Summaries`
   - Parent Object: Quarterly_Reporting_Period__c

**Lookups:**
1. ✅ `Account__c` → `Account` (Lookup)
   - Relationship Name: `Quarterly_KPI_Summaries`
   - Purpose: Links to Platform/Group Account

2. ✅ `Related_Carbon_Footprint__c` → `StnryAssetCrbnFtprnt` (Lookup)
   - Relationship Name: `Quarterly_KPI_Summaries`
   - Purpose: Link to primary Carbon Footprint (Environmental domain)

3. ✅ `Related_Employee_Development__c` → `EmployeeDevelopmentSum` (Lookup)
   - Relationship Name: `Quarterly_KPI_Summaries`
   - Purpose: Link to primary Employee Development Summary (Social domain)

4. ✅ `Related_Incident_Summary__c` → `OrgIncidentSummary` (Lookup)
   - Relationship Name: `Quarterly_KPI_Summaries`
   - Purpose: Link to primary Incident Summary (Governance domain)

5. ✅ `Related_Document_Clause__c` → `DocumentClause` (Lookup)
   - Relationship Name: `Quarterly_KPI_Summaries`
   - Purpose: Link to DocumentClause for qualitative responses

---

**Note:** Junction objects (Environmental_Social_Link__c, Quarterly_KPI_Qualitative__c, Materiality_Impact_Link__c) have been removed in the simplified architecture. Cross-domain integration is achieved via direct lookup fields on Quarterly_KPI_Summary__c.

---

## 📊 Relationship Matrix

### Custom Object to Custom Object Relationships

| From Object | To Object | Type | Count |
|-------------|-----------|------|-------|
| Quarterly_KPI_Summary__c | Quarterly_Reporting_Period__c | Master-Detail | 1 |

**Total Custom-to-Custom:** 1 relationship

---

### Custom Object to Standard Object Relationships

| From Object | To Object | Type | Count |
|-------------|-----------|------|-------|
| Quarterly_KPI_Summary__c | Account | Lookup | 1 |
| Quarterly_KPI_Summary__c | StnryAssetCrbnFtprnt | Lookup | 1 |
| Quarterly_KPI_Summary__c | EmployeeDevelopmentSum | Lookup | 1 |
| Quarterly_KPI_Summary__c | OrgIncidentSummary | Lookup | 1 |
| Quarterly_KPI_Summary__c | DocumentClause | Lookup | 1 |

**Total Custom-to-Standard:** 5 relationships

---

## 🎯 Relationship Summary by Object

### Quarterly_Reporting_Period__c (Parent Object)

**As Parent (Master-Detail):**
- ✅ Quarterly_KPI_Summary__c (multiple children per period)

**Total Relationships:** 1 (as parent)

---

### Quarterly_KPI_Summary__c (Child Object)

**As Child (Master-Detail):**
- ✅ Quarterly_Reporting_Period__c (parent)

**Lookups:**
- ✅ Account (Platform/Group)
- ✅ StnryAssetCrbnFtprnt (Carbon Footprint - Environmental)
- ✅ EmployeeDevelopmentSum (Employee Development - Social)
- ✅ OrgIncidentSummary (Incident Summary - Governance)
- ✅ DocumentClause (Qualitative Responses - Governance)

**Referenced By (Lookup):**
- ✅ Environmental_Social_Link__c (multiple references)
- ✅ Materiality_Impact_Link__c (multiple references)

**Total Relationships:** 4 (1 child, 1 lookup, 2 referenced by)

---

### Environmental_Social_Link__c (Junction Object)

**Lookups:**
- ✅ StnryAssetCrbnFtprnt (Carbon Footprint)
- ✅ AnnualEmssnInventory (Emissions Inventory)
- ✅ EmployeeDevelopmentSum (Employee Data)
- ✅ OrgIncidentSummary (Incident Data)
- ✅ Quarterly_Reporting_Period__c (Period)
- ✅ Quarterly_KPI_Summary__c (KPI Summary)

**Total Relationships:** 6 (all lookups)

---

### Quarterly_KPI_Qualitative__c (Junction Object)

**As Child (Master-Detail):**
- ✅ Quarterly_Reporting_Period__c (parent)

**Lookups:**
- ✅ DocumentClause (qualitative response)
- ✅ KPI_Definition__c (optional)
- ✅ Account (Platform)
- ✅ User (Submitted_By__c)
- ✅ User (Last_Modified_By_User__c)
- ✅ User (Reviewer__c)

**Total Relationships:** 7 (1 child, 6 lookups)

---

### Materiality_Impact_Link__c (Junction Object)

**Lookups:**
- ✅ MaterialityTopic (required)
- ✅ StnryAssetCrbnFtprnt (Carbon Footprint)
- ✅ AnnualEmssnInventory (Emissions Inventory)
- ✅ EmployeeDevelopmentSum (Employee Data)
- ✅ OrgIncidentSummary (Incident Data)
- ✅ Quarterly_KPI_Summary__c (KPI Summary)

**Total Relationships:** 6 (all lookups)

---

### ImportRecord__c (Staging Object)

**Relationships:** 0 (no relationships defined on object)

**Note:** Standard Energy Use objects have `ImportRecord__c` lookup field pointing back to this object, but this is a field on standard objects, not a relationship on ImportRecord__c itself.

---

## 📈 Relationship Statistics

### By Relationship Type

| Type | Count | Percentage |
|------|-------|------------|
| **Master-Detail** | 2 | 8% |
| **Lookup** | 23 | 92% |
| **Total** | **25** | **100%** |

### By Object Type

| Object Type | Relationships |
|-------------|---------------|
| **Custom-to-Custom** | 6 |
| **Custom-to-Standard** | 19 |
| **Total** | **25** |

### By Object

| Custom Object | Relationships |
|---------------|---------------|
| Quarterly_Reporting_Period__c | 3 |
| Quarterly_KPI_Summary__c | 4 |
| Environmental_Social_Link__c | 6 |
| Quarterly_KPI_Qualitative__c | 7 |
| Materiality_Impact_Link__c | 6 |
| ImportRecord__c | 0 |
| **Total** | **26** (includes reverse references) |

---

## 🎯 Key Insights

### Relationship Patterns

1. **Quarterly_Reporting_Period__c is the Central Hub**
   - 1 Master-Detail relationship (parent)
   - Acts as common anchor for all quarterly data

2. **Quarterly_KPI_Summary__c Uses Direct Lookups**
   - 1 Master-Detail (child of period)
   - 5 Lookups (Account + 4 NZC objects)
   - Enables cross-domain integration without junction objects

4. **ImportRecord__c is Isolated**
   - No relationships defined on the object itself
   - Standard objects reference it (via ImportRecord__c lookup field)

---

## 📊 Comparison to Other Solutions

### Current Solution (Simplified Architecture)

| Metric | Count |
|--------|-------|
| **Custom Objects** | 3 |
| **Total Relationships** | 7 |
| **Master-Detail** | 1 |
| **Lookups** | 6 |
| **Junction Objects** | 0 |

### v3.0 Minimal (Base)

| Metric | Count |
|--------|-------|
| **Custom Objects** | 2 |
| **Total Relationships** | 2 |
| **Master-Detail** | 1 |
| **Lookups** | 1 |

**Difference:** Simplified solution adds 1 object (ImportRecord__c) and 5 relationships for cross-domain integration and import management.

### Previous Solution (With Junction Objects)

| Metric | Count |
|--------|-------|
| **Custom Objects** | 6 |
| **Total Relationships** | 25 |
| **Master-Detail** | 2 |
| **Lookups** | 23 |
| **Junction Objects** | 3 |

**Reduction:** Simplified architecture reduces objects by 50% (6 → 3) and relationships by 72% (25 → 7).

---

## ✅ Summary

### Custom Objects: **3**

1. ImportRecord__c (Staging)
2. Quarterly_Reporting_Period__c (Foundation)
3. Quarterly_KPI_Summary__c (Summary)

### Relationships: **7**

- **Master-Detail:** 1
- **Lookups:** 6
- **Custom-to-Custom:** 1
- **Custom-to-Standard:** 5

### Key Relationships:

- **Quarterly_Reporting_Period__c** → Central hub (1 relationship as parent)
- **Quarterly_KPI_Summary__c** → Cross-domain integration via direct lookups (6 relationships)
  - Account (Platform)
  - StnryAssetCrbnFtprnt (Environmental)
  - EmployeeDevelopmentSum (Social)
  - OrgIncidentSummary (Governance)
  - DocumentClause (Qualitative)

---

**Document Version:** 1.0  
**Date:** February 2026
