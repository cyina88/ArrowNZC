/**
 * Created by mverigin on 12/6/22.
 */

public with sharing class NZC_ImportRecordService {
    public class EURCreationException extends Exception {}

    public static void deleteImportRecordEURRecords(Map<Id, ImportRecord__c> importRecordsMap) {
        // no try catch statement to intentionally block failed deletes from completing
        NZC_Logging.log('starting delete process');
        List<SObject> recordsToDelete = new List<SObject>();
        Set<String> deleteObjectNames = extractObjectsToDelete(importRecordsMap);

        recordsToDelete.addAll(NZC_ImportRecordDataGateway.dynamicRelatedRecordDelete(deleteObjectNames, importRecordsMap.keySet()));
        NZC_Logging.log('records to delete', recordsToDelete.size());
        NZC_ImportRecordDataGateway.deleteEnergyUseRecords(recordsToDelete);
        NZC_Logging.log('delete process complete');
    }

    public static Map<Id, String> createAndInsertEURRecords(List<ImportRecord__c> importRecordsList) {
        List<SObject> newEURRecordsList = new List<SObject>();
        Map<Id, String> errorsCreated = new Map<Id, String>();
        Map<String, String> assetNameMap = getAssetNames(importRecordsList);

        NZC_CalendarSplitting energyUsePeriodSplit = new NZC_CalendarSplitting(importRecordsList);
        energyUsePeriodSplit.setDateFieldNames(NZC_ImportRecordConstants.FIELD_IMPORT_START_DATE, NZC_ImportRecordConstants.FIELD_IMPORT_END_DATE);

        try {
            energyUsePeriodSplit.findGaps();
        } catch (Exception e) {
            NZC_Logging.log(NZC_ImportRecordConstants.ERROR_GAP_FINDING);
        }

        for (Integer i = 0; i < importRecordsList.size(); i++) {
            ImportRecord__c importRecord = importRecordsList[i];
            try {
                //get metadata settings type
                ConsumptionSetting__mdt consumptionSetting = fetchConsumptionSetting(importRecord.ConsumptionSettingType__c);
                // unit convert
                convertUnits((SObject)importRecord, NZC_ConsumptionSettingsMTD.getUnitConversions(consumptionSetting.Id));
                // split bill into EUR records with asset name based on fiscal period buckets found earlier
                List<SObject> newEURRecords = createNewEurRecords(importRecord, energyUsePeriodSplit.gapsFound[i], consumptionSetting, assetNameMap.get(importRecord.SrcId__c));
                // add general fields and any mapping fields
                stampGeneralInfoAndMappings(newEURRecords, importRecord, consumptionSetting);
                newEURRecordsList.addAll(newEURRecords);

            } catch (Exception e) {
                NZC_Logging.log('Error processing', e.getMessage());
                errorsCreated.put(importRecord.Id, e.getMessage());
            }
        }

        // chunk sort the new records to prevent errors
        newEURRecordsList = NZC_ImportUtils.chunkSortRecords(newEURRecordsList);
        // insert new EU records
        errorsCreated.putAll(NZC_ImportRecordDataGateway.insertGeneratedEURRecords(newEURRecordsList));

        // send any errors back
        return errorsCreated;
    }

    private static Map<String, String> getAssetNames(List<ImportRecord__c> importRecordsList) {
        Map<String, String> assetNameMap = new Map<String, String>();
        Set<String> extractedAssetIds = new Set<String>();

        for (ImportRecord__c importRecord : importRecordsList) {
            extractedAssetIds.add(importRecord.SrcId__c);
        }

        if (extractedAssetIds.size() > 0) {
            assetNameMap.putAll(NZC_ImportRecordDataGateway.getScope3EmssnSrcName(extractedAssetIds));
            assetNameMap.putAll(NZC_ImportRecordDataGateway.getVehicleAssetEmssnSrcName(extractedAssetIds));
            assetNameMap.putAll(NZC_ImportRecordDataGateway.getStnryAssetEnvrSrcName(extractedAssetIds));
            assetNameMap.putAll(NZC_ImportRecordDataGateway.getScope3PcmtSummaryName(extractedAssetIds));
        }

        return assetNameMap;
    }

    private static ConsumptionSetting__mdt fetchConsumptionSetting(String consumptionType) {
        ConsumptionSetting__mdt setting;

        if (String.isBlank(consumptionType)) {
            throw new EURCreationException(NZC_ImportRecordConstants.ERROR_NO_CONSUMPTION);
        }

        setting = NZC_ConsumptionSettingsMTD.consumptionSettings.get(consumptionType.toUpperCase());

        if (setting == null) {
            throw new EURCreationException(NZC_ImportRecordConstants.ERROR_NO_CONSUMPTION_MTD);
        }

        return setting;
    }

    public static void stampGeneralInfoAndMappings(List<SObject> newEURRecords, ImportRecord__c importRecord, ConsumptionSetting__mdt setting) {
        Boolean isProcurement = setting.EURObjType__c == NZC_ImportRecordConstants.EUR_OBJNAME_PROCUREMENT;
        Decimal dailyConsumptionAmount = generateBillingAverage(importRecord, NZC_ImportRecordConstants.FIELD_IMPORT_CONSUMPTION_VALUE, isProcurement);
        Decimal dailyDistanceAmount = generateBillingAverage(importRecord, NZC_ImportRecordConstants.FIELD_IMPORT_DISTANCE_VALUE, isProcurement);

        for (SObject newEUR: newEURRecords) {
            // stamp billing amounts
            NZC_Logging.log('stamping billing intervals');
            stampBillingInterval(newEUR, dailyConsumptionAmount, setting.ConsumptionValuefieldName__c, isProcurement);
            stampBillingInterval(newEUR, dailyDistanceAmount, setting.DistanceValueFieldName__c, isProcurement);

            // stamp fueltype if populated applicable to object
            if (shouldStampFuelType(setting.EURObjType__c)) {
                NZC_Logging.log('stamping Activity type');
                mapSingleField(NZC_ImportRecordConstants.FIELD_IMPORT_FUELTYPE, NZC_ImportRecordConstants.EUR_FUEL_TYPE_LOOKUP_MAP.get(setting.EURObjType__c), importRecord, newEUR, null);
            }

            // stamp required lookup
            NZC_Logging.log('stamping asset Id');
            attachAssetId(newEUR, importRecord, setting);

            // stamp unit fields
            NZC_Logging.log('stamping consumption unit fields');
            mapSingleField(NZC_ImportRecordConstants.FIELD_IMPORT_CONSUMPTION_UNIT, setting.ConsumptionUnitFieldName__c, importRecord, newEUR, null);
            mapSingleField(NZC_ImportRecordConstants.FIELD_IMPORT_DISTANCE_UNIT, setting.DistanceUnitFieldName__c, importRecord, newEUR, null);

            // stamp non derated fields
            NZC_Logging.log('stamping non derated fields');
            mapSingleField(NZC_ImportRecordConstants.FIELD_ADDITIONAL_CONSUMPTION_VALUE, setting.AdditionalConsumptionValuefieldName__c, importRecord, newEUR, null);
            mapSingleField(NZC_ImportRecordConstants.FIELD_ADDITIONAL_CONSUMPTION_UNIT, setting.AdditionalConsumptionUnitFieldName__c, importRecord, newEUR, null);

            // stamp additional required field from settings
            NZC_Logging.log('stamping additional fields');
            mapSingleField(setting.AdtlReqFieldNameSource__c, setting.AdtlReqFieldNameDestination__c, importRecord, newEUR, null);

            // map general settings for object type
            mapMultipleFields(importRecord, newEUR, NZC_ConsumptionSettingsMTD.getObjectConsumptionMapping(setting.EURObjType__c));

            // map additional required fields from mapper mtd
            mapMultipleFields(importRecord, newEUR, NZC_ConsumptionSettingsMTD.getConsumptionMapping(String.valueOf(setting.Id)));
        }
    }

    private static List<SObject> createNewEurRecords(ImportRecord__c importRecord, List<NZC_CalendarSplitting.dateWrapper> gapList, ConsumptionSetting__mdt consumptionSetting, String assetName) {
        List<SObject> newChildObjects = new List<SObject>();

        if (NZC_ImportCustomSettings.doSplitRecords && consumptionSetting.EURObjType__c != NZC_ImportRecordConstants.EUR_OBJNAME_PROCUREMENT) {
            if (importRecord.StartDate__c > importRecord.EndDate__c) {
                throw new EURCreationException(NZC_ImportRecordConstants.ERROR_START_DATE_AFTER_END_DATE);
            }
            newChildObjects.addAll(splitBillIntoIncrements(gapList, importRecord, assetName, consumptionSetting));
        } else {
            // create one child record
            newChildObjects.add(populateFieldsAndCreateRecord(
                    importRecord.StartDate__c, importRecord.EndDate__c, assetName,
                    consumptionSetting.ExternalIdFieldName__c, importRecord,
                    consumptionSetting.EURObjType__c, gapList[0].periodName));
        }

        return newChildObjects;
    }

    private static List<SObject> splitBillIntoIncrements(List<NZC_CalendarSplitting.dateWrapper> gapList, ImportRecord__c importRecord, String assetName, ConsumptionSetting__mdt consumptionSetting) {
        List<SObject> splitRecords = new List<SObject>();

        for (NZC_CalendarSplitting.dateWrapper dateBoundary : gapList) {
            splitRecords.add(populateFieldsAndCreateRecord(
                    dateBoundary.startDate, dateBoundary.endDate, assetName,
                    consumptionSetting.ExternalIdFieldName__c, importRecord,
                    consumptionSetting.EURObjType__c, dateBoundary.periodName));
        }

        return splitRecords;
    }

    private static SObject populateFieldsAndCreateRecord(Date startDate, Date endDate, String name, String externalIdFieldName, ImportRecord__c importRecord, String objectType, String fiscalPeriod) {
        Map<String, Object> fieldsToPopulate = createFieldsMap(startDate, endDate,
                getAssetAltNameIfExternalId(name, externalIdFieldName, (SObject)importRecord)
                , importRecord, objectType == NZC_ImportRecordConstants.EUR_OBJNAME_PROCUREMENT, fiscalPeriod);
        SObject consumptionRecord = new NZC_DynamicSobject(objectType, fieldsToPopulate).returnObject();
        return consumptionRecord;
    }

    private static String getAssetAltNameIfExternalId(String currentAssetName, String externalIdField ,SObject importRecord) {
        if (String.isBlank(currentAssetName) && String.isNotBlank(externalIdField)) {
            currentAssetName = (String) importRecord.get(NZC_ImportRecordConstants.FIELD_IMPORT_SRCID);
        }
        NZC_Logging.log('asset name being used', currentAssetName);
        return currentAssetName;
    }

    private static void stampBillingInterval(SObject newEURRecord, Decimal intervalMultiplier, String fieldName) {
        stampBillingInterval(newEURRecord, intervalMultiplier, fieldName, false);
    }

    private static void stampBillingInterval(SObject newEURRecord, Decimal intervalMultiplier, String fieldName, Boolean isProcurement) {
        Date startDate = isProcurement?
                (Date) newEURRecord.get(NZC_ImportRecordConstants.FIELD_PCMT_SPEND_DATE) : (Date) newEURRecord.get(NZC_ImportRecordConstants.FIELD_EUR_START_DATE);
        // procurement is not derated
        Integer daysInBetween = isProcurement? 1 : startDate.daysBetween((Date) newEURRecord.get(NZC_ImportRecordConstants.FIELD_EUR_END_DATE)) + 1;
        if(daysInBetween != null && daysInBetween != 0 && String.isNotBlank(fieldName)){
            newEURRecord.put(fieldName, intervalMultiplier * daysInBetween);
        }
    }

    private static Map<String, Object> createFieldsMap(Date startDate, Date endDate, String assetName, ImportRecord__c importRecord, Boolean isProcurement, String fiscalPeriod) {
        String startDateString = startDate.format();
        String endDateString = '';
        if (endDate != null) {
            endDateString = endDate.format();
        }
        String thisName =  startDateString;

        if(thisName != null && endDateString!= null) {thisName = thisName +'-'+ endDateString;}
        thisName = concatenateName(thisName, importRecord.ConsumptionSettingType__c);
        thisName = concatenateName(thisName, assetName);
        if(thisName.length()>80){
            thisName = thisName.substring(0,80);
        }

        Map<String, Object> fieldMap = new Map<String, Object>();

        if (isProcurement) {
            // procurement item only has start date
            fieldMap.put(NZC_ImportRecordConstants.FIELD_PCMT_SPEND_DATE, startDate);
        }
        else {
            // normal energy use has start and end date
            fieldMap.put(NZC_ImportRecordConstants.FIELD_EUR_START_DATE, startDate);
            fieldMap.put(NZC_ImportRecordConstants.FIELD_EUR_END_DATE, endDate);
        }
        fieldMap.put(NZC_ImportRecordConstants.FIELD_EUR_IMPORT_RECORD, importRecord.Id);
        fieldMap.put(NZC_ImportRecordConstants.FIELD_EUR_NAME, thisName);
        if (String.isNotBlank(fiscalPeriod)) {
            fieldMap.put(NZC_ImportRecordConstants.FIELD_EUR_FISCAL_PERIOD, fiscalPeriod);
        }

        return fieldMap;
    }

    private static Boolean shouldStampFuelType(String objectType) {
        Boolean result = NZC_ImportRecordConstants.EUR_TYPES_WITH_FUELTYPE.contains(objectType);
        return result;
    }

    private static void mapMultipleFields(ImportRecord__c importRecord, SObject newRecord, List<ConsumptionMapping__mdt> mappingRules) {
        NZC_Logging.log('stamping manually mapped fields, rules applied:', mappingRules.size());
        for (ConsumptionMapping__mdt mappingRule : mappingRules) {
            mapSingleField(mappingRule.FromName__c, mappingRule.TooName__c, importRecord, newRecord, mappingRule.Default__c);
        }
    }

    private static void mapMultipleFields(ImportRecord__c importRecord, SObject newRecord, List<ConsumptionGeneralMapping__mdt> generalMappingRules) {
        NZC_Logging.log('stamping general object mapped fields, rules applied:', generalMappingRules.size());
        for (ConsumptionGeneralMapping__mdt mappingRule : generalMappingRules) {
            mapSingleField(mappingRule.SourceFieldName__c, mappingRule.DestinationField__c, importRecord, newRecord, null);
        }
    }

    private static void mapSingleField(String fromFieldName, String toFieldName, ImportRecord__c importRecord, SObject newRecord, String defaultValue) {
        if (String.isNotBlank(toFieldName)) {
            if (String.isNotBlank(fromFieldName) && importRecord.get(fromFieldName) != null) {
                // map field
                newRecord.put(toFieldName, importRecord.get(fromFieldName));
            }else if (defaultValue != null) {
                // use default value
                newRecord.put(toFieldName, defaultValue);
            }
        }
    }

    public static Decimal generateBillingAverage(ImportRecord__c importRecord, String fieldName) {
        return generateBillingAverage(importRecord, fieldName, false);
    }

    public static Decimal generateBillingAverage(ImportRecord__c importRecord, String fieldName, Boolean isProcurement) {
        Decimal dailyAmt = 0;
        if(importRecord.get(fieldName) != null && importRecord.get(fieldName) != 0){
            Integer totalUsageDays = 1;
            if (!isProcurement) totalUsageDays = importRecord.StartDate__c.daysBetween(importRecord.EndDate__c) + 1;
            dailyAmt = (Decimal) importRecord.get(fieldName) / totalUsageDays;
        }
        return dailyAmt;
    }

    private static String concatenateName(String baseName, String nameToConcatenate){
        if(baseName != null && nameToConcatenate != null){
            if(baseName.length() < 80 ){
                Integer remainingLength = 80 - baseName.length();
                if(remainingLength > nameToConcatenate.length()){
                    baseName = nameToConcatenate + '-' + baseName;
                }else{
                    baseName = nameToConcatenate.substring(0, remainingLength - 1) + '-' + baseName;
                }
            }
        }
        return baseName;
    }

    private static void convertUnits(SObject baseRecord, List<ConsumptionUnitConversion__mdt> conversions) {
        if (conversions != null && conversions.size() > 0) {
            for(ConsumptionUnitConversion__mdt conversion : conversions) {
                NZC_Logging.log('unit conversion', conversion);
                Boolean canConvert = baseRecord.get(conversion.Source_unit_field_name__c) != null
                        && ((String)baseRecord.get(conversion.Source_unit_field_name__c)).toUpperCase() != conversion.Allowed_unit__c.toUpperCase();
                if (canConvert) {
                    NZC_Logging.log('Base value', baseRecord.get(conversion.Source_value_field_name__c));
                    Decimal convertedValue = NZC_UnitConversionUtil.convertUnits(
                            (Decimal)baseRecord.get(conversion.Source_value_field_name__c)
                            ,(String)baseRecord.get(conversion.Source_unit_field_name__c)
                            ,conversion.Allowed_unit__c);
                    NZC_Logging.log('converted value', convertedValue);
                    if (convertedValue != null) {
                        baseRecord.put(conversion.Source_value_field_name__c, convertedValue);
                        baseRecord.put(conversion.Source_unit_field_name__c, conversion.Allowed_unit__c);
                    }
                }
            }
        }
    }

    @TestVisible
    private static void attachAssetId(SObject newEurRecord, ImportRecord__c importRecord, ConsumptionSetting__mdt setting) {
        String assetIdFieldName = NZC_ImportRecordConstants.EUR_SRC_LOOKUP_MAP.get(setting.EURObjType__c);
        if (String.isNotBlank(setting.ExternalIdFieldName__c)) {
            NZC_Logging.log('Using externalId',setting.ExternalIdFieldName__c);
            // data coming in with external Id use that instead.
            String assetObjectName = assetIdFieldName.replace(NZC_ImportRecordConstants.FIELD_IMPORT_ID, '');
            SObject externalIdLookup = new NZC_DynamicSobject(assetObjectName, new Map<String, Object>{
                            setting.ExternalIdFieldName__c => (String) importRecord.get(NZC_ImportRecordConstants.FIELD_IMPORT_SRCID)
                    }).returnObject();
            // add external Id lookup
            getAroundSalesforceExternalIdLimits(newEurRecord, externalIdLookup);
        } else {
            NZC_Logging.log('using asset record Id');
            mapSingleField(NZC_ImportRecordConstants.FIELD_IMPORT_SRCID, assetIdFieldName, importRecord, newEurRecord, null);
        }
    }

    private static void getAroundSalesforceExternalIdLimits(SObject newEnergyUse, SObject externalIdRefernce) {
        // sobject does not support attaching a reference object so it needs to be cast explicitly
        String externalLookupObject = NZC_ImportUtils.getSObjectNameFromRecord(externalIdRefernce);
        newEnergyUse.putSObject(externalLookupObject, externalIdRefernce);
    }

    public static void attachErrorRemoveProcessFlag(List<ImportRecord__c> importRecords, Map<Id, String> errorMap) {
        attachErrorRemoveProcessFlag(importRecords, errorMap, true);
    }

    public static void attachErrorRemoveProcessFlag(Set<Id> importRecordIds, Map<Id, String> errorMap) {
        List<ImportRecord__c> importList = new List<ImportRecord__c>();
        for (Id i : importRecordIds) {
            importList.add( new ImportRecord__c(Id = i));
        }
        attachErrorRemoveProcessFlag(importList, errorMap);
    }

    public static void attachErrorRemoveProcessFlag(List<ImportRecord__c> importRecords, Map<Id, String> errorMap, Boolean doUpdate) {
        try {
            for (ImportRecord__c record : importRecords) {
                record.ShouldProcessImportRecord__c = false;
                record.CreationErrors__c = null;
                if (errorMap.containsKey(record.Id)) {
                    if (String.valueOf(errorMap.get(record.Id)).length() > 255) {
                        errorMap.put(record.Id, String.valueOf(errorMap.get(record.Id)).substring(0,255));
                    }
                    record.CreationErrors__c = errorMap.get(record.Id);

                    record.ShouldProcessImportRecord__c = true;
                }
            }

            if (doUpdate) {
                NZC_ImportRecordDataGateway.updateImportRecords(importRecords);
            }

        } catch (Exception e) {
            NZC_Logging.log('error attaching errors', e.getMessage());
        }
    }

    public static Set<String> extractObjectsToDelete(Map<Id, ImportRecord__c> importRecordsMap) {
        Set<String> objectNames = new Set<String>();
        Set<String> settingNames = new Set<String>();

        for (ImportRecord__c record : importRecordsMap.values()) {
            if (String.isNotBlank(record.ConsumptionSettingType__c)) {
                settingNames.add(record.ConsumptionSettingType__c);
            }
        }

        for (String setting : settingNames) {
            try {
                ConsumptionSetting__mdt consumptionSetting = fetchConsumptionSetting(setting);
                if (consumptionSetting != null && String.isNotBlank(consumptionSetting.EURObjType__c)) {
                    objectNames.add(consumptionSetting.EURObjType__c);
                }
            } catch (Exception e ) {
                NZC_Logging.log('Error getting MTD for delete call', e.getMessage());
            }

        }

        return objectNames;
    }
}