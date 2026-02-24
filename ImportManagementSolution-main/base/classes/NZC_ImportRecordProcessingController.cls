/**
 * Created by mverigin on 12/16/22.
 */

public with sharing class NZC_ImportRecordProcessingController {

    public class currentBatchStatus {
        public currentBatchStatus(Integer processedCount, Integer totalToProcess, Boolean batchStarted, String status) {
            batchesProcessed = processedCount;
            totalBatches = totalToProcess;
            isBatchedStarted = batchStarted;
            batchStatus = status;
        }

        @AuraEnabled
        public Integer batchesProcessed;
        @AuraEnabled
        public Integer totalBatches;
        @AuraEnabled
        public Boolean isBatchedStarted;
        @AuraEnabled
        public String batchStatus;
    }

    @AuraEnabled
    public static currentBatchStatus clientAttemptBatchStart() {
        currentBatchStatus batchStatus = canStartBatch();
        NZC_Logging.log('can batch start', batchStatus);
        if (!batchStatus.isBatchedStarted) {
            startBatchProcessing();
            batchStatus = new currentBatchStatus(0,1,true, NZC_ImportRecordConstants.STATUS_BATCH_HOLDING);
        }
        return batchStatus;
    }

    @AuraEnabled
    public static currentBatchStatus clientPollingStatus() {
        return canStartBatch();
    }

    private static currentBatchStatus canStartBatch() {
        currentBatchStatus currentStatus = new currentBatchStatus(0,1,false, null);
        // if no records prevent run
        List<AsyncApexJob> jobInfo = [
                SELECT ApexClass.Name, JobType, Status, JobItemsProcessed, TotalJobItems
                FROM AsyncApexJob
                WHERE ApexClass.Name =: NZC_ImportRecordConstants.IMPORT_BATCH_NAME
                ORDER BY CreatedDate DESC
                LIMIT 1
        ];

        if (jobInfo != null && jobInfo.size() > 0) {
            Boolean isBatchRunning = jobInfo.get(0).Status != NZC_ImportRecordConstants.STATUS_BATCH_COMPLETED &&
                    jobInfo.get(0).Status != NZC_ImportRecordConstants.STATUS_BATCH_ABORTED &&
                    jobInfo.get(0).Status != NZC_ImportRecordConstants.STATUS_BATCH_FAILED;
            currentStatus = new currentBatchStatus(jobInfo.get(0).JobItemsProcessed, jobInfo.get(0).TotalJobItems, isBatchRunning, jobInfo.get(0).Status);
        }

        return currentStatus;
    }

    private static void startBatchProcessing() {
        NZC_Logging.log('starting batch');
        Database.executeBatch(new NZC_ImportRecordBatch(), NZC_ImportCustomSettings.batchSize);
    }
}