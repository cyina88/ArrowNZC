# Simplified Architecture Data Flow

## 📊 Visual Data Flow Diagram

### Complete Data Flow (Mermaid)

```mermaid
flowchart TB
    subgraph "Data Import Layer"
        A[External Data Sources<br/>CSV/Excel/API] --> B[ImportRecord__c<br/>Staging Object]
        B --> C{Batch Processing<br/>NZC_ImportRecordBatch}
        C -->|Validate & Convert| D[Import Record Service<br/>Unit Conversion & Splitting]
        D --> E[Energy Use Records<br/>StnryAssetEnrgyUse<br/>VehicleAssetEnrgyUse<br/>AirTravelEnrgyUse]
    end
    
    subgraph "Quarterly Reporting Layer"
        E --> F[Record-Triggered Flows<br/>Auto-detect Quarter]
        F --> G{Quarterly Reporting Period<br/>Quarterly_Reporting_Period__c<br/>Exists?}
        G -->|No| H[Create Period<br/>Q1-Q4, Fiscal Year]
        G -->|Yes| I[Use Existing Period]
        H --> I
        I --> J[CFR Automation<br/>NZC_QuarterlyCarbonFootprintAutomation]
        J --> K[Carbon Footprint Records<br/>StnryAssetCrbnFtprnt<br/>VehicleAssetCrbnFtprnt]
    end
    
    subgraph "Cross-Domain Integration Layer"
        K --> L[Quarterly KPI Summary<br/>Quarterly_KPI_Summary__c]
        M[Employee Development Summary<br/>EmployeeDevelopmentSum] --> L
        N[Incident Summary<br/>OrgIncidentSummary] --> L
        O[Document Clause<br/>DocumentClause] --> L
        P[Account<br/>Platform/Group] --> L
    end
    
    subgraph "Formula Calculation Layer"
        L --> Q[Formula Fields<br/>Source Values]
        Q --> R[Source_Scope1_Emissions__c<br/>From Carbon Footprint]
        Q --> S[Source_Employee_Count__c<br/>From Employee Development]
        Q --> T[Source_Incident_Count__c<br/>From Incident Summary]
        R --> U[Cross-Domain KPI<br/>Emissions_Per_Employee__c]
        S --> U
    end
    
    subgraph "Reporting Layer"
        L --> V[Quarterly Aggregation Reports<br/>Group by: Account, Period]
        L --> W[Annual Aggregation Reports<br/>Group by: Account, Fiscal Year]
        U --> V
        U --> W
        V --> X[Quarterly Totals<br/>Per Platform]
        W --> Y[Annual Totals<br/>Per Platform]
    end
    
    style A fill:#e1f5ff
    style B fill:#fff4e1
    style E fill:#e8f5e9
    style K fill:#f3e5f5
    style L fill:#fff9c4
    style U fill:#ffccbc
    style X fill:#c8e6c9
    style Y fill:#c8e6c9
```

---

## 📋 Detailed Data Flow Steps

### Phase 1: Data Import

#### Step 1.1: External Data Entry

**Input:** External data sources (CSV, Excel, API)

**Process:**
1. User uploads CSV/Excel file OR
2. API call creates ImportRecord__c records

**Output:** `ImportRecord__c` records created

**Example:**
```
ImportRecord__c:
- StartDate__c: 2026-01-01
- EndDate__c: 2026-03-31
- ConsumptionValue__c: 1000
- ConsumptionUnit__c: "kWh"
```

---

#### Step 1.2: Batch Processing

**Input:** `ImportRecord__c` records

**Process:**
1. Batch job (`NZC_ImportRecordBatch`) processes records
2. Service (`NZC_ImportRecordService`) validates data
3. Unit conversion applied (kWh → MWh)
4. Record splitting for multi-month periods

**Output:** Validated and converted data ready for Energy Use creation

**Example:**
```
After Processing:
- ConsumptionValue__c: 1.0 (converted to MWh)
- Validated: Yes
- Ready for Energy Use creation: Yes
```

---

#### Step 1.3: Energy Use Record Creation

**Input:** Processed ImportRecord__c data

**Process:**
1. Service creates Energy Use records
2. Links back to ImportRecord__c (via lookup field)
3. Records created in appropriate object:
   - `StnryAssetEnrgyUse` (Stationary)
   - `VehicleAssetEnrgyUse` (Vehicle)
   - `AirTravelEnrgyUse` (Air Travel)

**Output:** Energy Use records created

**Example:**
```
StnryAssetEnrgyUse:
- ConsumptionValue: 1.0 MWh
- ConsumptionDate: 2026-01-15
- ImportRecord__c: [Link to ImportRecord__c]
```

---

### Phase 2: Quarterly Period Management

#### Step 2.1: Auto-Detect Quarter

**Input:** Energy Use records with ConsumptionDate

**Process:**
1. Record-triggered flow fires on Energy Use creation
2. Flow extracts date from ConsumptionDate
3. Flow determines quarter (Q1-Q4) and fiscal year
4. Flow checks if Quarterly_Reporting_Period__c exists

**Output:** Quarter identified, period lookup initiated

**Example:**
```
ConsumptionDate: 2026-01-15
→ Quarter: Q1
→ Fiscal Year: 2026
→ Period Key: "2026-Q1"
```

---

#### Step 2.2: Create/Use Period

**Input:** Quarter and Fiscal Year

**Process:**
1. Flow checks if Quarterly_Reporting_Period__c exists for period
2. If not exists: Create new period record
3. If exists: Use existing period record

**Output:** Quarterly_Reporting_Period__c record available

**Example:**
```
Quarterly_Reporting_Period__c:
- Fiscal_Year__c: "2026"
- Quarter__c: "Q1"
- Start_Date__c: 2026-01-01
- End_Date__c: 2026-03-31
```

---

### Phase 3: Carbon Footprint Aggregation

#### Step 3.1: CFR Automation

**Input:** Energy Use records + Quarterly_Reporting_Period__c

**Process:**
1. Invocable method (`NZC_QuarterlyCarbonFootprintAutomation`) called
2. Aggregates Energy Use records by:
   - Account (Platform)
   - Quarter (from Period)
   - Energy Type
3. Calculates emissions (using emission factors)
4. Creates/updates Carbon Footprint records

**Output:** Carbon Footprint records created/updated

**Example:**
```
StnryAssetCrbnFtprnt:
- Account: Platform A
- TotScope1EmissionsInTco2e: 100.00
- Period: Q1 2026
```

---

### Phase 4: Cross-Domain Integration

#### Step 4.1: Create Quarterly KPI Summary

**Input:** Quarterly_Reporting_Period__c + Account

**Process:**
1. User creates Quarterly_KPI_Summary__c record
2. Links to Quarterly_Reporting_Period__c (Master-Detail)
3. Links to Account (Lookup)
4. Sets Summary_Type__c (Environmental, Social, Governance, Combined)

**Output:** Quarterly_KPI_Summary__c record created

**Example:**
```
Quarterly_KPI_Summary__c:
- Quarterly_Reporting_Period__c: Q1 2026
- Account__c: Platform A
- Summary_Type__c: "Combined"
```

---

#### Step 4.2: Link NZC Records

**Input:** Quarterly_KPI_Summary__c + NZC records

**Process:**
1. User links Carbon Footprint via `Related_Carbon_Footprint__c`
2. User links Employee Development via `Related_Employee_Development__c`
3. User links Incident Summary via `Related_Incident_Summary__c`
4. User links Document Clause via `Related_Document_Clause__c`

**Output:** Direct lookups populated

**Example:**
```
Quarterly_KPI_Summary__c:
- Related_Carbon_Footprint__c: [CF Record ID]
- Related_Employee_Development__c: [EDS Record ID]
- Related_Incident_Summary__c: [OIS Record ID]
- Related_Document_Clause__c: [DC Record ID]
```

---

### Phase 5: Formula Field Calculation

#### Step 5.1: Source Value Formulas

**Input:** Linked NZC records

**Process:**
1. Formula fields automatically calculate:
   - `Source_Scope1_Emissions__c` = `Related_Carbon_Footprint__r.TotScope1EmissionsInTco2e`
   - `Source_Employee_Count__c` = `Related_Employee_Development__r.EmployeeCount`
   - `Source_Incident_Count__c` = `Related_Incident_Summary__r.IncidentCount`

**Output:** Source values populated automatically

**Example:**
```
After Linking:
- Source_Scope1_Emissions__c: 100.00 (from CF)
- Source_Employee_Count__c: 150 (from EDS)
- Source_Incident_Count__c: 2 (from OIS)
```

---

#### Step 5.2: Cross-Domain KPI Calculation

**Input:** Source values + Manual KPI values

**Process:**
1. User enters manual KPI values OR
2. Uses source values from formulas
3. Cross-domain formula calculates:
   - `Emissions_Per_Employee__c` = `Total_Scope1_Emissions_tCO2e__c / Total_Employee_Count__c`

**Output:** Cross-domain KPI calculated

**Example:**
```
After Calculation:
- Total_Scope1_Emissions_tCO2e__c: 100.00
- Total_Employee_Count__c: 150
- Emissions_Per_Employee__c: 0.67 (100/150)
```

---

### Phase 6: Reporting & Aggregation

#### Step 6.1: Quarterly Aggregation Report

**Input:** Quarterly_KPI_Summary__c records

**Process:**
1. Report filters by Quarterly_Reporting_Period__c (e.g., Q1 2026)
2. Groups by Account__c
3. Aggregates:
   - SUM(Total_Scope1_Emissions_tCO2e__c)
   - SUM(Total_Employee_Count__c)
   - SUM(Total_Incidents__c)
   - AVG(Emissions_Per_Employee__c)

**Output:** Quarterly totals per platform

**Example:**
```
Q1 2026 Report:
- Platform A: 100 tCO2e, 150 employees, 2 incidents
- Platform B: 200 tCO2e, 200 employees, 1 incident
- Total: 300 tCO2e, 350 employees, 3 incidents
```

---

#### Step 6.2: Annual Aggregation Report

**Input:** Quarterly_KPI_Summary__c records for all quarters

**Process:**
1. Report filters by Fiscal_Year__c (e.g., 2026)
2. Groups by Account__c, then Quarterly_Reporting_Period__c.Quarter__c
3. Aggregates across all quarters:
   - SUM(Total_Scope1_Emissions_tCO2e__c) for Q1-Q4
   - SUM(Total_Employee_Count__c) for Q1-Q4
   - SUM(Total_Incidents__c) for Q1-Q4

**Output:** Annual totals with quarterly breakdown

**Example:**
```
2026 Annual Report:
- Platform A:
  - Q1: 100 tCO2e
  - Q2: 120 tCO2e
  - Q3: 110 tCO2e
  - Q4: 130 tCO2e
  - Total: 460 tCO2e
```

---

## 🔄 Data Flow Summary Table

| Phase | Input | Process | Output | Automation |
|-------|-------|---------|--------|------------|
| **1. Import** | CSV/Excel/API | Batch processing, validation, conversion | Energy Use records | ✅ Automated |
| **2. Period** | Energy Use records | Auto-detect quarter, create period | Quarterly_Reporting_Period__c | ✅ Automated |
| **3. CFR** | Energy Use + Period | Aggregate, calculate emissions | Carbon Footprint records | ✅ Automated |
| **4. Link** | Period + Account + NZC records | Create KPI Summary, link records | Quarterly_KPI_Summary__c | ⚠️ Manual |
| **5. Formula** | Linked records | Calculate source values, cross-domain KPIs | Formula fields populated | ✅ Automated |
| **6. Report** | KPI Summary records | Group, aggregate, calculate totals | Quarterly/Annual reports | ⚠️ Manual (report creation) |

**Legend:**
- ✅ Automated: Fully automated via flows/batch jobs
- ⚠️ Manual: Requires user action

---

## 📊 Data Flow Visualization (Text-Based)

```
┌─────────────────────────────────────────────────────────────────┐
│                    DATA FLOW DIAGRAM                            │
└─────────────────────────────────────────────────────────────────┘

[External Data Sources]
         │
         │ CSV/Excel/API
         ▼
┌─────────────────────┐
│  ImportRecord__c    │  ← Staging
│  (Bulk Import)     │
└─────────────────────┘
         │
         │ Batch Processing
         │ (Validation, Conversion, Splitting)
         ▼
┌─────────────────────┐
│  Energy Use Records │  ← Created Automatically
│  (Stationary,       │
│   Vehicle, Air)     │
└─────────────────────┘
         │
         │ Record-Triggered Flow
         │ (Auto-detect Quarter)
         ▼
┌─────────────────────┐
│ Quarterly Reporting │  ← Created Automatically
│ Period              │
│ (Q1-Q4, Fiscal Yr) │
└─────────────────────┘
         │
         │ CFR Automation
         │ (Aggregate, Calculate Emissions)
         ▼
┌─────────────────────┐
│ Carbon Footprint    │  ← Created Automatically
│ Records             │
│ (StnryAssetCrbn...) │
└─────────────────────┘
         │
         │ User Action: Link Records
         ▼
┌─────────────────────────────────────────────────────────────┐
│         Quarterly_KPI_Summary__c                            │
│                                                              │
│  Direct Lookups:                                            │
│  ├── Related_Carbon_Footprint__c ──┐                       │
│  ├── Related_Employee_Development__c ──┤                   │
│  ├── Related_Incident_Summary__c ──────┤                   │
│  └── Related_Document_Clause__c ───────┤                   │
│                                          │                   │
│  Formula Fields (Auto-calculate):        │                   │
│  ├── Source_Scope1_Emissions__c ────────┤                   │
│  ├── Source_Employee_Count__c ───────────┤                   │
│  ├── Source_Incident_Count__c ──────────┤                   │
│  └── Emissions_Per_Employee__c ────────┘                   │
└─────────────────────────────────────────────────────────────┘
         │
         │ Report Aggregation
         │ (Group by Account, Period)
         ▼
┌─────────────────────┐
│  Quarterly Reports │  ← User Creates Reports
│  (Q1-Q4 Totals)     │
└─────────────────────┘
         │
         │ Annual Aggregation
         │ (Group by Fiscal Year)
         ▼
┌─────────────────────┐
│  Annual Reports     │  ← User Creates Reports
│  (Year Totals)      │
└─────────────────────┘
```

---

## 🎯 Key Data Flow Characteristics

### Automated Steps
1. ✅ **Import Processing:** Batch job handles validation and conversion
2. ✅ **Period Detection:** Flow auto-detects quarter from dates
3. ✅ **CFR Creation:** Automation aggregates and creates Carbon Footprint records
4. ✅ **Formula Calculation:** Formulas automatically pull values from linked records

### Manual Steps
1. ⚠️ **Data Import:** User uploads CSV/Excel or calls API
2. ⚠️ **KPI Summary Creation:** User creates Quarterly_KPI_Summary__c record
3. ⚠️ **Record Linking:** User links NZC records to KPI Summary
4. ⚠️ **Report Creation:** User creates and runs reports

### Data Synchronization
- **Real-time:** Formula fields update immediately when linked records change
- **Batch:** Energy Use records processed in batches
- **On-demand:** Reports run when requested

---

**Document Version:** 1.0  
**Last Updated:** February 2026
