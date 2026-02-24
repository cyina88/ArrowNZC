/**
 * Created by mverigin on 12/15/22.
 */

public with sharing class NZC_ImportRecordBatch implements Database.Batchable<SObject>, Database.Stateful {

    private Integer recordsWithErrorStart = 0;
    private Integer estimatedRecordCount = 0;

    public Database.QueryLocator start(Database.BatchableContext BC){
        List<String> fieldsToQuery = new List<String>{'Id'};
        
        Map<String, SObjectField> fieldMap = ImportRecord__c.SObjectType.getDescribe().fields.getMap();
        for (String s : fieldMap.keySet()) {
            if (fieldMap.get(s).getDescribe().isCustom()) {
                fieldsToQuery.add(s);
            }
        }

        recordsWithErrorStart =  [SELECT COUNT() FROM ImportRecord__c WHERE CreationErrors__c != NULL];
        estimatedRecordCount =  [SELECT COUNT() FROM ImportRecord__c WHERE ShouldProcessImportRecord__c = TRUE];

        String query = 'SELECT '+ String.join(fieldsToQuery, ',') +' FROM ImportRecord__c WHERE ShouldProcessImportRecord__c = TRUE ORDER BY ConsumptionSettingType__c';
        return Database.getQueryLocator(query);
    }

    public void execute(Database.BatchableContext BC, List<SObject> scope){
        NZC_ImportRecordManager importProcess = new NZC_ImportRecordManager((List<ImportRecord__c>) scope);
        importProcess.process();
    }

    public void finish(Database.BatchableContext BC) {
        Integer totalErrorsAfter = [SELECT COUNT() FROM ImportRecord__c WHERE CreationErrors__c != NULL];

        Integer totalDataErrors = totalErrorsAfter - recordsWithErrorStart;

        AsyncApexJob jobInfo = [
                SELECT Id, Status, NumberOfErrors, TotalJobItems, CreatedBy.Email
                FROM AsyncApexJob
                WHERE Id = :BC.getJobId()
        ];

        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(Label.StagingBatchEmails.split(';'));
        mail.setSubject('Staging Record processing ' + jobInfo.Status);

        String batchPlural = jobInfo.TotalJobItems>1?'es':' ';
        String bodyText = 'The Staging Apex job processed ' + jobInfo.TotalJobItems + ' batch' + batchPlural + ' with '+ jobInfo.NumberOfErrors + ' failures.';
        bodyText += '\n Estimated record count processing : ' + estimatedRecordCount;

        if(totalErrorsAfter == 0 && recordsWithErrorStart == 0) {
            bodyText += '\nNo data errors in staging records';
        }
        else if (totalDataErrors == 0) {
            bodyText += '\nNo new data errors in staging records';
        } else if (totalDataErrors > 0) {
            bodyText += '\nNew data errors encountered in staging records ' + totalDataErrors;
            bodyText  += '\nData errors total ' + totalErrorsAfter;
        } else {
            bodyText  += '\nStaging record data errors removed from latest run ' + totalDataErrors;
            bodyText  += '\nStaging record data errors total ' + totalErrorsAfter;
        }

        mail.setPlainTextBody(bodyText);
        Messaging.SingleEmailMessage[] messages = new List<Messaging.SingleEmailMessage> {mail};
        Messaging.SendEmailResult[] results = Messaging.sendEmail(messages);
    }
}