/**
 * Created for Option 8B: Quarterly Carbon Footprint Automation
 * Date: February 11, 2026
 * Purpose: Automatically create quarterly carbon footprint records from energy use records
 */
public with sharing class NZC_QuarterlyCarbonFootprintAutomation {
    
    /**
     * Process Energy Use Records to create/update quarterly carbon footprint records
     * Called from record-triggered flows
     */
    @InvocableMethod(label='Create Quarterly Carbon Footprint' description='Creates or updates quarterly CFR records from Energy Use records')
    public static List<Result> processEnergyUseRecords(List<Request> requests) {
        List<Result> results = new List<Result>();
        
        for (Request req : requests) {
            Result result = new Result();
            try {
                // Get Energy Use record
                SObject energyUseRecord = req.energyUseRecord;
                String objectType = energyUseRecord.getSObjectType().getDescribe().getName();
                
                // Determine quarter and year from EndDate
                Date endDate = (Date) energyUseRecord.get('EndDate');
                if (endDate == null) {
                    result.success = false;
                    result.errorMessage = 'EndDate is required';
                    results.add(result);
                    continue;
                }
                
                String quarter = determineQuarter(endDate);
                Integer year = endDate.year();
                
                // Get emission source ID
                Id sourceId = null;
                if (objectType == 'StnryAssetEnrgyUse') {
                    sourceId = (Id) energyUseRecord.get('StnryAssetEnvrSrcId');
                } else if (objectType == 'VehicleAssetEnrgyUse') {
                    sourceId = (Id) energyUseRecord.get('VehicleAssetEmssnSrcId');
                }
                
                if (sourceId == null) {
                    result.success = false;
                    result.errorMessage = 'Emission source ID not found';
                    results.add(result);
                    continue;
                }
                
                // Find or create carbon footprint record
                SObject carbonFootprint = findOrCreateCarbonFootprint(objectType, sourceId, quarter, year, energyUseRecord);
                
                // Aggregate consumption from all EUR records for this quarter
                Decimal totalConsumption = aggregateConsumption(objectType, sourceId, quarter, year);
                
                // Update carbon footprint with aggregated values
                updateCarbonFootprint(carbonFootprint, totalConsumption, energyUseRecord);
                
                result.success = true;
                result.carbonFootprintId = carbonFootprint.Id;
                results.add(result);
                
            } catch (Exception e) {
                result.success = false;
                result.errorMessage = e.getMessage();
                results.add(result);
            }
        }
        
        return results;
    }
    
    /**
     * Determine quarter from date
     */
    public static String determineQuarter(Date endDate) {
        Integer month = endDate.month();
        if (month <= 3) return 'Q1';
        if (month <= 6) return 'Q2';
        if (month <= 9) return 'Q3';
        return 'Q4';
    }
    
    /**
     * Find or create carbon footprint record for the quarter
     */
    private static SObject findOrCreateCarbonFootprint(String objectType, Id sourceId, String quarter, Integer year, SObject energyUseRecord) {
        String cfrObjectType = '';
        String sourceFieldName = '';
        
        if (objectType == 'StnryAssetEnrgyUse') {
            cfrObjectType = 'StnryAssetCrbnFtprnt';
            sourceFieldName = 'StnryAssetEnvrSrcId';
        } else if (objectType == 'VehicleAssetEnrgyUse') {
            cfrObjectType = 'VehicleAssetCrbnFtprnt';
            sourceFieldName = 'VehicleAssetEmssnSrcId';
        }
        
        // Try to find existing quarterly CFR record
        String query = 'SELECT Id, Quarter__c, ReportingYear FROM ' + cfrObjectType + 
                      ' WHERE ' + sourceFieldName + ' = :sourceId' +
                      ' AND Quarter__c = :quarter' +
                      ' AND ReportingYear = :yearString LIMIT 1';
        
        String yearString = String.valueOf(year);
        List<SObject> existingRecords = Database.query(query);
        
        if (!existingRecords.isEmpty()) {
            return existingRecords[0];
        }
        
        // Create new quarterly CFR record
        SObject newCFR = Schema.getGlobalDescribe().get(cfrObjectType).newSObject();
        newCFR.put(sourceFieldName, sourceId);
        newCFR.put('Quarter__c', quarter);
        newCFR.put('ReportingYear', yearString);
        newCFR.put('Is_Quarterly_Record__c', true);
        
        // Set Account if available from energy use record
        if (energyUseRecord.getSObjectType().getDescribe().fields.getMap().containsKey('AccountId')) {
            Id accountId = (Id) energyUseRecord.get('AccountId');
            if (accountId != null) {
                newCFR.put('AccountNameId', accountId);
            }
        }
        
        // Set start and end dates for quarter
        Date quarterStart = getQuarterStartDate(quarter, year);
        Date quarterEnd = getQuarterEndDate(quarter, year);
        newCFR.put('StartDate', quarterStart);
        newCFR.put('EndDate', quarterEnd);
        
        insert newCFR;
        return newCFR;
    }
    
    /**
     * Aggregate consumption from all Energy Use records for the quarter.
     * Uses EndDate for quarter matching (no Quarter__c dependency on EUR).
     */
    private static Decimal aggregateConsumption(String objectType, Id sourceId, String quarter, Integer year) {
        String sourceFieldName = '';
        String selectFields = '';
        if (objectType == 'StnryAssetEnrgyUse') {
            sourceFieldName = 'StnryAssetEnvrSrcId';
            selectFields = 'FinalEnergyConsumption, TotalFuelConsumptionInKwh, FuelConsumptionInKwh, FuelConsumption';
        } else if (objectType == 'VehicleAssetEnrgyUse') {
            sourceFieldName = 'VehicleAssetEmssnSrcId';
            selectFields = 'FuelConsumption, TotalFuelConsumptionInGal, TotalFuelConsumptionInLiter';
        } else {
            return 0;
        }
        
        Date quarterStart = getQuarterStartDate(quarter, year);
        Date quarterEnd = getQuarterEndDate(quarter, year);
        
        String query = 'SELECT ' + selectFields + ' FROM ' + objectType +
                      ' WHERE ' + sourceFieldName + ' = :sourceId' +
                      ' AND EndDate >= :quarterStart AND EndDate <= :quarterEnd';
        
        List<SObject> eurRecords = Database.query(query);
        
        Decimal total = 0;
        for (SObject eur : eurRecords) {
            Decimal consumption = getConsumptionValue(eur, objectType);
            if (consumption != null && consumption > 0) {
                total += consumption;
            }
        }
        
        return total;
    }
    
    /**
     * Extract consumption value from Energy Use record.
     * StnryAssetEnrgyUse: kWh from FinalEnergyConsumption, TotalFuelConsumptionInKwh, FuelConsumptionInKwh, FuelConsumption.
     * VehicleAssetEnrgyUse: FuelConsumption (unit varies) or TotalFuelConsumptionInLiter.
     */
    private static Decimal getConsumptionValue(SObject eur, String objectType) {
        if (objectType == 'StnryAssetEnrgyUse') {
            if (eur.get('FinalEnergyConsumption') != null) return (Decimal) eur.get('FinalEnergyConsumption');
            if (eur.get('TotalFuelConsumptionInKwh') != null) return (Decimal) eur.get('TotalFuelConsumptionInKwh');
            if (eur.get('FuelConsumptionInKwh') != null) return (Decimal) eur.get('FuelConsumptionInKwh');
            if (eur.get('FuelConsumption') != null) return (Decimal) eur.get('FuelConsumption');
        } else if (objectType == 'VehicleAssetEnrgyUse') {
            if (eur.get('FuelConsumption') != null) return (Decimal) eur.get('FuelConsumption');
            if (eur.get('TotalFuelConsumptionInLiter') != null) return (Decimal) eur.get('TotalFuelConsumptionInLiter');
            if (eur.get('TotalFuelConsumptionInGal') != null) return (Decimal) eur.get('TotalFuelConsumptionInGal');
        }
        return null;
    }
    
    /**
     * Update carbon footprint record with aggregated values
     */
    private static void updateCarbonFootprint(SObject carbonFootprint, Decimal totalConsumption, SObject energyUseRecord) {
        // Update consumption field (field name may vary by object)
        String consumptionField = 'TotEnergyConsumptionInKwh';
        if (carbonFootprint.getSObjectType().getDescribe().fields.getMap().containsKey(consumptionField)) {
            carbonFootprint.put(consumptionField, totalConsumption);
        }
        
        // Note: Emissions calculation should be handled by NZC's calculation engine
        // This method just updates consumption values
        
        update carbonFootprint;
    }
    
    /**
     * Get quarter start date
     */
    private static Date getQuarterStartDate(String quarter, Integer year) {
        if (quarter == 'Q1') return Date.newInstance(year, 1, 1);
        if (quarter == 'Q2') return Date.newInstance(year, 4, 1);
        if (quarter == 'Q3') return Date.newInstance(year, 7, 1);
        return Date.newInstance(year, 10, 1);
    }
    
    /**
     * Get quarter end date
     */
    private static Date getQuarterEndDate(String quarter, Integer year) {
        if (quarter == 'Q1') return Date.newInstance(year, 3, 31);
        if (quarter == 'Q2') return Date.newInstance(year, 6, 30);
        if (quarter == 'Q3') return Date.newInstance(year, 9, 30);
        return Date.newInstance(year, 12, 31);
    }
    
    /**
     * Request wrapper for InvocableMethod
     */
    public class Request {
        @InvocableVariable(label='Energy Use Record' required=true)
        public SObject energyUseRecord;
    }
    
    /**
     * Result wrapper for InvocableMethod
     */
    public class Result {
        @InvocableVariable
        public Boolean success;
        
        @InvocableVariable
        public String errorMessage;
        
        @InvocableVariable
        public Id carbonFootprintId;
    }
}
