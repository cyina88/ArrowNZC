/**
 * Created by mverigin on 1/6/23.
 */

@IsTest
private class NZC_ImportRecordProcessingControllerTest {

    @IsTest
    static void testClientAttemptBatchStart() {

        NZC_ImportRecordProcessingController.currentBatchStatus results = NZC_ImportRecordProcessingController.clientAttemptBatchStart();

        System.assertEquals(true, results.isBatchedStarted, 'expected batch to be started');
        System.assertNotEquals(NZC_ImportRecordConstants.STATUS_BATCH_COMPLETED, results.batchStatus, 'expected Non completed batch status');
        System.debug(results);
    }

    @IsTest
    static void testcClientPollingStatus() {
        NZC_ImportRecordProcessingController.currentBatchStatus results = NZC_ImportRecordProcessingController.clientPollingStatus();
        System.assert(!results.isBatchedStarted, 'expected no batch running');
    }
}