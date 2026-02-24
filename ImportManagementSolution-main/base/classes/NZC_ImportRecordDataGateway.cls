/**
 * Created by mverigin on 12/6/22.
 */

public with sharing class NZC_ImportRecordDataGateway {

    public static void deleteEnergyUseRecords(List<SObject> recordsToDelete) {
        NZC_Logging.log('start deleteEnergyUseRecords ' + recordsToDelete.size());
        delete recordsToDelete;
        NZC_Logging.log('records deleted');
    }

    public static List<SObject> dynamicRelatedRecordDelete(Set<String> objectNames, Set<Id> importIds) {
        List<SObject> returnRecordsList = new List<SObject>();

        for (String objectName : objectNames) {
            returnRecordsList.addAll(dynamicRelatedRecordDelete(objectName, importIds));
        }
        return returnRecordsList;
    }

    public static List<SObject> dynamicRelatedRecordDelete(String objectName, Set<Id> importIds) {
        try {
            NZC_Logging.log('dynamically getting', objectName);
            String query = 'SELECT Id, ImportRecord__c FROM '+objectName+' WHERE ImportRecord__c IN: importIds';
            return Database.query(query);
        } catch (Exception e) {
            NZC_Logging.log('failed to get object', e.getMessage());
            return new List<SObject>();
        }
    }

    public static Map<String, String> getScope3EmssnSrcName(Set<String> assetIds) {
        Map<String, String> foundNames = new Map<String, String>();

        for (Scope3EmssnSrc emssnSrc : [
                SELECT Id, Name
                FROM Scope3EmssnSrc
                WHERE Id IN: assetIds
        ]) {
            foundNames.put(emssnSrc.Id, emssnSrc.Name);
        }

        return foundNames;
    }

    public static Map<String, String> getVehicleAssetEmssnSrcName(Set<String> assetIds) {
        Map<String, String> foundNames = new Map<String, String>();

        for (VehicleAssetEmssnSrc emssnSrc : [
                SELECT Id, Name
                FROM VehicleAssetEmssnSrc
                WHERE Id IN: assetIds
        ]) {
            foundNames.put(emssnSrc.Id, emssnSrc.Name);
        }

        return foundNames;
    }

    public static Map<String, String> getScope3PcmtSummaryName(Set<String> assetIds) {
        Map<String, String> foundNames = new Map<String, String>();

        for (Scope3PcmtSummary emssnSrc : [
                SELECT Id, Name
                FROM Scope3PcmtSummary
                WHERE Id IN: assetIds
        ]) {
            foundNames.put(emssnSrc.Id, emssnSrc.Name);
        }

        return foundNames;
    }

    public static Map<String, String> getStnryAssetEnvrSrcName(Set<String> assetIds) {
        Map<String, String> foundNames = new Map<String, String>();

        for (StnryAssetEnvrSrc emssnSrc : [
                SELECT Id, Name
                FROM StnryAssetEnvrSrc
                WHERE Id IN: assetIds
        ]) {
            foundNames.put(emssnSrc.Id, emssnSrc.Name);
        }

        return foundNames;
    }

    public static Map<Id, String> insertGeneratedEURRecords(List<SObject> newEURRecords) {
        NZC_Logging.log('inserting energy use records');
        if (newEURRecords.size() > 0) {
            NZC_Logging.log('first record', newEURRecords.get(0));
        }
        Map<Id, String> errorMap = new Map<Id, String>();

        List<Database.SaveResult> results = Database.insert(newEURRecords, false);
        NZC_Logging.log('records inserted', results.size());
        for (Integer i = 0; i < results.size() && i < newEURRecords.size(); i++) {
            Database.SaveResult savedEUR = results.get(i);
            if (!savedEUR.isSuccess()) {
                NZC_Logging.log('record error', savedEUR.getErrors());
                Database.Error error = savedEUR.getErrors().get(0);
                errorMap.put((Id)newEURRecords.get(i).get(NZC_ImportRecordConstants.FIELD_EUR_IMPORT_RECORD), error.getMessage());
            }
        }

        return errorMap;
    }

    public static List<ImportRecord__c> updateImportRecords(List<ImportRecord__c> importRecordUpdates) {
        update importRecordUpdates;
        NZC_Logging.log('DML import records', importRecordUpdates.size());
        return importRecordUpdates;
    }

}