/**
 * Created by mverigin on 8/23/24.
 */

public with sharing class NZC_ImportRecordScheduler implements Schedulable {
    public void execute(SchedulableContext sc){
        Database.executeBatch(new NZC_ImportRecordBatch(), NZC_ImportCustomSettings.batchSize);
    }
}