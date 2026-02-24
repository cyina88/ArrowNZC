# Net Zero Cloud Quarterly KPI Implementation Guide
## Practical Code Examples & Configurations

**Version:** 1.0  
**Date:** February 11, 2026

---

## Table of Contents
1. [Custom Object Definitions](#custom-object-definitions)
2. [Field Definitions](#field-definitions)
3. [Sample Flow Configurations](#sample-flow-configurations)
4. [Apex Code Examples](#apex-code-examples)
5. [Report Type Configurations](#report-type-configurations)
6. [Dashboard Configurations](#dashboard-configurations)

---

## Custom Object Definitions

### 1. Quarterly_Reporting_Period__c

**Object Metadata:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<CustomObject xmlns="http://soap.sforce.com/2006/04/metadata">
    <label>Quarterly Reporting Period</label>
    <pluralLabel>Quarterly Reporting Periods</pluralLabel>
    <nameField>
        <displayFormat>QRP-{0000}</displayFormat>
        <type>AutoNumber</type>
    </nameField>
    <deploymentStatus>Deployed</deploymentStatus>
    <enableActivities>true</enableActivities>
    <enableReports>true</enableReports>
    <enableSearch>true</enableSearch>
    <sharingModel>ReadWrite</sharingModel>
    
    <fields>
        <fullName>Quarter__c</fullName>
        <label>Quarter</label>
        <required>true</required>
        <type>Picklist</type>
        <valueSet>
            <restricted>true</restricted>
            <valueSetDefinition>
                <value><fullName>Q1</fullName><default>false</default></value>
                <value><fullName>Q2</fullName><default>false</default></value>
                <value><fullName>Q3</fullName><default>false</default></value>
                <value><fullName>Q4</fullName><default>false</default></value>
            </valueSetDefinition>
        </valueSet>
    </fields>
    
    <fields>
        <fullName>Fiscal_Year__c</fullName>
        <label>Fiscal Year</label>
        <required>true</required>
        <type>Number</type>
        <precision>4</precision>
        <scale>0</scale>
    </fields>
    
    <fields>
        <fullName>Start_Date__c</fullName>
        <label>Start Date</label>
        <required>true</required>
        <type>Date</type>
    </fields>
    
    <fields>
        <fullName>End_Date__c</fullName>
        <label>End Date</label>
        <required>true</required>
        <type>Date</type>
    </fields>
    
    <fields>
        <fullName>Period_Status__c</fullName>
        <label>Period Status</label>
        <type>Picklist</type>
        <valueSet>
            <restricted>true</restricted>
            <valueSetDefinition>
                <value><fullName>Draft</fullName><default>true</default></value>
                <value><fullName>Active</fullName><default>false</default></value>
                <value><fullName>Closed</fullName><default>false</default></value>
                <value><fullName>Locked</fullName><default>false</default></value>
            </valueSetDefinition>
        </valueSet>
    </fields>
    
    <fields>
        <fullName>Period_Key__c</fullName>
        <label>Period Key</label>
        <type>Text</type>
        <unique>true</unique>
        <externalId>true</externalId>
        <length>10</length>
        <formula>TEXT(Fiscal_Year__c) &amp; "-" &amp; Quarter__c</formula>
    </fields>
    
    <fields>
        <fullName>Days_In_Period__c</fullName>
        <label>Days in Period</label>
        <type>Number</type>
        <precision>3</precision>
        <scale>0</scale>
        <formula>End_Date__c - Start_Date__c + 1</formula>
    </fields>
    
    <fields>
        <fullName>Account__c</fullName>
        <label>Account</label>
        <type>Lookup</type>
        <referenceTo>Account</referenceTo>
        <relationshipLabel>Quarterly Reporting Periods</relationshipLabel>
        <relationshipName>Quarterly_Reporting_Periods</relationshipName>
    </fields>
    
    <fields>
        <fullName>Previous_Period__c</fullName>
        <label>Previous Period</label>
        <type>Lookup</type>
        <referenceTo>Quarterly_Reporting_Period__c</referenceTo>
        <relationshipLabel>Next Periods</relationshipLabel>
        <relationshipName>Next_Periods</relationshipName>
    </fields>
    
    <fields>
        <fullName>Is_Current_Period__c</fullName>
        <label>Is Current Period</label>
        <type>Checkbox</type>
        <defaultValue>false</defaultValue>
    </fields>
    
    <validationRules>
        <fullName>End_Date_After_Start_Date</fullName>
        <active>true</active>
        <errorConditionFormula>End_Date__c &lt; Start_Date__c</errorConditionFormula>
        <errorMessage>End Date must be after Start Date</errorMessage>
    </validationRules>
    
    <validationRules>
        <fullName>Prevent_Locked_Period_Edits</fullName>
        <active>true</active>
        <errorConditionFormula>
            AND(
                ISCHANGED(Period_Status__c),
                PRIORVALUE(Period_Status__c) = "Locked"
            )
        </errorConditionFormula>
        <errorMessage>Cannot unlock a locked period without admin approval</errorMessage>
    </validationRules>
</CustomObject>
```

### 2. Quarterly_KPI_Summary__c

**Object Metadata (abbreviated):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<CustomObject xmlns="http://soap.sforce.com/2006/04/metadata">
    <label>Quarterly KPI Summary</label>
    <pluralLabel>Quarterly KPI Summaries</pluralLabel>
    <nameField>
        <displayFormat>QKPI-{00000}</displayFormat>
        <type>AutoNumber</type>
    </nameField>
    <deploymentStatus>Deployed</deploymentStatus>
    <sharingModel>ControlledByParent</sharingModel>
    
    <fields>
        <fullName>Quarterly_Reporting_Period__c</fullName>
        <label>Quarterly Reporting Period</label>
        <type>MasterDetail</type>
        <referenceTo>Quarterly_Reporting_Period__c</referenceTo>
        <relationshipLabel>KPI Summaries</relationshipLabel>
        <relationshipName>KPI_Summaries</relationshipName>
        <required>true</required>
        <reparentableMasterDetail>false</reparentableMasterDetail>
    </fields>
    
    <fields>
        <fullName>Summary_Type__c</fullName>
        <label>Summary Type</label>
        <type>Picklist</type>
        <valueSet>
            <restricted>true</restricted>
            <valueSetDefinition>
                <value><fullName>Environmental</fullName></value>
                <value><fullName>Social</fullName></value>
                <value><fullName>Governance</fullName></value>
                <value><fullName>Combined</fullName></value>
            </valueSetDefinition>
        </valueSet>
    </fields>
    
    <!-- Environmental KPI Fields -->
    <fields>
        <fullName>Total_Scope1_Emissions_tCO2e__c</fullName>
        <label>Total Scope 1 Emissions (tCO2e)</label>
        <type>Number</type>
        <precision>18</precision>
        <scale>2</scale>
    </fields>
    
    <fields>
        <fullName>Total_Scope2_Emissions_tCO2e__c</fullName>
        <label>Total Scope 2 Emissions (tCO2e)</label>
        <type>Number</type>
        <precision>18</precision>
        <scale>2</scale>
    </fields>
    
    <fields>
        <fullName>Total_Scope3_Emissions_tCO2e__c</fullName>
        <label>Total Scope 3 Emissions (tCO2e)</label>
        <type>Number</type>
        <precision>18</precision>
        <scale>2</scale>
    </fields>
    
    <!-- Social KPI Fields -->
    <fields>
        <fullName>Total_Employee_Count__c</fullName>
        <label>Total Employee Count</label>
        <type>Number</type>
        <precision>10</precision>
        <scale>0</scale>
    </fields>
    
    <fields>
        <fullName>Average_Training_Hours__c</fullName>
        <label>Average Training Hours</label>
        <type>Number</type>
        <precision>6</precision>
        <scale>2</scale>
    </fields>
    
    <!-- Governance KPI Fields -->
    <fields>
        <fullName>Total_Incidents__c</fullName>
        <label>Total Incidents</label>
        <type>Number</type>
        <precision>6</precision>
        <scale>0</scale>
    </fields>
    
    <fields>
        <fullName>Work_Related_Incidents__c</fullName>
        <label>Work Related Incidents</label>
        <type>Number</type>
        <precision>6</precision>
        <scale>0</scale>
    </fields>
    
    <!-- Cross-Domain Formula Fields -->
    <fields>
        <fullName>Emissions_Per_Employee__c</fullName>
        <label>Emissions Per Employee (tCO2e/FTE)</label>
        <type>Number</type>
        <precision>10</precision>
        <scale>4</scale>
        <formula>
            IF(
                Total_Employee_Count__c &gt; 0,
                (Total_Scope1_Emissions_tCO2e__c + Total_Scope2_Emissions_tCO2e__c) / Total_Employee_Count__c,
                NULL
            )
        </formula>
    </fields>
    
    <fields>
        <fullName>Incident_Rate_Per_Employee__c</fullName>
        <label>Incident Rate Per Employee</label>
        <type>Number</type>
        <precision>10</precision>
        <scale>4</scale>
        <formula>
            IF(
                Total_Employee_Count__c &gt; 0,
                Work_Related_Incidents__c / Total_Employee_Count__c,
                NULL
            )
        </formula>
    </fields>
    
    <!-- Variance Fields -->
    <fields>
        <fullName>Prior_Quarter_KPI_Summary__c</fullName>
        <label>Prior Quarter KPI Summary</label>
        <type>Lookup</type>
        <referenceTo>Quarterly_KPI_Summary__c</referenceTo>
        <relationshipLabel>Next Quarter Summaries</relationshipLabel>
        <relationshipName>Next_Quarter_Summaries</relationshipName>
    </fields>
    
    <fields>
        <fullName>QoQ_Emissions_Variance_Percent__c</fullName>
        <label>QoQ Emissions Variance %</label>
        <type>Percent</type>
        <precision>5</precision>
        <scale>2</scale>
        <formula>
            IF(
                AND(
                    NOT(ISBLANK(Prior_Quarter_KPI_Summary__c)),
                    Prior_Quarter_KPI_Summary__r.Total_Scope1_Emissions_tCO2e__c + Prior_Quarter_KPI_Summary__r.Total_Scope2_Emissions_tCO2e__c &gt; 0
                ),
                ((Total_Scope1_Emissions_tCO2e__c + Total_Scope2_Emissions_tCO2e__c) - 
                 (Prior_Quarter_KPI_Summary__r.Total_Scope1_Emissions_tCO2e__c + Prior_Quarter_KPI_Summary__r.Total_Scope2_Emissions_tCO2e__c)) /
                (Prior_Quarter_KPI_Summary__r.Total_Scope1_Emissions_tCO2e__c + Prior_Quarter_KPI_Summary__r.Total_Scope2_Emissions_tCO2e__c),
                NULL
            )
        </formula>
    </fields>
</CustomObject>
```

### 3. Environmental_Social_Link__c

**Object Metadata (abbreviated):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<CustomObject xmlns="http://soap.sforce.com/2006/04/metadata">
    <label>Environmental Social Link</label>
    <pluralLabel>Environmental Social Links</pluralLabel>
    <nameField>
        <displayFormat>ESL-{00000}</displayFormat>
        <type>AutoNumber</type>
    </nameField>
    <deploymentStatus>Deployed</deploymentStatus>
    <sharingModel>ReadWrite</sharingModel>
    
    <fields>
        <fullName>Carbon_Footprint__c</fullName>
        <label>Carbon Footprint</label>
        <type>Lookup</type>
        <referenceTo>StnryAssetCrbnFtprnt</referenceTo>
        <relationshipLabel>Environmental Social Links</relationshipLabel>
        <relationshipName>Environmental_Social_Links</relationshipName>
    </fields>
    
    <fields>
        <fullName>Employee_Development_Summary__c</fullName>
        <label>Employee Development Summary</label>
        <type>Lookup</type>
        <referenceTo>EmployeeDevelopmentSum</referenceTo>
        <relationshipLabel>Environmental Social Links</relationshipLabel>
        <relationshipName>Environmental_Social_Links</relationshipName>
    </fields>
    
    <fields>
        <fullName>Org_Incident_Summary__c</fullName>
        <label>Organization Incident Summary</label>
        <type>Lookup</type>
        <referenceTo>OrgIncidentSummary</referenceTo>
        <relationshipLabel>Environmental Social Links</relationshipLabel>
        <relationshipName>Environmental_Social_Links</relationshipName>
    </fields>
    
    <fields>
        <fullName>Quarterly_Reporting_Period__c</fullName>
        <label>Quarterly Reporting Period</label>
        <type>Lookup</type>
        <referenceTo>Quarterly_Reporting_Period__c</referenceTo>
        <relationshipLabel>Environmental Social Links</relationshipLabel>
        <relationshipName>Environmental_Social_Links</relationshipName>
        <required>true</required>
    </fields>
    
    <fields>
        <fullName>Link_Type__c</fullName>
        <label>Link Type</label>
        <type>Picklist</type>
        <valueSet>
            <restricted>true</restricted>
            <valueSetDefinition>
                <value><fullName>Carbon-Employee</fullName></value>
                <value><fullName>Carbon-Incident</fullName></value>
                <value><fullName>Employee-Incident</fullName></value>
                <value><fullName>Allocation</fullName></value>
            </valueSetDefinition>
        </valueSet>
    </fields>
    
    <fields>
        <fullName>Allocation_Percentage__c</fullName>
        <label>Allocation Percentage</label>
        <type>Percent</type>
        <precision>5</precision>
        <scale>2</scale>
    </fields>
    
    <validationRules>
        <fullName>At_Least_Two_Objects_Required</fullName>
        <active>true</active>
        <errorConditionFormula>
            AND(
                ISBLANK(Carbon_Footprint__c),
                ISBLANK(Employee_Development_Summary__c),
                ISBLANK(Org_Incident_Summary__c)
            )
        </errorConditionFormula>
        <errorMessage>At least one data object must be linked</errorMessage>
    </validationRules>
</CustomObject>
```

---

## Sample Flow Configurations

### Flow 1: Create Quarterly Reporting Periods (Auto-generating)

**Flow Metadata:**
```yaml
Flow Name: Auto_Create_Quarterly_Periods
Type: Scheduled Flow
Schedule: Runs on January 1st each year
Description: Automatically creates 4 quarterly reporting periods for the new fiscal year
```

**Flow Logic:**

```
START
  ├─ Get Records: Check if periods already exist for current year
  │  Object: Quarterly_Reporting_Period__c
  │  Filter: Fiscal_Year__c = {!$Flow.CurrentYear}
  │
  ├─ Decision: Do periods exist?
  │  └─ Outcome: No periods exist
  │     │
  │     ├─ Assignment: Set Q1 Variables
  │     │  - Quarter = "Q1"
  │     │  - Fiscal_Year = {!$Flow.CurrentYear}
  │     │  - Start_Date = January 1, {!$Flow.CurrentYear}
  │     │  - End_Date = March 31, {!$Flow.CurrentYear}
  │     │  - Period_Status = "Draft"
  │     │
  │     ├─ Create Records: Q1 Period
  │     │
  │     ├─ Assignment: Set Q2 Variables
  │     │  - Quarter = "Q2"
  │     │  - Start_Date = April 1
  │     │  - End_Date = June 30
  │     │  - Previous_Period = {!Q1_Period_Id}
  │     │
  │     ├─ Create Records: Q2 Period
  │     │
  │     ├─ Assignment: Set Q3 Variables
  │     │  - Quarter = "Q3"
  │     │  - Start_Date = July 1
  │     │  - End_Date = September 30
  │     │  - Previous_Period = {!Q2_Period_Id}
  │     │
  │     ├─ Create Records: Q3 Period
  │     │
  │     ├─ Assignment: Set Q4 Variables
  │     │  - Quarter = "Q4"
  │     │  - Start_Date = October 1
  │     │  - End_Date = December 31
  │     │  - Previous_Period = {!Q3_Period_Id}
  │     │
  │     └─ Create Records: Q4 Period
  │
  └─ Decision Outcome: Periods exist
     └─ Send Email Alert: "Periods already created for this year"
END
```

### Flow 2: Link Employee Development to Carbon Footprint

**Flow Metadata:**
```yaml
Flow Name: Link_Employee_Development_to_Carbon_Footprint
Type: Record-Triggered Flow
Object: EmployeeDevelopmentSum
Trigger: After Create, After Update
Entry Conditions: DisclsReportingPeriodId IS NOT NULL
Description: Automatically creates Environmental_Social_Link when employee data is added
```

**Flow Logic:**

```
START (Triggered by EmployeeDevelopmentSum create/update)
  │
  ├─ Get Records: Find Matching Quarterly Period
  │  Object: Quarterly_Reporting_Period__c
  │  Filter: 
  │    - Start_Date__c <= {!$Record.DisclsReportingPeriod.StartDate}
  │    - End_Date__c >= {!$Record.DisclsReportingPeriod.EndDate}
  │  Store: {!Matching_Quarterly_Period}
  │
  ├─ Decision: Was Quarterly Period Found?
  │  │
  │  ├─ Outcome: Period Found
  │  │  │
  │  │  ├─ Get Records: Find Related Carbon Footprints
  │  │  │  Object: StnryAssetCrbnFtprnt
  │  │  │  Filter:
  │  │  │    - StnryAssetEnvrSrcId.Account = {!$Record.SubsidiaryAccountId}
  │  │  │    - ReportingDate >= {!Matching_Quarterly_Period.Start_Date__c}
  │  │  │    - ReportingDate <= {!Matching_Quarterly_Period.End_Date__c}
  │  │  │  Store: {!Related_Carbon_Footprints} (Collection)
  │  │  │
  │  │  ├─ Decision: Are there Carbon Footprints?
  │  │  │  │
  │  │  │  └─ Outcome: Footprints Found
  │  │  │     │
  │  │  │     ├─ Loop: Through each Carbon Footprint
  │  │  │     │  │
  │  │  │     │  ├─ Assignment: Prepare Link Record
  │  │  │     │  │  - Carbon_Footprint__c = {!Current_Footprint.Id}
  │  │  │     │  │  - Employee_Development_Summary__c = {!$Record.Id}
  │  │  │     │  │  - Quarterly_Reporting_Period__c = {!Matching_Quarterly_Period.Id}
  │  │  │     │  │  - Link_Type__c = "Carbon-Employee"
  │  │  │     │  │  - Relationship_Strength__c = "Direct"
  │  │  │     │  │
  │  │  │     │  ├─ Get Records: Check if link exists
  │  │  │     │  │  Object: Environmental_Social_Link__c
  │  │  │     │  │  Filter: Matching all above values
  │  │  │     │  │
  │  │  │     │  └─ Decision: Does link exist?
  │  │  │     │     │
  │  │  │     │     ├─ No: Create New Link
  │  │  │     │     │  └─ Create Records: Environmental_Social_Link__c
  │  │  │     │     │
  │  │  │     │     └─ Yes: Skip (link already exists)
  │  │  │     │
  │  │  │     └─ Subflow: Update Quarterly KPI Summary
  │  │  │        (Call flow: Calculate_Quarterly_KPIs)
  │  │  │
  │  │  └─ Outcome: No Footprints
  │  │     └─ Action: Log message "No matching carbon footprints found"
  │  │
  │  └─ Outcome: Period Not Found
  │     └─ Action: Create Task for Admin
  │        "Employee Development Summary needs quarterly period assignment"
  │
END
```

### Flow 3: Calculate Quarterly KPIs

**Flow Metadata:**
```yaml
Flow Name: Calculate_Quarterly_KPIs
Type: Autolaunched Flow (Subflow)
Description: Calculates all KPIs for a given Quarterly Reporting Period
Input Variables:
  - Quarterly_Period_Id (Text)
Output Variables:
  - KPI_Summary_Id (Text)
  - Calculation_Success (Boolean)
```

**Flow Logic:**

```
START (Called with Quarterly_Period_Id)
  │
  ├─ Get Records: Fetch all Environmental_Social_Links
  │  Object: Environmental_Social_Link__c
  │  Filter: Quarterly_Reporting_Period__c = {!Quarterly_Period_Id}
  │  Store: {!All_Links} (Collection)
  │
  ├─ Loop: Through Environmental_Social_Links
  │  │
  │  ├─ Decision: Link Type = "Carbon-Employee"?
  │  │  │
  │  │  └─ Outcome: Yes
  │  │     │
  │  │     ├─ Assignment: Aggregate Environmental Data
  │  │     │  - Total_Scope1 += Carbon_Footprint__r.TotScope1EmissionsInTco2e
  │  │     │  - Total_Scope2 += Carbon_Footprint__r.TotScope2LocBasedEmissions
  │  │     │  - Total_Scope3 += Carbon_Footprint__r.TotalScp3DnstrmEmissions + Carbon_Footprint__r.TotalScp3UpstrmEmissions
  │  │     │  - Total_Energy += Carbon_Footprint__r.TotEnergyConsumptionInKwh
  │  │     │
  │  │     └─ Assignment: Aggregate Social Data
  │  │        - Total_Employees += Employee_Development_Summary__r.EmployeeCount
  │  │        - Total_Training_Time += Employee_Development_Summary__r.AverageTrainingTime * Employee_Development_Summary__r.EmployeeCount
  │  │
  │  └─ Decision: Link Type = "Carbon-Incident"?
  │     │
  │     └─ Outcome: Yes
  │        │
  │        └─ Assignment: Aggregate Incident Data
  │           - Total_Incidents += Org_Incident_Summary__r.IncidentCount
  │           - Work_Related_Incidents += (IsWorkRelated ? IncidentCount : 0)
  │           - Total_Fines += Org_Incident_Summary__r.FineAmount
  │
  ├─ Assignment: Calculate Derived KPIs
  │  - Average_Training_Hours = Total_Training_Time / Total_Employees
  │  - Renewable_Energy_Percent = (Total_Renewable_Energy / Total_Energy) * 100
  │
  ├─ Get Records: Check if KPI Summary exists
  │  Object: Quarterly_KPI_Summary__c
  │  Filter: 
  │    - Quarterly_Reporting_Period__c = {!Quarterly_Period_Id}
  │    - Summary_Type__c = "Combined"
  │
  ├─ Decision: Does KPI Summary exist?
  │  │
  │  ├─ Outcome: Yes - Update existing
  │  │  └─ Update Records: Quarterly_KPI_Summary__c
  │  │     Set all calculated KPI fields
  │  │
  │  └─ Outcome: No - Create new
  │     └─ Create Records: Quarterly_KPI_Summary__c
  │        - Quarterly_Reporting_Period__c = {!Quarterly_Period_Id}
  │        - Summary_Type__c = "Combined"
  │        - All calculated KPI fields
  │        Store Id: {!KPI_Summary_Id}
  │
  ├─ Subflow: Link to Prior Quarter
  │  (Calculate variance fields)
  │
  └─ Assignment: Set Output Variables
     - Calculation_Success = true
     - KPI_Summary_Id = {!Created_or_Updated_Id}
END
```

---

## Apex Code Examples

### 1. Quarterly KPI Calculation Service

```apex
/**
 * Service class for calculating quarterly KPIs across environmental, social, and governance data
 */
public with sharing class QuarterlyKPICalculationService {
    
    /**
     * Calculate all KPIs for a specific quarterly period
     * @param periodId - Id of the Quarterly_Reporting_Period__c record
     * @return Id of the created/updated Quarterly_KPI_Summary__c record
     */
    public static Id calculateAllKPIs(Id periodId) {
        
        // 1. Query the period details
        Quarterly_Reporting_Period__c period = [
            SELECT Id, Quarter__c, Fiscal_Year__c, Start_Date__c, End_Date__c, 
                   Previous_Period__c, Account__c
            FROM Quarterly_Reporting_Period__c
            WHERE Id = :periodId
            LIMIT 1
        ];
        
        // 2. Query all Environmental-Social links for this period
        List<Environmental_Social_Link__c> links = [
            SELECT Id, Link_Type__c, Allocation_Percentage__c,
                   Carbon_Footprint__r.TotScope1EmissionsInTco2e,
                   Carbon_Footprint__r.TotScope2LocBasedEmissions,
                   Carbon_Footprint__r.TotScope2MktBasedEmissions,
                   Carbon_Footprint__r.TotalScp3DnstrmEmissions,
                   Carbon_Footprint__r.TotalScp3UpstrmEmissions,
                   Carbon_Footprint__r.TotEnergyConsumptionInKwh,
                   Carbon_Footprint__r.TotalRenewableEnergyInKwh,
                   Employee_Development_Summary__r.EmployeeCount,
                   Employee_Development_Summary__r.AverageTrainingTime,
                   Employee_Development_Summary__r.Gender,
                   Org_Incident_Summary__r.IncidentCount,
                   Org_Incident_Summary__r.IsWorkRelated,
                   Org_Incident_Summary__r.FineAmount,
                   Org_Incident_Summary__r.HoursWorked,
                   Org_Incident_Summary__r.LostHours
            FROM Environmental_Social_Link__c
            WHERE Quarterly_Reporting_Period__c = :periodId
        ];
        
        // 3. Initialize aggregation variables
        KPIAggregator aggregator = new KPIAggregator();
        
        // 4. Loop through links and aggregate data
        for (Environmental_Social_Link__c link : links) {
            aggregator.processLink(link);
        }
        
        // 5. Create or update KPI Summary
        Quarterly_KPI_Summary__c kpiSummary = getOrCreateKPISummary(periodId);
        
        // 6. Populate environmental KPIs
        kpiSummary.Total_Scope1_Emissions_tCO2e__c = aggregator.totalScope1;
        kpiSummary.Total_Scope2_Emissions_tCO2e__c = aggregator.totalScope2MarketBased;
        kpiSummary.Total_Scope3_Emissions_tCO2e__c = aggregator.totalScope3;
        kpiSummary.Total_Energy_Consumption_kWh__c = aggregator.totalEnergy;
        kpiSummary.Renewable_Energy_Percentage__c = aggregator.calculateRenewablePercent();
        
        // 7. Populate social KPIs
        kpiSummary.Total_Employee_Count__c = aggregator.totalEmployees;
        kpiSummary.Average_Training_Hours__c = aggregator.calculateAverageTrainingHours();
        kpiSummary.Gender_Diversity_Ratio__c = aggregator.calculateGenderDiversityRatio();
        
        // 8. Populate governance KPIs
        kpiSummary.Total_Incidents__c = aggregator.totalIncidents;
        kpiSummary.Work_Related_Incidents__c = aggregator.workRelatedIncidents;
        kpiSummary.Total_Fines_Amount__c = aggregator.totalFines;
        kpiSummary.Total_Hours_Worked__c = aggregator.totalHoursWorked;
        kpiSummary.Total_Lost_Hours__c = aggregator.totalLostHours;
        
        // 9. Link to prior quarter for variance calculation
        linkToPriorQuarter(kpiSummary, period);
        
        // 10. Upsert the KPI Summary
        upsert kpiSummary;
        
        return kpiSummary.Id;
    }
    
    /**
     * Get existing KPI Summary or create a new one
     */
    private static Quarterly_KPI_Summary__c getOrCreateKPISummary(Id periodId) {
        List<Quarterly_KPI_Summary__c> existingSummaries = [
            SELECT Id, Quarterly_Reporting_Period__c, Summary_Type__c
            FROM Quarterly_KPI_Summary__c
            WHERE Quarterly_Reporting_Period__c = :periodId
            AND Summary_Type__c = 'Combined'
            LIMIT 1
        ];
        
        if (!existingSummaries.isEmpty()) {
            return existingSummaries[0];
        }
        
        Quarterly_KPI_Summary__c newSummary = new Quarterly_KPI_Summary__c();
        newSummary.Quarterly_Reporting_Period__c = periodId;
        newSummary.Summary_Type__c = 'Combined';
        return newSummary;
    }
    
    /**
     * Link KPI Summary to prior quarter summary for variance calculation
     */
    private static void linkToPriorQuarter(Quarterly_KPI_Summary__c currentSummary, 
                                          Quarterly_Reporting_Period__c currentPeriod) {
        if (currentPeriod.Previous_Period__c == null) {
            return; // No prior quarter
        }
        
        List<Quarterly_KPI_Summary__c> priorSummaries = [
            SELECT Id
            FROM Quarterly_KPI_Summary__c
            WHERE Quarterly_Reporting_Period__c = :currentPeriod.Previous_Period__c
            AND Summary_Type__c = 'Combined'
            LIMIT 1
        ];
        
        if (!priorSummaries.isEmpty()) {
            currentSummary.Prior_Quarter_KPI_Summary__c = priorSummaries[0].Id;
        }
    }
    
    /**
     * Inner class to handle KPI aggregation logic
     */
    public class KPIAggregator {
        // Environmental metrics
        public Decimal totalScope1 = 0;
        public Decimal totalScope2LocationBased = 0;
        public Decimal totalScope2MarketBased = 0;
        public Decimal totalScope3 = 0;
        public Decimal totalEnergy = 0;
        public Decimal totalRenewableEnergy = 0;
        
        // Social metrics
        public Decimal totalEmployees = 0;
        public Decimal totalTrainingTime = 0;
        public Decimal femaleEmployees = 0;
        
        // Governance metrics
        public Decimal totalIncidents = 0;
        public Decimal workRelatedIncidents = 0;
        public Decimal totalFines = 0;
        public Decimal totalHoursWorked = 0;
        public Decimal totalLostHours = 0;
        
        /**
         * Process a single Environmental_Social_Link record
         */
        public void processLink(Environmental_Social_Link__c link) {
            // Process carbon footprint data
            if (link.Carbon_Footprint__c != null) {
                totalScope1 += nvl(link.Carbon_Footprint__r.TotScope1EmissionsInTco2e);
                totalScope2MarketBased += nvl(link.Carbon_Footprint__r.TotScope2MktBasedEmissions);
                totalScope3 += nvl(link.Carbon_Footprint__r.TotalScp3DnstrmEmissions) + 
                              nvl(link.Carbon_Footprint__r.TotalScp3UpstrmEmissions);
                totalEnergy += nvl(link.Carbon_Footprint__r.TotEnergyConsumptionInKwh);
                totalRenewableEnergy += nvl(link.Carbon_Footprint__r.TotalRenewableEnergyInKwh);
            }
            
            // Process employee data
            if (link.Employee_Development_Summary__c != null) {
                Decimal empCount = nvl(link.Employee_Development_Summary__r.EmployeeCount);
                totalEmployees += empCount;
                totalTrainingTime += nvl(link.Employee_Development_Summary__r.AverageTrainingTime) * empCount;
                
                if (link.Employee_Development_Summary__r.Gender == 'Female') {
                    femaleEmployees += empCount;
                }
            }
            
            // Process incident data
            if (link.Org_Incident_Summary__c != null) {
                Decimal incCount = nvl(link.Org_Incident_Summary__r.IncidentCount);
                totalIncidents += incCount;
                
                if (link.Org_Incident_Summary__r.IsWorkRelated == true) {
                    workRelatedIncidents += incCount;
                }
                
                totalFines += nvl(link.Org_Incident_Summary__r.FineAmount);
                totalHoursWorked += nvl(link.Org_Incident_Summary__r.HoursWorked);
                totalLostHours += nvl(link.Org_Incident_Summary__r.LostHours);
            }
        }
        
        public Decimal calculateRenewablePercent() {
            return totalEnergy > 0 ? (totalRenewableEnergy / totalEnergy) * 100 : 0;
        }
        
        public Decimal calculateAverageTrainingHours() {
            return totalEmployees > 0 ? totalTrainingTime / totalEmployees : 0;
        }
        
        public Decimal calculateGenderDiversityRatio() {
            return totalEmployees > 0 ? (femaleEmployees / totalEmployees) * 100 : 0;
        }
        
        private Decimal nvl(Decimal value) {
            return value != null ? value : 0;
        }
    }
}
```

### 2. Batch Job for Quarterly Close

```apex
/**
 * Batch job to calculate KPIs for all active quarterly periods
 * Schedule: Run at end of each quarter
 */
global class QuarterlyKPICalculationBatch implements Database.Batchable<sObject>, Database.Stateful {
    
    private Integer successCount = 0;
    private Integer errorCount = 0;
    private List<String> errorMessages = new List<String>();
    
    global Database.QueryLocator start(Database.BatchableContext bc) {
        // Find all recently closed quarters (last 7 days)
        Date sevenDaysAgo = Date.today().addDays(-7);
        
        return Database.getQueryLocator([
            SELECT Id, Quarter__c, Fiscal_Year__c, Period_Status__c
            FROM Quarterly_Reporting_Period__c
            WHERE Period_Status__c IN ('Active', 'Closed')
            AND End_Date__c >= :sevenDaysAgo
            AND End_Date__c <= TODAY
            ORDER BY Fiscal_Year__c DESC, Quarter__c DESC
        ]);
    }
    
    global void execute(Database.BatchableContext bc, List<Quarterly_Reporting_Period__c> scope) {
        for (Quarterly_Reporting_Period__c period : scope) {
            try {
                // Calculate all KPIs for this period
                Id kpiSummaryId = QuarterlyKPICalculationService.calculateAllKPIs(period.Id);
                
                // Update period status to Closed if it was Active
                if (period.Period_Status__c == 'Active') {
                    period.Period_Status__c = 'Closed';
                }
                
                successCount++;
                
            } catch (Exception e) {
                errorCount++;
                errorMessages.add(String.format(
                    'Error processing period {0}-{1}: {2}',
                    new List<String>{
                        String.valueOf(period.Fiscal_Year__c),
                        period.Quarter__c,
                        e.getMessage()
                    }
                ));
                System.debug(LoggingLevel.ERROR, 'Error in batch: ' + e.getMessage());
            }
        }
        
        // Update period statuses
        try {
            update scope;
        } catch (DmlException e) {
            System.debug(LoggingLevel.ERROR, 'Error updating period statuses: ' + e.getMessage());
        }
    }
    
    global void finish(Database.BatchableContext bc) {
        // Send summary email to admins
        List<String> toAddresses = getAdminEmails();
        
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setToAddresses(toAddresses);
        email.setSubject('Quarterly KPI Calculation Batch - Summary');
        
        String emailBody = 'Quarterly KPI calculation batch job completed.\n\n';
        emailBody += 'Success: ' + successCount + ' periods processed\n';
        emailBody += 'Errors: ' + errorCount + ' periods failed\n\n';
        
        if (!errorMessages.isEmpty()) {
            emailBody += 'Error Details:\n';
            for (String error : errorMessages) {
                emailBody += '- ' + error + '\n';
            }
        }
        
        email.setPlainTextBody(emailBody);
        
        try {
            Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{email});
        } catch (Exception e) {
            System.debug(LoggingLevel.ERROR, 'Error sending email: ' + e.getMessage());
        }
    }
    
    private List<String> getAdminEmails() {
        // Query users with Sustainability Manager or System Administrator profile
        List<User> admins = [
            SELECT Email
            FROM User
            WHERE Profile.Name IN ('System Administrator', 'Sustainability Manager')
            AND IsActive = true
        ];
        
        List<String> emails = new List<String>();
        for (User admin : admins) {
            emails.add(admin.Email);
        }
        
        return emails;
    }
}
```

### 3. Test Class

```apex
@isTest
private class QuarterlyKPICalculationServiceTest {
    
    @testSetup
    static void setup() {
        // Create test Account
        Account testAccount = new Account(Name = 'Test Company');
        insert testAccount;
        
        // Create Quarterly Reporting Period
        Quarterly_Reporting_Period__c q1Period = new Quarterly_Reporting_Period__c(
            Quarter__c = 'Q1',
            Fiscal_Year__c = 2026,
            Start_Date__c = Date.newInstance(2026, 1, 1),
            End_Date__c = Date.newInstance(2026, 3, 31),
            Period_Status__c = 'Active',
            Account__c = testAccount.Id
        );
        insert q1Period;
        
        // Create Disclosure Reporting Period
        DisclsReportingPeriod disclPeriod = new DisclsReportingPeriod(
            Name = 'Q1 2026',
            StartDate = Date.newInstance(2026, 1, 1),
            EndDate = Date.newInstance(2026, 3, 31),
            AffiliateAccountId = testAccount.Id
        );
        insert disclPeriod;
        
        // Create Employee Development Summary
        EmployeeDevelopmentSum empDev = new EmployeeDevelopmentSum(
            Name = 'Q1 Employee Data',
            DisclsReportingPeriodId = disclPeriod.Id,
            SubsidiaryAccountId = testAccount.Id,
            EmployeeCount = 100,
            AverageTrainingTime = 40,
            Gender = 'Female'
        );
        insert empDev;
        
        // Create Org Incident Summary
        OrgIncidentSummary incident = new OrgIncidentSummary(
            Name = 'Q1 Safety Data',
            DisclsReportingPeriodId = disclPeriod.Id,
            SubsidiaryAccountId = testAccount.Id,
            IncidentCount = 5,
            IsWorkRelated = true,
            HoursWorked = 200000,
            FineAmount = 5000
        );
        insert incident;
        
        // Create Environmental Social Links
        Environmental_Social_Link__c link1 = new Environmental_Social_Link__c(
            Employee_Development_Summary__c = empDev.Id,
            Quarterly_Reporting_Period__c = q1Period.Id,
            Link_Type__c = 'Carbon-Employee'
        );
        
        Environmental_Social_Link__c link2 = new Environmental_Social_Link__c(
            Org_Incident_Summary__c = incident.Id,
            Quarterly_Reporting_Period__c = q1Period.Id,
            Link_Type__c = 'Carbon-Incident'
        );
        
        insert new List<Environmental_Social_Link__c>{link1, link2};
    }
    
    @isTest
    static void testCalculateAllKPIs() {
        // Get the quarterly period
        Quarterly_Reporting_Period__c period = [
            SELECT Id FROM Quarterly_Reporting_Period__c LIMIT 1
        ];
        
        Test.startTest();
        Id kpiSummaryId = QuarterlyKPICalculationService.calculateAllKPIs(period.Id);
        Test.stopTest();
        
        // Verify KPI Summary was created
        Quarterly_KPI_Summary__c kpiSummary = [
            SELECT Id, Total_Employee_Count__c, Total_Incidents__c,
                   Work_Related_Incidents__c, Average_Training_Hours__c,
                   Total_Fines_Amount__c
            FROM Quarterly_KPI_Summary__c
            WHERE Id = :kpiSummaryId
        ];
        
        System.assertNotEquals(null, kpiSummary, 'KPI Summary should be created');
        System.assertEquals(100, kpiSummary.Total_Employee_Count__c, 'Employee count should be 100');
        System.assertEquals(5, kpiSummary.Total_Incidents__c, 'Incident count should be 5');
        System.assertEquals(5, kpiSummary.Work_Related_Incidents__c, 'Work-related incidents should be 5');
        System.assertEquals(40, kpiSummary.Average_Training_Hours__c, 'Average training hours should be 40');
        System.assertEquals(5000, kpiSummary.Total_Fines_Amount__c, 'Total fines should be 5000');
    }
    
    @isTest
    static void testBatchJob() {
        Test.startTest();
        QuarterlyKPICalculationBatch batch = new QuarterlyKPICalculationBatch();
        Database.executeBatch(batch);
        Test.stopTest();
        
        // Verify KPI Summary was created
        List<Quarterly_KPI_Summary__c> summaries = [
            SELECT Id FROM Quarterly_KPI_Summary__c
        ];
        
        System.assertEquals(1, summaries.size(), 'One KPI Summary should be created');
    }
}
```

---

## Report Type Configurations

### Report Type 1: Quarterly KPI Summary with Variance

**Configuration:**
```yaml
Report Type Name: Quarterly KPI Summary with Period Details
Primary Object: Quarterly_KPI_Summary__c
Secondary Object: Quarterly_Reporting_Period__c (via Quarterly_Reporting_Period__c)

Fields to Include:
  From Quarterly_Reporting_Period__c:
    - Quarter__c
    - Fiscal_Year__c
    - Period_Key__c
    - Start_Date__c
    - End_Date__c
    - Period_Status__c
  
  From Quarterly_KPI_Summary__c:
    - Summary_Type__c
    - Total_Scope1_Emissions_tCO2e__c
    - Total_Scope2_Emissions_tCO2e__c
    - Total_Scope3_Emissions_tCO2e__c
    - Total_Energy_Consumption_kWh__c
    - Renewable_Energy_Percentage__c
    - Total_Employee_Count__c
    - Average_Training_Hours__c
    - Total_Incidents__c
    - Work_Related_Incidents__c
    - Emissions_Per_Employee__c
    - QoQ_Emissions_Variance_Percent__c

Category: Administrative Reports
Deployment Status: Deployed
```

### Report Type 2: Environmental Social Links with Details

**Configuration:**
```yaml
Report Type Name: Environmental Social Links with Related Data
Primary Object: Environmental_Social_Link__c
Secondary Objects:
  - StnryAssetCrbnFtprnt (via Carbon_Footprint__c)
  - EmployeeDevelopmentSum (via Employee_Development_Summary__c)
  - OrgIncidentSummary (via Org_Incident_Summary__c)

Fields to Include:
  From Environmental_Social_Link__c:
    - Link_Type__c
    - Allocation_Percentage__c
  
  From StnryAssetCrbnFtprnt:
    - TotScope1EmissionsInTco2e
    - TotScope2MktBasedEmissions
    - TotEnergyConsumptionInKwh
  
  From EmployeeDevelopmentSum:
    - EmployeeCount
    - AverageTrainingTime
    - BusinessFunction
  
  From OrgIncidentSummary:
    - IncidentCount
    - FineAmount

Category: Sustainability Reports
```

---

## Dashboard Configurations

### Dashboard 1: Executive ESG Overview

**Dashboard Components:**

1. **Quarterly Emissions Trend (Line Chart)**
   - Report: Quarterly Scope 1+2 Emissions by Quarter
   - X-Axis: Period_Key__c
   - Y-Axis: Total_Scope1_Emissions_tCO2e__c + Total_Scope2_Emissions_tCO2e__c
   - Show: Last 8 quarters

2. **Current Quarter KPIs (Metric Components)**
   - Total Emissions (tCO2e)
   - Emissions per Employee
   - Renewable Energy %
   - Work-Related Incidents
   
3. **QoQ Variance (Gauge Chart)**
   - Report: Current Quarter vs Prior Quarter
   - Show: QoQ_Emissions_Variance_Percent__c
   - Ranges: Green (<-5%), Yellow (-5% to 5%), Red (>5%)

4. **Energy Consumption by Quarter (Bar Chart)**
   - Report: Energy Consumption Trend
   - Grouped by: Period_Key__c
   - Show: Total_Energy_Consumption_kWh__c

5. **Safety Performance (Donut Chart)**
   - Report: Incident Types Current Quarter
   - Show: Work_Related_Incidents__c vs Total_Incidents__c

6. **Employee Development (Table)**
   - Report: Training Hours by Business Function
   - Columns: BusinessFunction, Average_Training_Hours__c, Total_Employee_Count__c

---

This implementation guide provides the technical foundation for building the Quarterly KPI reporting solution. Adjust field names, API names, and logic as needed for your specific Salesforce org configuration.
