# Simplified Architecture Data Model

## 📊 Visual Data Model Diagram

### Entity Relationship Diagram

```mermaid
erDiagram
    %% Custom Objects
    ImportRecord__c {
        string Name "AutoNumber"
        date StartDate__c
        date EndDate__c
        decimal ConsumptionValue__c
        string ConsumptionUnit__c
    }
    
    Quarterly_Reporting_Period__c {
        string Name "AutoNumber"
        string Fiscal_Year__c
        string Quarter__c "Q1-Q4"
        date Start_Date__c
        date End_Date__c
    }
    
    Quarterly_KPI_Summary__c {
        string Name "AutoNumber"
        string Summary_Type__c "Picklist"
        decimal Total_Scope1_Emissions_tCO2e__c
        decimal Total_Employee_Count__c
        decimal Total_Incidents__c
        decimal Source_Scope1_Emissions__c "Formula"
        decimal Source_Employee_Count__c "Formula"
        decimal Source_Incident_Count__c "Formula"
        decimal Emissions_Per_Employee__c "Formula"
    }
    
    %% Standard NZC Objects
    StnryAssetCrbnFtprnt {
        string Name
        decimal TotScope1EmissionsInTco2e
        decimal TotScope2EmissionsInTco2e
        decimal TotScope3EmissionsInTco2e
    }
    
    EmployeeDevelopmentSum {
        string Name
        decimal EmployeeCount
        decimal TrainingHours
    }
    
    OrgIncidentSummary {
        string Name
        decimal IncidentCount
        string IncidentType
    }
    
    DocumentClause {
        string Name
        text ClauseText
        string Status
    }
    
    Account {
        string Name
        string Type
    }
    
    %% Relationships
    Quarterly_Reporting_Period__c ||--o{ Quarterly_KPI_Summary__c : "has"
    Quarterly_KPI_Summary__c }o--|| Account : "belongs to"
    Quarterly_KPI_Summary__c }o--o| StnryAssetCrbnFtprnt : "links to"
    Quarterly_KPI_Summary__c }o--o| EmployeeDevelopmentSum : "links to"
    Quarterly_KPI_Summary__c }o--o| OrgIncidentSummary : "links to"
    Quarterly_KPI_Summary__c }o--o| DocumentClause : "links to"
```

---

## 📋 Data Model Summary

### Custom Objects: **3**

#### 1. ImportRecord__c (Staging Object)

**Purpose:** Temporary storage for bulk data import

**Key Fields:**
- `Name` (AutoNumber) - Unique identifier
- `StartDate__c` (Date) - Consumption start date
- `EndDate__c` (Date) - Consumption end date
- `ConsumptionValue__c` (Number) - Consumption amount
- `ConsumptionUnit__c` (Text) - Unit of measurement

**Relationships:** 0 (isolated staging object)

**Lifecycle:**
1. Created via import (manual or API)
2. Processed by batch job
3. Converted to Energy Use records
4. Can be archived/deleted after processing

---

#### 2. Quarterly_Reporting_Period__c (Foundation Object)

**Purpose:** Define quarterly periods for reporting

**Key Fields:**
- `Name` (AutoNumber) - Unique identifier
- `Fiscal_Year__c` (Text) - Fiscal year (e.g., "2026")
- `Quarter__c` (Picklist) - Quarter (Q1, Q2, Q3, Q4)
- `Start_Date__c` (Date) - Period start date
- `End_Date__c` (Date) - Period end date

**Relationships:** 1 (as parent)
- Master-Detail: `Quarterly_KPI_Summary__c` (child)

**Use Cases:**
- Define reporting periods
- Group quarterly data
- Enable annual aggregations

---

#### 3. Quarterly_KPI_Summary__c (Summary Object)

**Purpose:** Account-level quarterly KPI aggregation

**Key Fields:**

**Core Fields:**
- `Name` (AutoNumber) - Unique identifier
- `Quarterly_Reporting_Period__c` (Master-Detail) - Links to period
- `Account__c` (Lookup) - Links to Platform/Group Account
- `Summary_Type__c` (Picklist) - Environmental, Social, Governance, Combined

**Direct Lookup Fields (Cross-Domain Integration):**
- `Related_Carbon_Footprint__c` (Lookup) → StnryAssetCrbnFtprnt
- `Related_Employee_Development__c` (Lookup) → EmployeeDevelopmentSum
- `Related_Incident_Summary__c` (Lookup) → OrgIncidentSummary
- `Related_Document_Clause__c` (Lookup) → DocumentClause

**KPI Fields (Manual Entry):**
- `Total_Scope1_Emissions_tCO2e__c` (Number) - Environmental KPI
- `Total_Scope2_Emissions_tCO2e__c` (Number) - Environmental KPI
- `Total_Scope3_Emissions_tCO2e__c` (Number) - Environmental KPI
- `Total_Employee_Count__c` (Number) - Social KPI
- `Total_Incidents__c` (Number) - Governance KPI

**Formula Fields (Source Values):**
- `Source_Scope1_Emissions__c` (Formula) = `Related_Carbon_Footprint__r.TotScope1EmissionsInTco2e`
- `Source_Employee_Count__c` (Formula) = `Related_Employee_Development__r.EmployeeCount`
- `Source_Incident_Count__c` (Formula) = `Related_Incident_Summary__r.IncidentCount`

**Cross-Domain Formula Fields:**
- `Emissions_Per_Employee__c` (Formula) = `Total_Scope1_Emissions_tCO2e__c / Total_Employee_Count__c`

**Relationships:** 6 total
- 1 Master-Detail (child of Quarterly_Reporting_Period__c)
- 5 Lookups (Account + 4 NZC objects)

---

## 🔗 Relationship Details

### Master-Detail Relationships: **1**

#### Quarterly_Reporting_Period__c → Quarterly_KPI_Summary__c

**Type:** Master-Detail  
**Cardinality:** One-to-Many  
**Parent:** Quarterly_Reporting_Period__c  
**Child:** Quarterly_KPI_Summary__c  
**Relationship Name:** `KPI_Summaries`

**Behavior:**
- Child records cascade delete with parent
- Sharing inherited from parent
- Required relationship (child cannot exist without parent)

**Use Case:** Group all KPI summaries by quarterly period

---

### Lookup Relationships: **6**

#### 1. Quarterly_KPI_Summary__c → Account

**Type:** Lookup  
**Cardinality:** Many-to-One  
**Field:** `Account__c`  
**Relationship Name:** `Quarterly_KPI_Summaries`

**Purpose:** Link to Platform/Group Account  
**Required:** No  
**Use Case:** Identify which platform/group the KPI summary belongs to

---

#### 2. Quarterly_KPI_Summary__c → StnryAssetCrbnFtprnt

**Type:** Lookup  
**Cardinality:** Many-to-One  
**Field:** `Related_Carbon_Footprint__c`  
**Relationship Name:** `Quarterly_KPI_Summaries`

**Purpose:** Link to primary Carbon Footprint (Environmental domain)  
**Required:** No  
**Use Case:** Pull environmental data via formula fields

---

#### 3. Quarterly_KPI_Summary__c → EmployeeDevelopmentSum

**Type:** Lookup  
**Cardinality:** Many-to-One  
**Field:** `Related_Employee_Development__c`  
**Relationship Name:** `Quarterly_KPI_Summaries`

**Purpose:** Link to primary Employee Development Summary (Social domain)  
**Required:** No  
**Use Case:** Pull social data via formula fields

---

#### 4. Quarterly_KPI_Summary__c → OrgIncidentSummary

**Type:** Lookup  
**Cardinality:** Many-to-One  
**Field:** `Related_Incident_Summary__c`  
**Relationship Name:** `Quarterly_KPI_Summaries`

**Purpose:** Link to primary Incident Summary (Governance domain)  
**Required:** No  
**Use Case:** Pull governance data via formula fields

---

#### 5. Quarterly_KPI_Summary__c → DocumentClause

**Type:** Lookup  
**Cardinality:** Many-to-One  
**Field:** `Related_Document_Clause__c`  
**Relationship Name:** `Quarterly_KPI_Summaries`

**Purpose:** Link to DocumentClause for qualitative responses (Governance domain)  
**Required:** No  
**Use Case:** Link narrative explanations to quarterly summaries

---

## 📊 Data Model Visualization (Text-Based)

```
┌─────────────────────────────────────────────────────────────────┐
│                    SIMPLIFIED ARCHITECTURE                      │
│                      DATA MODEL (3 Objects)                     │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────┐
│   ImportRecord__c       │  (Staging Object)
│                         │
│  • Name (AutoNumber)    │
│  • StartDate__c         │
│  • EndDate__c           │
│  • ConsumptionValue__c  │
│  • ConsumptionUnit__c   │
└─────────────────────────┘
         │
         │ (Processed by Batch)
         ▼
    [Energy Use Records]
         │
         │ (Auto-aggregated)
         ▼
┌─────────────────────────────────────────────────────────────┐
│         Quarterly_Reporting_Period__c                        │
│                    (Foundation)                             │
│                                                              │
│  • Name (AutoNumber)                                         │
│  • Fiscal_Year__c                                           │
│  • Quarter__c (Q1-Q4)                                       │
│  • Start_Date__c                                            │
│  • End_Date__c                                              │
└─────────────────────────────────────────────────────────────┘
         │
         │ Master-Detail (1:Many)
         │
         ▼
┌─────────────────────────────────────────────────────────────┐
│         Quarterly_KPI_Summary__c                            │
│                    (Summary)                                 │
│                                                              │
│  Core Fields:                                                │
│  • Name (AutoNumber)                                         │
│  • Quarterly_Reporting_Period__c (MD) ──┐                    │
│  • Account__c (Lookup) ─────────────────┤                    │
│                                         │                    │
│  Direct Lookups (Cross-Domain):         │                    │
│  • Related_Carbon_Footprint__c ─────────┤                    │
│  • Related_Employee_Development__c ────┤                    │
│  • Related_Incident_Summary__c ────────┤                    │
│  • Related_Document_Clause__c ─────────┤                    │
│                                         │                    │
│  KPI Fields:                            │                    │
│  • Total_Scope1_Emissions_tCO2e__c     │                    │
│  • Total_Employee_Count__c             │                    │
│  • Total_Incidents__c                  │                    │
│                                         │                    │
│  Formula Fields:                        │                    │
│  • Source_Scope1_Emissions__c           │                    │
│  • Source_Employee_Count__c            │                    │
│  • Source_Incident_Count__c            │                    │
│  • Emissions_Per_Employee__c            │                    │
└─────────────────────────────────────────────────────────────┘
         │         │         │         │         │
         │         │         │         │         │
         │         │         │         │         │ Lookups
         │         │         │         │         │ (Many-to-One)
         ▼         ▼         ▼         ▼         ▼
    ┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐ ┌────────┐
    │Account │ │  CF    │ │  EDS   │ │  OIS   │ │  DC    │
    │        │ │        │ │        │ │        │ │        │
    │(Std)   │ │(NZC)   │ │(NZC)   │ │(NZC)   │ │(NZC)   │
    └────────┘ └────────┘ └────────┘ └────────┘ └────────┘
     Platform   Carbon     Employee   Incident   Document
                Footprint  Dev        Summary    Clause
```

**Legend:**
- CF = StnryAssetCrbnFtprnt (Carbon Footprint)
- EDS = EmployeeDevelopmentSum (Employee Development Summary)
- OIS = OrgIncidentSummary (Organization Incident Summary)
- DC = DocumentClause (Document Clause)
- MD = Master-Detail
- Std = Standard Object
- NZC = Net Zero Cloud Object

---

## 🎯 Key Design Principles

### 1. Simplified Relationships

**Before:** 25 relationships across 6 objects  
**After:** 7 relationships across 3 objects  
**Reduction:** 72% fewer relationships

### 2. Direct Lookups

**Strategy:** Replace junction objects with direct lookups  
**Benefit:** Simpler data model, easier to understand  
**Trade-off:** One-to-one relationships only (no many-to-many)

### 3. Formula Fields

**Strategy:** Pull source values from linked records  
**Benefit:** Automatic data synchronization  
**Use Case:** Cross-domain KPI calculations

### 4. Report-Based Aggregations

**Strategy:** Use reports for multi-record aggregations  
**Benefit:** Flexible, no complex formulas  
**Use Case:** Quarterly/annual totals across platforms

---

## 📈 Data Flow Summary

1. **Import:** Data imported into `ImportRecord__c`
2. **Process:** Batch job converts to Energy Use records
3. **Aggregate:** Flows create Carbon Footprint records
4. **Link:** Users link Carbon Footprint to `Quarterly_KPI_Summary__c`
5. **Calculate:** Formula fields pull values from linked records
6. **Report:** Reports aggregate across periods and platforms

---

**Document Version:** 1.0  
**Last Updated:** February 2026
