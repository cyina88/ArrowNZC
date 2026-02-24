trigger NZC_ImportRecordTrigger on ImportRecord__c (before insert, after insert, before update, after update, before delete) {

    if (Trigger.isAfter && Trigger.isInsert && NZC_ImportCustomSettings.doTriggerOnInsert) {
        // temporarily set update trigger to true to process records just inserted
        NZC_ImportCustomSettings.doTriggerOnUpdate = true;
        NZC_ImportRecordManager.handleRecordAfterInsert(Trigger.new);
        NZC_Logging.log('end insert trigger');
    }

    if (Trigger.isBefore && Trigger.isUpdate && NZC_ImportCustomSettings.doTriggerOnUpdate) {
        NZC_Logging.log('firing from update trigger');
        NZC_ImportRecordManager importProcess = new NZC_ImportRecordManager(screenRecordsWithoutProcessFlag(Trigger.new));
        importProcess.process();
        NZC_Logging.log('update trigger complete');
    }

    if (Trigger.isBefore && Trigger.isDelete && NZC_ImportCustomSettings.doTriggerOnDelete) {
        NZC_Logging.log('firing from delete trigger');
        NZC_ImportRecordManager.handleImportDeleteTrigger(Trigger.old);
        NZC_Logging.log('delete trigger complete');
    }

    private static List<ImportRecord__c> screenRecordsWithoutProcessFlag(List<ImportRecord__c> sourceRecords) {
        List<ImportRecord__c> screenedRecords = new List<ImportRecord__c>();

        for (ImportRecord__c record : sourceRecords) {
            if (record.ShouldProcessImportRecord__c) {
                screenedRecords.add(record);
            }
        }

        return screenedRecords;
    }
}