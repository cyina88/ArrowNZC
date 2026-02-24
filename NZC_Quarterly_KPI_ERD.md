# Net Zero Cloud Quarterly KPI Architecture - Entity Relationship Diagram

```mermaid
erDiagram
    %% Core NZC Objects
    Account ||--o{ StnryAssetCrbnFtprnt : "owns"
    Account ||--o{ AnnualEmssnInventory : "owns"
    Account ||--o{ EmployeeDevelopmentSum : "tracks"
    Account ||--o{ OrgIncidentSummary : "records"
    Account ||--o{ DisclsReportingPeriod : "has"
    
    %% Environmental Relationships
    StnryAssetCrbnFtprnt ||--o{ StnryAssetEnvrSrc : "sources from"
    StnryAssetCrbnFtprnt }o--|| BldgEnrgyIntensity : "uses intensity data"
    StnryAssetCrbnFtprnt }o--|| StnryAssetCrbnFtprnt : "prior year"
    
    %% Social/Governance Links
    DisclsReportingPeriod ||--o{ EmployeeDevelopmentSum : "period"
    DisclsReportingPeriod ||--o{ OrgIncidentSummary : "period"
    
    %% Emissions Allocations
    Account ||--o{ EmissionsAllocation : "allocated from"
    Account ||--o{ EmissionsAllocation : "allocated to"
    
    %% Disclosure Framework
    MaterialityTopic ||--o{ MaterialityTopicDocClauseSet : "disclosed via"
    MaterialityTopicDocClauseSet }o--|| DocumentClauseSet : "uses clauses"
    MaterialityTopic }o--|| MaterialityTopic : "parent topic"
    
    %% CUSTOM OBJECTS - OPTION 2
    
    %% Quarterly Framework
    Quarterly_Reporting_Period ||--o{ Quarterly_KPI_Summary : "aggregates"
    Quarterly_Reporting_Period }o--|| Quarterly_Reporting_Period : "previous period"
    Quarterly_Reporting_Period }o--|| DisclsReportingPeriod : "annual rollup"
    Account ||--o{ Quarterly_Reporting_Period : "tracks"
    
    %% Junction Objects
    Environmental_Social_Link }o--|| StnryAssetCrbnFtprnt : "links"
    Environmental_Social_Link }o--|| AnnualEmssnInventory : "links"
    Environmental_Social_Link }o--|| EmployeeDevelopmentSum : "links"
    Environmental_Social_Link }o--|| OrgIncidentSummary : "links"
    Environmental_Social_Link }o--|| Quarterly_Reporting_Period : "in period"
    Environmental_Social_Link }o--|| Quarterly_KPI_Summary : "contributes to"
    
    Materiality_Impact_Link }o--|| MaterialityTopic : "tracks"
    Materiality_Impact_Link }o--|| StnryAssetCrbnFtprnt : "impacts"
    Materiality_Impact_Link }o--|| AnnualEmssnInventory : "impacts"
    Materiality_Impact_Link }o--|| EmployeeDevelopmentSum : "impacts"
    Materiality_Impact_Link }o--|| OrgIncidentSummary : "impacts"
    Materiality_Impact_Link }o--|| Quarterly_KPI_Summary : "reports to"
    
    %% KPI Definitions
    KPI_Definition ||--o{ Materiality_Impact_Link : "measured by"
    KPI_Definition }o--|| MaterialityTopic : "relates to"
    KPI_Definition ||--o{ Sustainability_Target : "has targets"
    
    %% Quarterly KPI Connections
    Quarterly_KPI_Summary ||--o{ Environmental_Social_Link : "sourced from"
    Quarterly_KPI_Summary ||--o{ Materiality_Impact_Link : "tracked by"
    
    %% Object Attributes
    
    StnryAssetCrbnFtprnt {
        double TotScope1EmissionsInTco2e
        double TotScope2LocBasedEmissions
        double TotScope2MktBasedEmissions
        double TotalScp3DnstrmEmissions
        double TotalScp3UpstrmEmissions
        double TotEnergyConsumptionInKwh
        percent TotalRenewableEnergyPct
        date ReportingDate
        picklist ReportingYear
        picklist FootprintStage
    }
    
    AnnualEmssnInventory {
        double TotalScope1Emissions
        double TotalScope2Emissions
        double TotalScope3Emissions
        double TotalEmissions
        double AllocScope1EmissionsInTco2e
        double AllocScope2EmssnInTco2e
        double AllocScope3EmssnInTco2e
        double FinalEmssnInTco2e
        picklist Year
        boolean IsRecordLocked
    }
    
    EmployeeDevelopmentSum {
        double EmployeeCount
        double AverageTrainingTime
        percent EmployeePercentage
        picklist Gender
        picklist EmployeeType
        picklist ManagementLevel
        picklist BusinessFunction
        boolean IsBusinessFunctionAtRisk
    }
    
    OrgIncidentSummary {
        double IncidentCount
        picklist IncidentType
        picklist HazardType
        boolean IsWorkRelated
        currency FineAmount
        currency MonetaryLoss
        double HoursWorked
        int LostHours
        picklist Category
    }
    
    EmissionsAllocation {
        picklist AllocatedFromScope
        picklist AllocatedToScope
        picklist AllocatedFromGhgCategory
        picklist AllocatedToGhgCategory
        percent Percentage
    }
    
    MaterialityTopic {
        picklist Category
        boolean IsMaterial
        int SortOrder
        textarea Description
    }
    
    DisclsReportingPeriod {
        string Identifier
        date StartDate
        date EndDate
        textarea Description
    }
    
    Quarterly_Reporting_Period {
        picklist Quarter
        number Fiscal_Year
        number Calendar_Year
        date Start_Date
        date End_Date
        picklist Period_Status
        string Period_Key
        number Days_In_Period
        checkbox Is_Current_Period
    }
    
    Quarterly_KPI_Summary {
        picklist Summary_Type
        number Total_Scope1_Emissions_tCO2e
        number Total_Scope2_Emissions_tCO2e
        number Total_Scope3_Emissions_tCO2e
        number Total_Energy_Consumption_kWh
        percent Renewable_Energy_Percentage
        number Total_Employee_Count
        number Average_Training_Hours
        number Total_Incidents
        number Work_Related_Incidents
        currency Total_Fines_Amount
        formula Emissions_Per_Employee
        formula Incident_Rate_Per_Million_kWh
        formula QoQ_Emissions_Variance_Percent
        formula YoY_Emissions_Variance_Percent
    }
    
    Environmental_Social_Link {
        picklist Link_Type
        picklist Relationship_Strength
        percent Allocation_Percentage
        textarea Notes
    }
    
    Materiality_Impact_Link {
        picklist Impact_Level
        checkbox Disclosure_Required
        number Target_Value
        number Actual_Value
        formula Variance_Percent
        picklist Status
        textarea Notes
    }
    
    KPI_Definition {
        string KPI_Code
        picklist Category
        picklist Sub_Category
        textarea Calculation_Formula
        string Unit_of_Measure
        picklist Target_Direction
        textarea Data_Sources
        picklist Reporting_Frequency
        checkbox Is_Material
        textarea Related_Disclosure_Standards
        checkbox Active
    }
    
    Sustainability_Target {
        number Target_Year
        picklist Target_Quarter
        number Target_Value
        number Baseline_Value
        picklist Target_Type
        formula Status
    }
```

## Data Flow Diagram

```mermaid
flowchart TB
    %% Data Sources
    subgraph Sources["Data Sources"]
        CF[Stationary Asset<br/>Carbon Footprint]
        AEI[Annual Emissions<br/>Inventory]
        EDS[Employee Development<br/>Summary]
        OIS[Org Incident<br/>Summary]
        MT[Materiality<br/>Topic]
    end
    
    %% Quarterly Framework
    subgraph QuarterlyFramework["Quarterly Reporting Framework"]
        QRP[Quarterly Reporting<br/>Period]
        ESL[Environmental Social<br/>Link Junction]
        MIL[Materiality Impact<br/>Link Junction]
    end
    
    %% Aggregation Layer
    subgraph Aggregation["KPI Aggregation Layer"]
        QKPI[Quarterly KPI<br/>Summary]
        CALC[KPI Calculation<br/>Engine Flows]
    end
    
    %% Reporting Layer
    subgraph Reporting["Reporting & Analytics"]
        ENV_DASH[Environmental<br/>Dashboard]
        SOC_DASH[Social &<br/>Governance Dashboard]
        EXEC_DASH[Executive<br/>ESG Dashboard]
        MAT_DASH[Materiality<br/>Performance Dashboard]
    end
    
    %% Data Flows
    CF -->|Time-based<br/>Aggregation| ESL
    AEI -->|Allocation<br/>Mapping| ESL
    EDS -->|Period<br/>Assignment| ESL
    OIS -->|Period<br/>Assignment| ESL
    
    MT -->|Performance<br/>Tracking| MIL
    
    QRP -->|Defines<br/>Time Period| ESL
    QRP -->|Defines<br/>Time Period| MIL
    
    ESL -->|Aggregates<br/>Metrics| CALC
    MIL -->|Tracks<br/>Targets| CALC
    
    CALC -->|Calculates<br/>KPIs| QKPI
    
    QKPI -->|Filters by<br/>Type| ENV_DASH
    QKPI -->|Filters by<br/>Type| SOC_DASH
    QKPI -->|Consolidated<br/>View| EXEC_DASH
    
    MIL -->|Material<br/>Topics| MAT_DASH
    QKPI -->|Performance<br/>Data| MAT_DASH
    
    %% Styling
    classDef sourceStyle fill:#e1f5fe,stroke:#01579b,stroke-width:2px
    classDef frameworkStyle fill:#f3e5f5,stroke:#4a148c,stroke-width:2px
    classDef aggregationStyle fill:#fff3e0,stroke:#e65100,stroke-width:2px
    classDef reportingStyle fill:#e8f5e9,stroke:#1b5e20,stroke-width:2px
    
    class CF,AEI,EDS,OIS,MT sourceStyle
    class QRP,ESL,MIL frameworkStyle
    class QKPI,CALC aggregationStyle
    class ENV_DASH,SOC_DASH,EXEC_DASH,MAT_DASH reportingStyle
```

## Quarterly KPI Calculation Flow

```mermaid
flowchart LR
    %% Start
    START([Quarter End<br/>Trigger])
    
    %% Step 1: Period Setup
    PERIOD{Is Quarterly<br/>Period<br/>Created?}
    CREATE_PERIOD[Create Quarterly<br/>Reporting Period]
    
    %% Step 2: Data Collection
    COLLECT_ENV[Collect Environmental<br/>Data for Period]
    COLLECT_SOC[Collect Social<br/>Data for Period]
    COLLECT_GOV[Collect Governance<br/>Data for Period]
    
    %% Step 3: Junction Creation
    CREATE_LINKS[Create Environmental<br/>Social Links]
    CREATE_MAT_LINKS[Create Materiality<br/>Impact Links]
    
    %% Step 4: Aggregation
    AGG_ENV[Aggregate<br/>Emissions Data]
    AGG_SOC[Aggregate<br/>Employee Data]
    AGG_GOV[Aggregate<br/>Incident Data]
    
    %% Step 5: KPI Calculation
    CALC_KPI[Calculate All KPIs<br/>for Quarter]
    
    %% Step 6: Variance Analysis
    VARIANCE[Calculate QoQ<br/>and YoY Variance]
    
    %% Step 7: Materiality Check
    MAT_CHECK[Update Materiality<br/>Topic Status]
    
    %% Step 8: Validation
    VALIDATE{Data Quality<br/>Validation<br/>Passed?}
    ERRORS[Log Errors &<br/>Send Alerts]
    
    %% Step 9: Finalization
    LOCK[Lock Quarter<br/>for Reporting]
    NOTIFY[Notify<br/>Stakeholders]
    END([Quarterly<br/>Report Ready])
    
    %% Flow
    START --> PERIOD
    PERIOD -->|No| CREATE_PERIOD
    PERIOD -->|Yes| COLLECT_ENV
    CREATE_PERIOD --> COLLECT_ENV
    
    COLLECT_ENV --> COLLECT_SOC
    COLLECT_SOC --> COLLECT_GOV
    
    COLLECT_GOV --> CREATE_LINKS
    CREATE_LINKS --> CREATE_MAT_LINKS
    
    CREATE_MAT_LINKS --> AGG_ENV
    AGG_ENV --> AGG_SOC
    AGG_SOC --> AGG_GOV
    
    AGG_GOV --> CALC_KPI
    CALC_KPI --> VARIANCE
    VARIANCE --> MAT_CHECK
    
    MAT_CHECK --> VALIDATE
    VALIDATE -->|Failed| ERRORS
    ERRORS --> NOTIFY
    VALIDATE -->|Passed| LOCK
    LOCK --> NOTIFY
    NOTIFY --> END
    
    %% Styling
    classDef processStyle fill:#bbdefb,stroke:#1565c0,stroke-width:2px
    classDef decisionStyle fill:#fff9c4,stroke:#f57f17,stroke-width:2px
    classDef errorStyle fill:#ffcdd2,stroke:#c62828,stroke-width:2px
    classDef successStyle fill:#c8e6c9,stroke:#2e7d32,stroke-width:2px
    
    class CREATE_PERIOD,COLLECT_ENV,COLLECT_SOC,COLLECT_GOV,CREATE_LINKS,CREATE_MAT_LINKS,AGG_ENV,AGG_SOC,AGG_GOV,CALC_KPI,VARIANCE,MAT_CHECK,LOCK processStyle
    class PERIOD,VALIDATE decisionStyle
    class ERRORS errorStyle
    class NOTIFY,END successStyle
```

## Sample KPI Calculation Logic

```mermaid
flowchart TD
    %% KPI: Emissions Per Employee
    subgraph KPI1["KPI: Emissions Per Employee"]
        K1_START([Calculate<br/>Emissions/Employee])
        K1_QUERY_EMS[Query Total Emissions<br/>from Carbon Footprint]
        K1_QUERY_EMP[Query Total Employees<br/>from Employee Dev Sum]
        K1_CALC[Calculate:<br/>Emissions / Employees]
        K1_CHECK{Employees<br/>> 0?}
        K1_STORE[Store Result in<br/>Quarterly KPI Summary]
        K1_NULL[Store NULL<br/>Division by Zero]
        K1_END([Complete])
        
        K1_START --> K1_QUERY_EMS
        K1_QUERY_EMS --> K1_QUERY_EMP
        K1_QUERY_EMP --> K1_CHECK
        K1_CHECK -->|Yes| K1_CALC
        K1_CHECK -->|No| K1_NULL
        K1_CALC --> K1_STORE
        K1_NULL --> K1_END
        K1_STORE --> K1_END
    end
    
    %% KPI: Lost Time Injury Frequency
    subgraph KPI2["KPI: Lost Time Injury Frequency"]
        K2_START([Calculate<br/>LTIF])
        K2_QUERY_INC[Query Work-Related<br/>Incidents Count]
        K2_QUERY_HRS[Query Total<br/>Hours Worked]
        K2_CALC[Calculate:<br/>Incidents * 1000000 / Hours]
        K2_CHECK{Hours<br/>> 0?}
        K2_STORE[Store Result in<br/>Quarterly KPI Summary]
        K2_NULL[Store NULL]
        K2_END([Complete])
        
        K2_START --> K2_QUERY_INC
        K2_QUERY_INC --> K2_QUERY_HRS
        K2_QUERY_HRS --> K2_CHECK
        K2_CHECK -->|Yes| K2_CALC
        K2_CHECK -->|No| K2_NULL
        K2_CALC --> K2_STORE
        K2_NULL --> K2_END
        K2_STORE --> K2_END
    end
    
    %% KPI: QoQ Emissions Variance
    subgraph KPI3["KPI: QoQ Emissions Variance %"]
        K3_START([Calculate<br/>QoQ Variance])
        K3_CURRENT[Get Current Quarter<br/>Total Emissions]
        K3_PRIOR[Get Prior Quarter<br/>Total Emissions]
        K3_CHECK{Prior<br/>Quarter<br/>Exists?}
        K3_CALC[Calculate:<br/>Current - Prior / Prior * 100]
        K3_STORE[Store Result in<br/>Quarterly KPI Summary]
        K3_NULL[Store NULL<br/>No Comparison Available]
        K3_END([Complete])
        
        K3_START --> K3_CURRENT
        K3_CURRENT --> K3_PRIOR
        K3_PRIOR --> K3_CHECK
        K3_CHECK -->|Yes| K3_CALC
        K3_CHECK -->|No| K3_NULL
        K3_CALC --> K3_STORE
        K3_NULL --> K3_END
        K3_STORE --> K3_END
    end
```
