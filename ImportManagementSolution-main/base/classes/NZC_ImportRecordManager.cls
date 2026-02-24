/**
 * Created by mverigin on 12/6/22.
 */

public with sharing class NZC_ImportRecordManager {

    @TestVisible
    private Map<Id, ImportRecord__c> importRecordsMap;
    @TestVisible
    private Map<Id, String> errorMap;
    @TestVisible
    private Boolean runRecordDelete = true;
    @TestVisible
    private List<ImportRecord__c> sourceRecords;

    public NZC_ImportRecordManager() {
        this(new List<ImportRecord__c>());
    }

    public NZC_ImportRecordManager(List<ImportRecord__c> importRecords) {
        // if we are in Update trigger context, clone records so that in memory unit conversions
        // do not try to get saved to database

        List<ImportRecord__c> clonedRecords = importRecords;

        if (Trigger.isExecuting && (Trigger.isUpdate && Trigger.isBefore)) {
            clonedRecords = new List<ImportRecord__c>();

            for (ImportRecord__c r : importRecords) {
                clonedRecords.add(r.clone(true));
            }
            sourceRecords = importRecords;
        }

        importRecordsMap = new Map<Id, ImportRecord__c>(clonedRecords);
    }

    public void loadImportRecords(List<ImportRecord__c> importRecords) {
        Map<Id, ImportRecord__c> mapOfRecords = new Map<Id, ImportRecord__c>(importRecords);
        importRecordsMap.putAll(mapOfRecords);
    }

    public void SetDoNotDeletePreviousRecords() {
        runRecordDelete = false;
    }

    public void deleteEURRecords() {
        NZC_ImportRecordService.deleteImportRecordEURRecords(importRecordsMap);
    }

    public void process() {
        if (runRecordDelete) {
            deleteEURRecords();
        }

        // create new EUR records
        Map<Id, String> errorsGenerated = NZC_ImportRecordService.createAndInsertEURRecords(importRecordsMap.values());

        NZC_Logging.log('starting import record updates');
        // if we have source records use those for updates because they are un modified
        if (sourceRecords == null) {
            NZC_Logging.log('updating non cloned records');
            NZC_ImportRecordService.attachErrorRemoveProcessFlag(importRecordsMap.keySet(), errorsGenerated);
        }
        else {
            NZC_Logging.log('updating in memory only for update trigger');
            NZC_ImportRecordService.attachErrorRemoveProcessFlag(sourceRecords, errorsGenerated, false);
        }
    }

    public static void handleImportDeleteTrigger(List<ImportRecord__c> deletedRecords) {
        NZC_ImportRecordManager deleteHandler = new NZC_ImportRecordManager();
        deleteHandler.loadImportRecords(deletedRecords);
        deleteHandler.deleteEURRecords();
    }

    public static void handleRecordAfterInsert(List<ImportRecord__c> insertedRecords) {
        // force update onto records so they process in before update context and have Ids
        List<ImportRecord__c> updates = new List<ImportRecord__c>();
        for (ImportRecord__c record : insertedRecords) {
            updates.add(new ImportRecord__c(Id = record.Id));
        }
        if (!updates.isEmpty()) update updates;
    }
}